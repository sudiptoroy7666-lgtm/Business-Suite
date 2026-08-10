import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../network/api_exception.dart';
import 'auth_state.dart';
import 'token_storage.dart';

part 'auth_controller.g.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  AuthState build() => const AuthState.initial();

  Future<void> login(
    String token,
    String refreshToken,
    List<String> permissions,
    String businessId,
    String branchId,
  ) async {
    await ref.read(tokenStorageProvider).saveTokens(token, refreshToken);

    state = AuthState.authenticated(
      token: token,
      refreshToken: refreshToken,
      permissions: permissions,
      businessId: businessId,
      branchId: branchId,
    );
  }

  Future<void> refreshToken() async {
    final currentState = state;

    if (currentState is! Authenticated) {
      return;
    }

    if (Env.isMock) {
      await Future.delayed(const Duration(milliseconds: 400));

      final refreshedToken =
          'mock_access_token_${DateTime.now().millisecondsSinceEpoch}';

      await ref.read(tokenStorageProvider).saveTokens(
            refreshedToken,
            currentState.refreshToken,
          );

      state = currentState.copyWith(token: refreshedToken);
      return;
    }

    final dio = Dio(
      BaseOptions(
        baseUrl: Env.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    try {
      final response = await dio.post(
        '/auth/refresh',
        data: {
          'refreshToken': currentState.refreshToken,
        },
      );

      final body = response.data;

      if (body is! Map<String, dynamic>) {
        throw const AppException.unauthorized();
      }

      final data = body['data'];

      if (data is! Map<String, dynamic>) {
        throw const AppException.unauthorized();
      }

      final tokens = AuthTokens.fromJson(data);

      if (tokens.accessToken.isEmpty) {
        throw const AppException.unauthorized();
      }

      final refreshToken = tokens.refreshToken ?? currentState.refreshToken;

      await ref.read(tokenStorageProvider).saveTokens(
            tokens.accessToken,
            refreshToken,
          );

      state = currentState.copyWith(
        token: tokens.accessToken,
        refreshToken: refreshToken,
      );
    } catch (_) {
      await logout();
      rethrow;
    }
  }

  Future<void> logout() async {
    await ref.read(tokenStorageProvider).clear();
    state = const AuthState.unauthenticated();
  }
}
