import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../data/datasources/demo_remote_data_source.dart';
import '../../data/repositories/demo_repository_impl.dart';
import '../../domain/repositories/demo_repository.dart';
import '../../domain/usecases/get_demo_data_usecase.dart';
import '../controllers/demo_controller.dart';
import '../states/demo_state.dart';

final dioProvider = Provider<Dio>((ref) => Dio());

final demoRemoteDataSourceProvider = Provider<DemoRemoteDataSource>((ref) {
  return DemoRemoteDataSourceImpl(dio: ref.read(dioProvider));
});

final demoRepositoryProvider = Provider<DemoRepository>((ref) {
  return DemoRepositoryImpl(
    remoteDataSource: ref.read(demoRemoteDataSourceProvider),
  );
});

final getDemoDataUseCaseProvider = Provider<GetDemoDataUseCase>((ref) {
  return GetDemoDataUseCase(ref.read(demoRepositoryProvider));
});

final demoControllerProvider = NotifierProvider<DemoController, DemoState>(() {
  return DemoController();
});
