import '../../domain/entities/country_entity.dart';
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
