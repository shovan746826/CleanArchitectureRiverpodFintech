
import 'package:dio/dio.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/enums/enum_data.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/network/api_services.dart';

abstract class _ApiCallback {
  Future<dynamic> publicApiCall({
    required String apiEndPoint,
    required Method method,
    required Map<String, dynamic>? params,
  });

  Future<dynamic> privateApiCall({
    required String apiEndPoint,
    required Method method,
    required Map<String, dynamic>? params,
    FormData? data,
  });

  Future<List<int>?> privateApiBytesCall({
    required String apiEndPoint,
    required Method method,
    required Map<String, dynamic>? params,
  });

  Future<dynamic> otherApiCall({
    required String apiEndPoint,
    required Method method,
    required Map<String, dynamic>? params,
  });

  Future<dynamic> walletApiCaller({
    required String apiEndPoint,
    required Method method,
    required Map<String, dynamic>? params,
  });
}

class ServicesProvider implements _ApiCallback {
  @override
  Future<dynamic> publicApiCall({
    required String apiEndPoint,
    required Method method,
    required Map<String, dynamic>? params,
  }) async {
    return ApiServices.remittance.request(
      apiEndPoint,
      method,
      params,
    );
  }

  @override
  Future<dynamic> privateApiCall({
    required String apiEndPoint,
    required Method method,
    required Map<String, dynamic>? params,
    FormData? data,
  }) async {
    return ApiServices.remittance.request(
      apiEndPoint,
      method,
      params,
      data: data,
    );
  }

  @override
  Future<List<int>?> privateApiBytesCall({
    required String apiEndPoint,
    required Method method,
    required Map<String, dynamic>? params,
  }) async {
    return ApiServices.remittance.requestBytes(
      apiEndPoint,
      method,
      params,
    );
  }

  
  @override
  Future<dynamic> walletApiCaller({required String apiEndPoint, required Method method, required Map<String, dynamic>? params}) {
     return ApiServices.wallet.request(
      apiEndPoint,
      method,
      params,
    );
  }
  
  @override
  Future<dynamic> otherApiCall({required String apiEndPoint, required Method method, required Map<String, dynamic>? params}) {
    return ApiServices.remittance.request(
      apiEndPoint,
      method,
      params,
    );
  }
}
