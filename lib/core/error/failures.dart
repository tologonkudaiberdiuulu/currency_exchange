import 'package:currency_exchange/core/error/api_error_type.dart';

sealed class Failure implements Exception {
  const Failure(this.message);

  final String message;

  String get l10nKey;

  @override
  String toString() => '$runtimeType: $message';
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'errors.server', this.errorType]);

  final String? errorType;

  @override
  String get l10nKey => switch (errorType) {
    ApiErrorType.unsupportedCode => 'errors.api.unsupported_code',
    ApiErrorType.malformedRequest => 'errors.api.malformed_request',
    ApiErrorType.invalidKey => 'errors.api.invalid_key',
    ApiErrorType.inactiveAccount => 'errors.api.inactive_account',
    ApiErrorType.quotaReached => 'errors.api.quota_reached',
    _ => 'errors.server',
  };
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'errors.network']);

  @override
  String get l10nKey => 'errors.network';
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'errors.cache']);

  @override
  String get l10nKey => 'errors.cache';
}
