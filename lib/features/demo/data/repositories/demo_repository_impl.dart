import '../../domain/entities/demo_entity.dart';
import '../../domain/repositories/demo_repository.dart';
import '../datasources/demo_remote_data_source.dart';
import 'package:fpdart/fpdart.dart';

class DemoRepositoryImpl implements DemoRepository {
  final DemoRemoteDataSource remoteDataSource;

  DemoRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<String, DemoEntity>> getDemoData(String id) async {
    try {
      final result = await remoteDataSource.getDemoData(id);
      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
