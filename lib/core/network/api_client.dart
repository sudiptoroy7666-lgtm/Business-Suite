import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/env.dart';
import '../auth/auth_controller.dart';
import 'interceptors.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Env.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  final authController = ref.read(authControllerProvider.notifier);

  dio.interceptors.addAll([
    if (kDebugMode)
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
    AuthInterceptor(authController),
    RefreshInterceptor(authController),
    TenantInterceptor(authController),
    IdempotencyInterceptor(),
    ErrorInterceptor(),
  ]);

  return dio;
});
