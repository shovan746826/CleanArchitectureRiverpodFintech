import '../models/demo_model.dart';
import 'package:dio/dio.dart';

abstract class DemoRemoteDataSource {
  Future<DemoModel> getDemoData(String id);
}

class DemoRemoteDataSourceImpl implements DemoRemoteDataSource {
  final Dio dio;

  DemoRemoteDataSourceImpl({required this.dio});

  @override
  Future<DemoModel> getDemoData(String id) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return DemoModel(id: id, title: 'Demo Title for $id');
  }
}
