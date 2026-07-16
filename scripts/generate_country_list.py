import os

files = {
    "lib/features/country_list/domain/entities/country_entity.dart": """class CountryEntity {
  final int id;
  final String isoCode;
  final String name;
  final String callingCode;

  const CountryEntity({
    required this.id,
    required this.isoCode,
    required this.name,
    required this.callingCode,
  });
}
""",
    "lib/features/country_list/domain/repositories/country_repository.dart": """import '../entities/country_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract class CountryRepository {
  Future<Either<String, List<CountryEntity>>> getCountries();
}
""",
    "lib/features/country_list/domain/usecases/get_countries_usecase.dart": """import '../entities/country_entity.dart';
import '../repositories/country_repository.dart';
import 'package:fpdart/fpdart.dart';

class GetCountriesUseCase {
  final CountryRepository repository;

  GetCountriesUseCase(this.repository);

  Future<Either<String, List<CountryEntity>>> call() {
    return repository.getCountries();
  }
}
""",
    "lib/features/country_list/data/models/country_model.dart": """import '../../domain/entities/country_entity.dart';

class CountryModel extends CountryEntity {
  const CountryModel({
    required super.id,
    required super.isoCode,
    required super.name,
    required super.callingCode,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['countryID'] ?? 0,
      isoCode: json['isoCode'] ?? '',
      name: json['name'] ?? '',
      callingCode: json['callingCode'] ?? '',
    );
  }
}
""",
    "lib/features/country_list/data/datasources/country_remote_data_source.dart": """import '../models/country_model.dart';
import 'package:dio/dio.dart';

abstract class CountryRemoteDataSource {
  Future<List<CountryModel>> getCountries();
}

class CountryRemoteDataSourceImpl implements CountryRemoteDataSource {
  final Dio dio;

  CountryRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<CountryModel>> getCountries() async {
    final response = await dio.get('https://online.necpay.eu/api/GlobalService/GetRegisterCountries');
    
    if (response.statusCode == 200) {
      final data = response.data;
      if (data != null && data['countries'] != null) {
        final List<dynamic> countriesJson = data['countries'];
        return countriesJson.map((json) => CountryModel.fromJson(json)).toList();
      }
    }
    throw Exception('Failed to load countries');
  }
}
""",
    "lib/features/country_list/data/repositories/country_repository_impl.dart": """import '../../domain/entities/country_entity.dart';
import '../../domain/repositories/country_repository.dart';
import '../datasources/country_remote_data_source.dart';
import 'package:fpdart/fpdart.dart';

class CountryRepositoryImpl implements CountryRepository {
  final CountryRemoteDataSource remoteDataSource;

  CountryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<String, List<CountryEntity>>> getCountries() async {
    try {
      final result = await remoteDataSource.getCountries();
      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
""",
    "lib/features/country_list/presentation/states/country_list_state.dart": """import '../../domain/entities/country_entity.dart';

class CountryListState {
  final bool isLoading;
  final List<CountryEntity>? data;
  final String? error;

  const CountryListState({
    this.isLoading = false,
    this.data,
    this.error,
  });

  CountryListState copyWith({
    bool? isLoading,
    List<CountryEntity>? data,
    String? error,
  }) {
    return CountryListState(
      isLoading: isLoading ?? this.isLoading,
      data: data ?? this.data,
      error: error ?? this.error,
    );
  }
}
""",
    "lib/features/country_list/presentation/controllers/country_list_controller.dart": """import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/usecases/get_countries_usecase.dart';
import '../states/country_list_state.dart';
import '../providers/country_list_provider.dart';

class CountryListController extends Notifier<CountryListState> {
  @override
  CountryListState build() {
    return const CountryListState();
  }

  Future<void> fetchCountries() async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await ref.read(getCountriesUseCaseProvider)();

    result.fold(
      (error) => state = state.copyWith(isLoading: false, error: error),
      (data) => state = state.copyWith(isLoading: false, data: data),
    );
  }
}
""",
    "lib/features/country_list/presentation/providers/country_list_provider.dart": """import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../data/datasources/country_remote_data_source.dart';
import '../../data/repositories/country_repository_impl.dart';
import '../../domain/repositories/country_repository.dart';
import '../../domain/usecases/get_countries_usecase.dart';
import '../controllers/country_list_controller.dart';
import '../states/country_list_state.dart';

final dioProvider = Provider<Dio>((ref) => Dio());

final countryRemoteDataSourceProvider = Provider<CountryRemoteDataSource>((ref) {
  return CountryRemoteDataSourceImpl(dio: ref.read(dioProvider));
});

final countryRepositoryProvider = Provider<CountryRepository>((ref) {
  return CountryRepositoryImpl(
    remoteDataSource: ref.read(countryRemoteDataSourceProvider),
  );
});

final getCountriesUseCaseProvider = Provider<GetCountriesUseCase>((ref) {
  return GetCountriesUseCase(ref.read(countryRepositoryProvider));
});

final countryListControllerProvider = NotifierProvider<CountryListController, CountryListState>(() {
  return CountryListController();
});
""",
    "lib/features/country_list/presentation/screens/country_list_screen.dart": """import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/country_list_provider.dart';

class CountryListScreen extends ConsumerStatefulWidget {
  const CountryListScreen({super.key});

  @override
  ConsumerState<CountryListScreen> createState() => _CountryListScreenState();
}

class _CountryListScreenState extends ConsumerState<CountryListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(countryListControllerProvider.notifier).fetchCountries());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(countryListControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Country List')),
      body: _buildBody(state),
    );
  }

  Widget _buildBody(state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error: ${state.error}'),
            ElevatedButton(
              onPressed: () => ref.read(countryListControllerProvider.notifier).fetchCountries(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.data == null || state.data!.isEmpty) {
      return const Center(child: Text('No countries available'));
    }

    return ListView.builder(
      itemCount: state.data!.length,
      itemBuilder: (context, index) {
        final country = state.data![index];
        return ListTile(
          leading: CircleAvatar(
            child: Text(country.isoCode),
          ),
          title: Text(country.name),
          subtitle: Text('Calling Code: ${country.callingCode}'),
        );
      },
    );
  }
}
"""
}

for path, content in files.items():
    with open(path, "w") as f:
        f.write(content)

print("Files written successfully.")
