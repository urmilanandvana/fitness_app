// api_client.dart
import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:fitness_app/service/api_endpoint.dart';

import 'api_exception.dart';

class ApiClient {
  late Dio _dio;
  static ApiClient? _instance;

  ApiClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoint.baseUrl,
        connectTimeout: ApiEndpoint.connectTimeout,
        receiveTimeout: ApiEndpoint.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        validateStatus: (status) {
          // Accept all status codes to handle them manually
          return status != null && status < 500;
        },
      ),
    );

    // Add HTTP client adapter for better compatibility
    (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };

    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        logPrint: (obj) => print(obj), // Use print for better debugging
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Add auth token
          final token = await _getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) {
          // Convert DioException to custom ApiException
          final apiException = _handleError(error);
          handler.reject(
            DioException(
              requestOptions: error.requestOptions,
              error: apiException,
              type: error.type,
            ),
          );
        },
      ),
    );
  }

  static ApiClient get instance {
    _instance ??= ApiClient._internal();
    return _instance!;
  }

  Dio get dio => _dio;

  Future<String?> _getToken() async {
    // Get token from secure storage
    // return await SecureStorage.getToken();
    return null;
  }

  ApiException _handleError(DioException error) {
    print('DioException Type: ${error.type}');
    print('DioException Message: ${error.message}');
    print('DioException Response: ${error.response}');

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutException();

      case DioExceptionType.connectionError:
        return NetworkException();

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        if (statusCode == 401) {
          return UnauthorizedException();
        }
        final message = error.response?.data is Map
            ? error.response?.data['message'] ?? 'Server error'
            : 'Server error';
        return ServerException(message);

      case DioExceptionType.cancel:
        return ApiException('Request cancelled');

      case DioExceptionType.badCertificate:
        return ApiException('Bad certificate');

      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return NetworkException();
        }
        return ApiException('Unknown error: ${error.message}');

      default:
        return ApiException('Something went wrong');
    }
  }

  // Add method to clear instance for testing
  static void resetInstance() {
    _instance = null;
  }
}
