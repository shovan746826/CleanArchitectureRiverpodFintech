
// import 'dart:io';
// import 'package:dio/dio.dart';
// import 'package:dio/io.dart';
// import 'package:flutter/foundation.dart';
// import 'package:new_clean_architecture_riverpod_fintech/core/constants/logger.dart';
// import 'package:new_clean_architecture_riverpod_fintech/core/enums/enum_data.dart';

// class ApiService {
//   ApiService._internal();

//   static final ApiService remittance = ApiService._internal();
//   static final ApiService wallet = ApiService._internal();

//   late Dio _dio;
//   bool _isInitialized = false;

//   void init({
//   required String baseUrl,
//   required Map<String, String> Function() headerBuilder,
//   Future<bool> Function()? onUnauthorized,
//   bool forceReInit = false,
// }) {
//   if (_isInitialized && !forceReInit) {
//     Logger(
//       key: "ApiServices init skipped",
//       value: "Already initialized: $baseUrl",
//     );
//     return;
//   }

//   Logger(
//     key: "ApiServices init",
//     value: "Initializing: $baseUrl",
//   );

//   _dio = Dio(
//     BaseOptions(
//       baseUrl: baseUrl,
//       connectTimeout: const Duration(seconds: 30),
//       receiveTimeout: const Duration(minutes: 2),
//       sendTimeout: const Duration(seconds: 30),
//     ),
//   );

//   if (kDebugMode) {
//     (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
//       final client = HttpClient();
//       client.badCertificateCallback =
//           (X509Certificate cert, String host, int port) => true;
//       return client;
//     };
//   }

//   _initInterceptors(
//     headerBuilder: headerBuilder,
//     onUnauthorized: onUnauthorized,
//   );

//   _isInitialized = true;
// }





//   void _initInterceptors({
//     required Map<String, String> Function() headerBuilder,
//     Future<bool> Function()? onUnauthorized,
//   }) {
//     _dio.interceptors.clear();

//     _dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) {
//           options.headers.addAll(headerBuilder());

//           if (kDebugMode) {
//             print("➡️ REQUEST => ${options.method} ${options.uri}");
//             print("➡️ HEADERS => ${options.headers}");
//             print("➡️ DATA => ${options.data}");
//           }

//           return handler.next(options);
//         },
//         onResponse: (response, handler) async {
//           if (kDebugMode) {
//             print("✅ RESPONSE => ${response.statusCode}");
//             print("✅ DATA => ${response.data}");
//           }


          

//           return handler.next(response);
//         },
//         onError: (err, handler) async {
//           if (kDebugMode) {
//             print("❌ ERROR STATUSX => ${err.response?.statusCode}");
//             print("❌ ERROR DATAX => ${err.response?.data}");
//             print("❌ ERROR DATAX => ${err.response?.headers}");
//           }

//           if (err.response?.statusCode == 401  && onUnauthorized != null  ) {
//             final refreshed = await onUnauthorized();

//             if (refreshed) {
//               final requestOptions = err.requestOptions;

//               requestOptions.headers.clear();
//               requestOptions.headers.addAll(headerBuilder());

//               final retryResponse = await _dio.fetch(requestOptions);
//               return handler.resolve(retryResponse);
//             }
//           }
//           return handler.next(err);
//         },
//       ),
//     );
//   }

//   Future<Map<String, dynamic>> request(
//     String url,
//     Method method,
//     Map<String, dynamic>? params, {
//     FormData? data,
//   }) async {
//     if (!_isInitialized) {
//       throw Exception("ApiServices is not initialized. Call init() first.");
//     }

//     try {
//       late Response response;

//       switch (method) {
//         case Method.GET:
//           response = await _dio.get(url, queryParameters: params);
//           break;

//         case Method.POST:
//           response = await _dio.post(url, data: params);
//           break;

//         case Method.PUT:
//           response = await _dio.put(url, data: params);
//           break;

//         case Method.DELETE:
//           response = await _dio.delete(url, data: params);
//           break;

//         case Method.PATCH:
//           response = await _dio.patch(url, data: params);
//           break;

//         case Method.UPLOAD:
//           response = await _dio.post(url, data: data);
//           break;
//       }

//       if (response.data is Map<String, dynamic>) {
//         return response.data;
//       }

//       return {
//         "success": true,
//         "data": response.data,
//       };
//     } on DioException catch (e) {
//       if (e.response?.data is Map<String, dynamic>) {
//         return e.response!.data as Map<String, dynamic>;
//       }

//       return {
//         "success": false,
//         "message": e.message ?? "Request failed",
//       };
//     } on SocketException {
//       return {
//         "success": false,
//         "message": "No internet connection",
//       };
//     } catch (e) {
//       return {
//         "success": false,
//         "message": "Unexpected error: $e",
//       };
//     }
//   }

//   Future<List<int>?> requestBytes(
//     String url,
//     Method method,
//     Map<String, dynamic>? params,
//   ) async {
//     if (!_isInitialized) {
//       throw Exception("ApiServices is not initialized. Call init() first.");
//     }

//     if (method != Method.POST) {
//       throw Exception('Bytes requests currently support POST only.');
//     }

//     try {
//       final response = await _dio.post<List<int>>(
//         url,
//         data: params,
//         options: Options(responseType: ResponseType.bytes),
//       );

//       if (response.statusCode == 200 && response.data != null) {
//         return response.data;
//       }

//       return null;
//     } on DioException {
//       return null;
//     } on SocketException {
//       return null;
//     } catch (_) {
//       return null;
//     }
//   }
// }



import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/constants/logger.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/enums/enum_data.dart';

import '../constants/api_keys.dart';
import '../utils/session_manager.dart';

class ApiServices {
  ApiServices._internal(this.serviceName);

  static final ApiServices remittance = ApiServices._internal("REMITTANCE");
  static final ApiServices wallet = ApiServices._internal("WALLET");

  final String serviceName;

  late Dio _dio;
  bool _isInitialized = false;
  String? _currentBaseUrl;

  void init({
    required String baseUrl,
    required Map<String, String> Function() headerBuilder,
    Future<bool> Function()? onUnauthorized,
    bool forceReInit = false,

    /// true দিলে valid certificate হলেও call হবে,
    /// bad/self-signed/expired certificate হলেও call try করবে.
    ///
    /// Production banking/remittance app এ এটা risky.
    bool allowBadCertificate = true,
  }) {
    if (_isInitialized && !forceReInit && _currentBaseUrl == baseUrl) {
      Logger(
        key: "[$serviceName] ApiServices init skipped",
        value: "Already initialized: $baseUrl",
      );
      return;
    }

    if (_isInitialized && forceReInit) {
      try {
        _dio.close(force: true);
      } catch (_) {}
    }

    _currentBaseUrl = baseUrl;

    Logger(
      key: "[$serviceName] ApiServices init",
      value: "Initializing: $baseUrl",
    );

    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(minutes: 2),
        sendTimeout: const Duration(seconds: 30),
        contentType: Headers.jsonContentType,
        responseType: ResponseType.json,

        /// 400, 401, 404 response body normally receive korar jonno.
        /// 500+ server error DioException hobe.
        validateStatus: (status) {
          if (status == null) return false;
          return status < 500;
        },
      ),
    );

    _setupBadCertificateBypass(
      allowBadCertificate: allowBadCertificate,
    );

    _initInterceptors(
      headerBuilder: headerBuilder,
      onUnauthorized: onUnauthorized,
    );

    _isInitialized = true;
  }

  void _setupBadCertificateBypass({
    required bool allowBadCertificate,
  }) {
    if (!allowBadCertificate) return;

    final adapter = _dio.httpClientAdapter;

    if (adapter is IOHttpClientAdapter) {
      adapter.createHttpClient = () {
        final client = HttpClient();

        client.badCertificateCallback =
            (X509Certificate cert, String host, int port) {
          debugPrint(
            "⚠️ [$serviceName] Bad certificate bypassed: $host:$port",
          );
          return true;
        };

        return client;
      };
    }
  }

  void _initInterceptors({
    required Map<String, String> Function() headerBuilder,
    Future<bool> Function()? onUnauthorized,
  }) {
    _dio.interceptors.clear();

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers.addAll(headerBuilder());

          if (kDebugMode) {
            debugPrint("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
            debugPrint("➡️ [$serviceName] REQUEST");
            debugPrint("➡️ METHOD  : ${options.method}");
            debugPrint("➡️ URL     : ${options.uri}");
            debugPrint("➡️ HEADERS : ${options.headers}");
            debugPrint("➡️ DATA    : ${_safePrintData(options.data)}");
            debugPrint("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
          }

          return handler.next(options);
        },
        onResponse: (response, handler) async {
          if (kDebugMode) {
            debugPrint("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
            debugPrint("✅ [$serviceName] RESPONSE");
            debugPrint("✅ URL    : ${response.requestOptions.uri}");
            debugPrint("✅ STATUS : ${response.statusCode}");
            debugPrint("✅ DATA   : ${_safePrintData(response.data)}");
            debugPrint("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
          }

          final skipAuthRefresh = response.requestOptions.extra["skipAuthRefresh"] == true;
          final alreadyRetried = response.requestOptions.extra["_retried"] == true;
          

          if (response.statusCode == 401 && onUnauthorized != null && !skipAuthRefresh && !alreadyRetried) {
            final refreshed = await onUnauthorized();
            if (refreshed) {
              final requestOptions = response.requestOptions;
              requestOptions.extra["_retried"] = true;
              requestOptions.headers.clear();
              requestOptions.headers.addAll(headerBuilder());
              final retryResponse = await _dio.fetch(requestOptions);
              return handler.resolve(retryResponse);
            }
          }else if (serviceName.toString() == "REMITTANCE" && response.statusCode == 400){
            final returnMessage = response.data["returnMessage"];
            if(returnMessage.toString().toLowerCase().contains(TextKeys.sessionMessage.toLowerCase())){
                SessionManager.autoLogOut();
            }
          }
          

          return handler.next(response);
        },
        onError: (err, handler) async {
          if (kDebugMode) {
            debugPrint("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
            debugPrint("❌ [$serviceName] DIO ERROR");
            debugPrint("❌ URL      : ${err.requestOptions.uri}");
            debugPrint("❌ TYPE     : ${err.type}");
            debugPrint("❌ MESSAGE  : ${err.message}");
            debugPrint("❌ ERROR    : ${err.error}");
            debugPrint("❌ STATUS   : ${err.response?.statusCode}");
            debugPrint("❌ RESPONSE : ${_safePrintData(err.response?.data)}");
            debugPrint("❌ HEADERS  : ${err.response?.headers}");
            debugPrint("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
          }

          final skipAuthRefresh = err.requestOptions.extra["skipAuthRefresh"] == true;

          final alreadyRetried = err.requestOptions.extra["_retried"] == true;

          if (err.response?.statusCode == 401 &&
              onUnauthorized != null &&
              !skipAuthRefresh &&
              !alreadyRetried) {
            final refreshed = await onUnauthorized();

            if (refreshed) {
              final requestOptions = err.requestOptions;

              requestOptions.extra["_retried"] = true;
              requestOptions.headers.clear();
              requestOptions.headers.addAll(headerBuilder());

              final retryResponse = await _dio.fetch(requestOptions);
              return handler.resolve(retryResponse);
            }
          }

          return handler.next(err);
        },
      ),
    );
  }

  Future<Map<String, dynamic>> request(
    String url,
    Method method,
    Map<String, dynamic>? params, {
    FormData? data,

    /// Refresh-token API call korar somoy true dio,
    /// jate 401 hole abar refresh call na hoy.
    bool skipAuthRefresh = false,
  }) async {
    if (!_isInitialized) {
      throw Exception(
        "[$serviceName] ApiServices is not initialized. Call init() first.",
      );
    }

    try {
      late Response response;

      final options = Options(
        extra: {
          "skipAuthRefresh": skipAuthRefresh,
        },
      );

      switch (method) {
        case Method.GET:
          response = await _dio.get(
            url,
            queryParameters: params,
            options: options,
          );
          break;

        case Method.POST:
          response = await _dio.post(
            url,
            data: params,
            options: options,
          );
          break;

        case Method.PUT:
          response = await _dio.put(
            url,
            data: params,
            options: options,
          );
          break;

        case Method.DELETE:
          response = await _dio.delete(
            url,
            data: params,
            options: options,
          );
          break;

        case Method.PATCH:
          response = await _dio.patch(
            url,
            data: params,
            options: options,
          );
          break;

        case Method.UPLOAD:
          response = await _dio.post(
            url,
            data: data,
            options: options,
          );
          break;
      }

      if (response.data is Map<String, dynamic>) {
        return response.data as Map<String, dynamic>;
      }

      return {
        "success": response.statusCode != null && response.statusCode! < 400,
        "statusCode": response.statusCode,
        "data": response.data,
      };
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      return {
        "success": false,
        "message": "Unexpected error: $e",
      };
    }
  }

  Future<List<int>?> requestBytes(
    String url,
    Method method,
    Map<String, dynamic>? params, {
    bool skipAuthRefresh = false,
  }) async {
    if (!_isInitialized) {
      throw Exception(
        "[$serviceName] ApiServices is not initialized. Call init() first.",
      );
    }

    if (method != Method.POST) {
      throw Exception("Bytes requests currently support POST only.");
    }

    try {
      final response = await _dio.post<List<int>>(
        url,
        data: params,
        options: Options(
          responseType: ResponseType.bytes,
          extra: {
            "skipAuthRefresh": skipAuthRefresh,
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        return response.data;
      }

      return null;
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint("❌ [$serviceName] BYTE ERROR TYPE: ${e.type}");
        debugPrint("❌ [$serviceName] BYTE ERROR MESSAGE: ${e.message}");
        debugPrint("❌ [$serviceName] BYTE ERROR RAW: ${e.error}");
      }

      return null;
    } catch (e) {
      if (kDebugMode) {
        debugPrint("❌ [$serviceName] BYTE UNKNOWN ERROR: $e");
      }

      return null;
    }
  }

  Map<String, dynamic> _handleDioException(DioException e) {
    final responseData = e.response?.data;

    if (responseData is Map<String, dynamic>) {
      return responseData;
    }

    String message = "Request failed";

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        message = "Connection timeout. Please check your internet connection.";
        break;

      case DioExceptionType.sendTimeout:
        message = "Send timeout. Please try again.";
        break;

      case DioExceptionType.receiveTimeout:
        message = "Receive timeout. Server took too long to respond.";
        break;

      case DioExceptionType.badCertificate:
        message = 'Bad Certificate.';
        break;
      case DioExceptionType.transformTimeout:
        message = 'Transform Timeout.';
        break;

      case DioExceptionType.badResponse:
        message = "Server error: ${e.response?.statusCode ?? ''}";
        break;

      case DioExceptionType.cancel:
        message = "Request cancelled.";
        break;

      case DioExceptionType.connectionError:
        message = "Connection error. Server/network may be unreachable.";
        break;

      case DioExceptionType.unknown:
        message = e.message ?? "Unknown network error.";
        break;
    }

    if (e.error is SocketException) {
      final socketError = e.error as SocketException;
      message = "Network error: ${socketError.message}";
    }

    return {
      "success": false,
      "statusCode": e.response?.statusCode,
      "message": message,
      "dioType": e.type.toString(),
      "rawError": e.error.toString(),
      "url": e.requestOptions.uri.toString(),
    };
  }

  String _safePrintData(dynamic data) {
    if (data == null) return "null";

    if (data is FormData) {
      return "FormData(fields: ${data.fields.length}, files: ${data.files.length})";
    }

    final text = data.toString();

    if (text.length > 1200) {
      return "${text.substring(0, 1200)}... [truncated]";
    }

    return text;
  }
}
















