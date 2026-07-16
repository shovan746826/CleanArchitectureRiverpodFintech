import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/country_remote_data_source.dart';
import '../../data/repositories/country_repository_impl.dart';
import '../../domain/repositories/country_repository.dart';
import '../../domain/usecases/get_countries_usecase.dart';
import '../controllers/country_list_controller.dart';
import '../states/country_list_state.dart';

final countryRemoteDataSourceProvider = Provider<CountryRemoteDataSource>((ref) {
  return CountryRemoteDataSourceImpl();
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
