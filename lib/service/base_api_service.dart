// base_api_service.dart
import 'package:dio/dio.dart';
import 'package:fitness_app/core/utills/global.dart';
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
      Global.printDebug("GET Request to: $endpoint");
      Global.printDebug("Query Parameters: $queryParameters");

      final response = await _apiClient.dio.get(
        endpoint,
        queryParameters: queryParameters,
      );

      Global.printDebug("Response Status Code: ${response.statusCode}");
      Global.printDebug("Response Data: ${response.data}");

      return _handleResponse(response, parser);
    } on DioException catch (e) {
      Global.printDebug("DioException in GET: ${e.type} - ${e.message}");
      if (e.error is ApiException) {
        final apiException = e.error as ApiException;
        return ApiResponse.error(
          apiException.message,
          statusCode: apiException.statusCode,
        );
      }
      return ApiResponse.error('Network error: ${e.message}');
    } catch (e, stackTrace) {
      Global.printDebug("Unexpected error in GET: $e");
      Global.printDebug("StackTrace: $stackTrace");
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  Future<ApiResponse<T>> post<T>(
    String endpoint, {
    dynamic data,
    T Function(dynamic)? parser,
  }) async {
    try {
      Global.printDebug("POST Request to: $endpoint");
      Global.printDebug("Request Data: $data");

      final response = await _apiClient.dio.post(endpoint, data: data);

      Global.printDebug("Response Status Code: ${response.statusCode}");
      Global.printDebug("Response Data: ${response.data}");

      return _handleResponse(response, parser);
    } on DioException catch (e) {
      Global.printDebug("DioException in POST: ${e.type} - ${e.message}");
      if (e.error is ApiException) {
        final apiException = e.error as ApiException;
        return ApiResponse.error(
          apiException.message,
          statusCode: apiException.statusCode,
        );
      }
      return ApiResponse.error('Network error: ${e.message}');
    } catch (e, stackTrace) {
      Global.printDebug("Unexpected error in POST: $e");
      Global.printDebug("StackTrace: $stackTrace");
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  Future<ApiResponse<T>> put<T>(
    String endpoint, {
    dynamic data,
    T Function(dynamic)? parser,
  }) async {
    try {
      Global.printDebug("PUT Request to: $endpoint");
      Global.printDebug("Request Data: $data");

      final response = await _apiClient.dio.put(endpoint, data: data);

      Global.printDebug("Response Status Code: ${response.statusCode}");
      Global.printDebug("Response Data: ${response.data}");

      return _handleResponse(response, parser);
    } on DioException catch (e) {
      Global.printDebug("DioException in PUT: ${e.type} - ${e.message}");
      if (e.error is ApiException) {
        final apiException = e.error as ApiException;
        return ApiResponse.error(
          apiException.message,
          statusCode: apiException.statusCode,
        );
      }
      return ApiResponse.error('Network error: ${e.message}');
    } catch (e, stackTrace) {
      Global.printDebug("Unexpected error in PUT: $e");
      Global.printDebug("StackTrace: $stackTrace");
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  Future<ApiResponse<T>> delete<T>(
    String endpoint, {
    T Function(dynamic)? parser,
  }) async {
    try {
      Global.printDebug("DELETE Request to: $endpoint");

      final response = await _apiClient.dio.delete(endpoint);

      Global.printDebug("Response Status Code: ${response.statusCode}");
      Global.printDebug("Response Data: ${response.data}");

      return _handleResponse(response, parser);
    } on DioException catch (e) {
      Global.printDebug("DioException in DELETE: ${e.type} - ${e.message}");
      if (e.error is ApiException) {
        final apiException = e.error as ApiException;
        return ApiResponse.error(
          apiException.message,
          statusCode: apiException.statusCode,
        );
      }
      return ApiResponse.error('Network error: ${e.message}');
    } catch (e, stackTrace) {
      Global.printDebug("Unexpected error in DELETE: $e");
      Global.printDebug("StackTrace: $stackTrace");
      return ApiResponse.error('Unexpected error: $e');
    }
  }

  ApiResponse<T> _handleResponse<T>(
    Response response,
    T Function(dynamic)? parser,
  ) {
    final statusCode = response.statusCode ?? 0;

    if (statusCode >= 200 && statusCode < 300) {
      try {
        final data =
            parser != null ? parser(response.data) : response.data as T;
        final message = response.data is Map ? response.data['message'] : null;
        return ApiResponse.success(data, message: message);
      } catch (e, stackTrace) {
        Global.printDebug("Error parsing response: $e");
        Global.printDebug("StackTrace: $stackTrace");
        return ApiResponse.error('Failed to parse response: $e');
      }
    } else {
      final message =
          response.data is Map
              ? response.data['message'] ?? 'Request failed'
              : 'Request failed';

      Global.printDebug("Request failed with status $statusCode: $message");

      return ApiResponse.error(message, statusCode: statusCode);
    }
  }
}
