import 'package:dio/dio.dart';
import 'package:fitness_app/model/api_response.dart';
import 'package:fitness_app/service/api_client.dart';
import 'package:fitness_app/service/api_exception.dart';

abstract class BaseApiService {
  final ApiClient _apiClient = ApiClient.instance;

  Future<ApiResponse<T>> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic data)? parser,
  }) async {
    try {
      final response = await _apiClient.dio.get(
        endpoint,
        queryParameters: queryParameters,
      );
      return _handleResponse(response, parser);
    } on ApiException catch (e) {
      return ApiResponse.error(e.message, statusCode: e.statusCode);
    } catch (e) {
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  Future<ApiResponse<T>> post<T>(
    String endpoint, {
    dynamic data,
    T Function(dynamic)? parser,
  }) async {
    try {
      final response = await _apiClient.dio.post(endpoint, data: data);
      return _handleResponse(response, parser);
    } on ApiException catch (e) {
      return ApiResponse.error(e.message, statusCode: e.statusCode);
    } catch (e) {
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  Future<ApiResponse<T>> put<T>(
    String endpoint, {
    dynamic data,
    T Function(dynamic)? parser,
  }) async {
    try {
      final response = await _apiClient.dio.put(endpoint, data: data);
      return _handleResponse(response, parser);
    } on ApiException catch (e) {
      return ApiResponse.error(e.message, statusCode: e.statusCode);
    } catch (e) {
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  Future<ApiResponse<T>> delete<T>(
    String endpoint, {
    T Function(dynamic)? parser,
  }) async {
    try {
      final response = await _apiClient.dio.delete(endpoint);
      return _handleResponse(response, parser);
    } on ApiException catch (e) {
      return ApiResponse.error(e.message, statusCode: e.statusCode);
    } catch (e) {
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  ApiResponse<T> _handleResponse<T>(
    Response response,
    T Function(dynamic)? parser,
  ) {
    if (response.statusCode! >= 200 && response.statusCode! < 300) {
      final data = parser != null ? parser(response.data) : response.data as T;
      return ApiResponse.success(data, message: response.data['message']);
    } else {
      return ApiResponse.error(
        response.data['message'] ?? 'Request failed',
        statusCode: response.statusCode,
      );
    }
  }
}
