import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../network/api_exception.dart';
import '../network/api_result.dart';
import '../widgets/app_async_view.dart';
import 'crud_form_vm.dart';

class CrudFormScreen<T> extends ConsumerWidget {
  final AutoDisposeAsyncNotifierProviderFamily<CrudFormVM<T>, T?, String>
      provider;
  final String id;
  final String title;

  final Widget Function(
    BuildContext context,
    T? item,
    Future<Result<T, AppException>> Function(T) onSubmit,
  ) builder;

  const CrudFormScreen({
    super.key,
    required this.provider,
    required this.id,
    required this.title,
    required this.builder,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(provider(id));

    Future<Result<T, AppException>> handleSubmit(T updatedItem) async {
      final result =
          await ref.read(provider(id).notifier).save(updatedItem);

      if (result.isFailure && context.mounted) {
        final error = result.error;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.userMessage),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }

      return result;
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(title),
      ),
      body: AppAsyncView<T?>(
        value: state,
        onRetry: () => ref.invalidate(provider(id)),
        data: (item) {
          return LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final child = builder(context, item, handleSubmit);
              if (width >= 600) {
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: SingleChildScrollView(child: child),
                  ),
                );
              }
              return SingleChildScrollView(child: child);
            },
          );
        },
      ),
    );
  }
}
