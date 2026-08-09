import 'dart:async';

import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import '../auth/auth_controller.dart';
import '../auth/auth_state.dart';
import 'api_exception.dart';

class AuthInterceptor extends Interceptor {
  final AuthController authController;

  AuthInterceptor(this.authController);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final state = authController.state;
    final isAuthPath = options.path.startsWith('/auth/');

    if (!isAuthPath && state is Authenticated) {
      options.headers['Authorization'] = 'Bearer ${state.token}';
    }

    handler.next(options);
  }
}

class RefreshInterceptor extends Interceptor {
  final AuthController authController;

  Completer<bool>? _refreshCompleter;

  RefreshInterceptor(this.authController);

  bool get _isRefreshing => _refreshCompleter != null;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final requestOptions = err.requestOptions;
    final isRefreshRequest = requestOptions.path.contains('/auth/refresh');

    if (err.response?.statusCode == 401 && !isRefreshRequest) {
      late final Completer<bool> completer;
      final bool isInitiator;

      if (_refreshCompleter == null) {
        completer = Completer<bool>();
        _refreshCompleter = completer;
        isInitiator = true;
      } else {
        completer = _refreshCompleter!;
        isInitiator = false;
      }

      if (isInitiator) {
        try {
          await authController.refreshToken();
          completer.complete(true);
        } catch (_) {
          completer.complete(false);
        } finally {
          _refreshCompleter = null;
        }
      }

      final refreshSucceeded = await completer.future;

      if (!refreshSucceeded) {
        await authController.logout();

        return handler.next(
          DioException(
            requestOptions: requestOptions,
            response: err.response,
            error: const AppException.unauthorized(),
          ),
        );
      }

      final authState = authController.state;

      if (authState is Authenticated) {
        requestOptions.headers['Authorization'] = 'Bearer ${authState.token}';
      }

      try {
        final replayDio = Dio(
          BaseOptions(
            baseUrl: requestOptions.baseUrl,
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 15),
          ),
        );

        final response = await replayDio.fetch(requestOptions);
        return handler.resolve(response);
      } catch (replayError) {
        return handler.next(
          DioException(
            requestOptions: requestOptions,
            error: toAppException(replayError),
          ),
        );
      }
    }

    handler.next(err);
  }
}

class TenantInterceptor extends Interceptor {
  final AuthController authController;

  TenantInterceptor(this.authController);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final state = authController.state;

    if (state is Authenticated) {
      options.headers['X-Business-Id'] = state.businessId;
      options.headers['X-Branch-Id'] = state.branchId;
    }

    options.headers['Accept-Language'] = 'en';
    options.headers['X-Time-Zone'] = DateTime.now().timeZoneName;

    handler.next(options);
  }
}

class IdempotencyInterceptor extends Interceptor {
  static const _uuid = Uuid();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final isMutatingMethod =
        ['POST', 'PUT', 'PATCH'].contains(options.method);

    final isIdempotentModule = options.path.startsWith('/pos') ||
        options.path.startsWith('/billing') ||
        options.path.startsWith('/accounting');

    if (isMutatingMethod && isIdempotentModule) {
      options.headers['Idempotency-Key'] = _uuid.v4();
    }

    handler.next(options);
  }
}

class ErrorInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final data = response.data;

    if (data is Map<String, dynamic> && data['success'] == false) {
      final errorPayload = data['error'];

      final exception = _mapErrorPayload(
        errorPayload is Map<String, dynamic> ? errorPayload : null,
        response.statusCode,
      );

      handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          response: response,
          error: exception,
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

    final status = err.response?.statusCode;
    final isRefreshRequest = err.requestOptions.path.contains('/auth/refresh');

    // Let RefreshInterceptor handle active-session 401s.
    if (status == 401 && !isRefreshRequest) {
      handler.next(err);
      return;
    }

    final dynamic responseData = err.response?.data;
    final Map<String, dynamic>? errorPayload =
        responseData is Map<String, dynamic> && responseData['error'] is Map<String, dynamic>
            ? responseData['error'] as Map<String, dynamic>
            : null;

    final exception = _mapErrorPayload(errorPayload, status) ??
        _mapDioException(err);

    handler.next(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        error: exception,
      ),
    );
  }

  AppException? _mapErrorPayload(
    Map<String, dynamic>? error,
    int? statusCode,
  ) {
    if (error != null) {
      final code = error['code']?.toString() ?? 'UNKNOWN';
      final message = error['message']?.toString() ?? 'An unexpected error occurred.';
      final traceId = error['traceId']?.toString() ?? '';

      final rawFieldErrors = error['fieldErrors'];

      if (rawFieldErrors is Map<String, dynamic> && rawFieldErrors.isNotEmpty) {
        return AppException.validation(
          rawFieldErrors.map((key, value) => MapEntry(key, value.toString())),
        );
      }

      if (code == 'VALIDATION_ERROR') {
        return const AppException.validation({});
      }

      if (code != 'UNKNOWN') {
        return AppException.businessRule(code, message);
      }
    }

    return _mapStatus(statusCode);
  }

  AppException? _mapStatus(int? statusCode) {
    if (statusCode == null) return null;

    if (statusCode == 401) return const AppException.unauthorized();
    if (statusCode == 403) return const AppException.forbidden('Forbidden');
    if (statusCode == 404) return const AppException.notFound();
    if (statusCode == 422) return const AppException.validation({});
    if (statusCode >= 500) return AppException.server('');

    return null;
  }

  AppException _mapDioException(DioException err) {
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      return const AppException.timeout();
    }

    return AppException.network(err.message);
  }
}
