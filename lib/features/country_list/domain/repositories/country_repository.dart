import '../entities/country_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract class CountryRepository {
  Future<Either<String, List<CountryEntity>>> getCountries();
}
