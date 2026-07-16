import '../entities/demo_entity.dart';
import '../repositories/demo_repository.dart';
import 'package:fpdart/fpdart.dart';

class GetDemoDataUseCase {
  final DemoRepository repository;

  GetDemoDataUseCase(this.repository);

  Future<Either<String, DemoEntity>> call(String id) {
    return repository.getDemoData(id);
  }
}
