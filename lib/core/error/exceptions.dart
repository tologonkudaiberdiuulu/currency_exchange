sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

class ServerException extends AppException {
  const ServerException(super.message, {this.statusCode, this.errorType});

  final int? statusCode;

  final String? errorType;
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'errors.network']);
}

class CacheException extends AppException {
  const CacheException([super.message = 'errors.cache']);
}
