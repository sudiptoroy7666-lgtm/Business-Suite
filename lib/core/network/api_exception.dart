import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_exception.freezed.dart';

@freezed
sealed class AppException with _$AppException implements Exception {
  const factory AppException.network([String? message]) = NetworkException;
  const factory AppException.timeout([String? message]) = TimeoutException;
  const factory AppException.unauthorized([String? message]) = UnauthorizedException;
  const factory AppException.forbidden(String reason) = ForbiddenException;
  const factory AppException.notFound([String? message]) = NotFoundException;
  const factory AppException.validation(Map<String, String> fieldErrors) =
      ValidationException;
  const factory AppException.businessRule(String code, String message) =
      BusinessRuleException;
  const factory AppException.server(String traceId, [String? message]) =
      ServerException;
  const factory AppException.unexpected(String raw) = UnexpectedException;
}

AppException toAppException(Object error) {
  if (error is AppException) return error;

  if (error is DioException) {
    if (error.error is AppException) return error.error as AppException;
    return AppException.network(error.message);
  }

  return AppException.unexpected(error.toString());
}

extension AppExceptionMessage on AppException {
  String get userMessage => when(
        network: (message) => message ?? 'Network error. Check your connection.',
        timeout: (message) => message ?? 'The request timed out.',
        unauthorized: (message) => message ?? 'Your session has expired.',
        forbidden: (reason) => reason,
        notFound: (message) => message ?? 'The requested resource was not found.',
        validation: (fieldErrors) => fieldErrors.entries
            .map((entry) => '${entry.key}: ${entry.value}')
            .join('\n'),
        businessRule: (code, message) => message,
        server: (traceId, message) =>
            message ?? 'Server error. Trace ID: $traceId',
        unexpected: (raw) => raw,
      );
}
