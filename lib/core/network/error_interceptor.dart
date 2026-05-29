import 'package:dio/dio.dart';

import '../error/api_error_type.dart';
import '../error/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final data = response.data;
    if (data is Map && data['result'] == 'error') {
      final errorType = (data['error-type'] as String?) ?? 'unknown-error';
      handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: ServerException(_messageFor(errorType), errorType: errorType),
        ),
      );
      return;
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.error is AppException) {
      handler.next(err);
      return;
    }

    final AppException exception = switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.connectionError => const NetworkException(),
      DioExceptionType.badResponse => ServerException(
        'errors.server',
        statusCode: err.response?.statusCode,
      ),
      DioExceptionType.cancel => const ServerException('errors.unknown'),
      DioExceptionType.badCertificate ||
      DioExceptionType.unknown => const NetworkException(),
    };

    handler.next(err.copyWith(error: exception));
  }

  String _messageFor(String errorType) => switch (errorType) {
    ApiErrorType.unsupportedCode => 'errors.api.unsupported_code',
    ApiErrorType.malformedRequest => 'errors.api.malformed_request',
    ApiErrorType.invalidKey => 'errors.api.invalid_key',
    ApiErrorType.inactiveAccount => 'errors.api.inactive_account',
    ApiErrorType.quotaReached => 'errors.api.quota_reached',
    _ => 'errors.server',
  };
}
