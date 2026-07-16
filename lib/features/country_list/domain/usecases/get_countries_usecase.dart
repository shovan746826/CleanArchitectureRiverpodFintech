import '../entities/country_entity.dart';
import '../repositories/country_repository.dart';
import 'package:fpdart/fpdart.dart';

class GetCountriesUseCase {
  final CountryRepository repository;

  GetCountriesUseCase(this.repository);

  Future<Either<String, List<CountryEntity>>> call() {
    return repository.getCountries();
  }
}
