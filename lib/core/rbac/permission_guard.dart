import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../auth/auth_controller.dart';
import '../auth/auth_state.dart';
import 'rbac_service.dart';

final rbacServiceProvider = Provider<RbacService>((ref) {
  final state = ref.watch(authControllerProvider);
  if (state is Authenticated) {
    return RbacService(state.permissions);
  }
  return RbacService([]);
});

class PermissionGuard extends ConsumerWidget {
  final String permission;
  final Widget child;
  final Widget? fallback;

  const PermissionGuard({
    super.key,
    required this.permission,
    required this.child,
    this.fallback,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rbac = ref.watch(rbacServiceProvider);
    if (rbac.can(permission)) {
      return child;
    }
    return fallback ?? const SizedBox.shrink();
  }
}