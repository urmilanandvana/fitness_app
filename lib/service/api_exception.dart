class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class NetworkException extends ApiException {
  NetworkException() : super('No internet connection');
}

class TimeoutException extends ApiException {
  TimeoutException() : super('Request timeout');
}

class UnauthorizedException extends ApiException {
  UnauthorizedException() : super('Unauthorized', statusCode: 401);
}

class ServerException extends ApiException {
  ServerException([String? message])
    : super(message ?? 'Server error', statusCode: 500);
}
