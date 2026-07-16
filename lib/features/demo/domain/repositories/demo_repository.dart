import '../entities/demo_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract class DemoRepository {
  Future<Either<String, DemoEntity>> getDemoData(String id);
}
