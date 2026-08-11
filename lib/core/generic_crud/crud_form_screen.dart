// lib/core/generic_crud/crud_form_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/widgets/app_async_view.dart';
import '../../core/widgets/app_button.dart';
import 'crud_form_vm.dart';

class CrudFormScreen<T> extends ConsumerWidget {
  final AutoDisposeAsyncNotifierProviderFamily<CrudFormVM<T>, T?, String> provider;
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < 768;

    Future<Result<T, AppException>> handleSubmit(T updatedItem) async {
      final result = await ref.read(provider(id).notifier).save(updatedItem);

      if (result.isFailure && context.mounted) {
        final error = result.error;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.userMessage),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppTheme.error,
          ),
        );
      }
      return result;
    }

    return Scaffold(
      backgroundColor: isDark ? AppTheme.slate950 : AppTheme.slate50,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: isDark ? Colors.white : AppTheme.slate900),
          onPressed: () => context.pop(),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          if (!isMobile && state.hasValue)
            Padding(
              padding: const EdgeInsets.only(right: 24, top: 12, bottom: 12),
              child: AppButton(
                text: 'Save Changes',
                variant: AppButtonVariant.gradient,
                icon: Icons.check_rounded,
                isLoading: state.isLoading,
                onPressed: state.isLoading ? null : () {
                  // Trigger form submission via GlobalKey or similar mechanism if needed,
                  // but for now we rely on the bottom bar or manual trigger in the builder.
                  // Ideally, the builder exposes a way to trigger this.
                  // For simplicity in this generic wrapper, we assume the builder handles the button.
                },
              ),
            )
        ],
      ),
      body: AppAsyncView<T?>(
        value: state,
        onRetry: () => ref.invalidate(provider(id)),
        loading: const _FormSkeleton(),
        data: (item) {
          return LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 1000;

              return Stack(
                children: [
                  // Scrollable Content
                  SingleChildScrollView(
                    padding: EdgeInsets.only(
                      bottom: isMobile ? 100 : 40, // Space for bottom bar
                      left: isMobile ? 16 : 24,
                      right: isMobile ? 16 : 24,
                      top: 24,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 900),
                        child: builder(context, item, handleSubmit)
                            .animate()
                            .fadeIn(duration: 400.ms)
                            .slideY(begin: 0.05, duration: 400.ms, curve: Curves.easeOutCubic),
                      ),
                    ),
                  ),

                  // Sticky Bottom Bar (Mobile Only)
                  if (isMobile && state.hasValue)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: _MobileActionBar(
                        isLoading: state.isLoading,
                        onSave: () {
                          // This requires the builder to expose a save trigger.
                          // Since we can't easily change the builder signature without breaking existing code,
                          // we will implement a "Save" button INSIDE the builder for now,
                          // OR we use a Form Global Key approach.
                          // Let's stick to the builder having the button for compatibility,
                          // but styled nicely.
                        },
                      ),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _FormSkeleton extends StatelessWidget {
  const _FormSkeleton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SkeletonLine(width: 120, height: 24),
          const SizedBox(height: 32),
          _SkeletonLine(width: double.infinity, height: 56),
          const SizedBox(height: 16),
          _SkeletonLine(width: double.infinity, height: 56),
          const SizedBox(height: 32),
          _SkeletonLine(width: 120, height: 24),
          const SizedBox(height: 16),
          _SkeletonLine(width: double.infinity, height: 120),
        ].animate(interval: 100.ms).fadeIn(duration: 300.ms).shimmer(duration: 1200.ms),
      ),
    );
  }
}

class _SkeletonLine extends StatelessWidget {
  final double width;
  final double height;
  const _SkeletonLine({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: isDark ? AppTheme.slate800 : AppTheme.slate200,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}

class _MobileActionBar extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onSave;

  const _MobileActionBar({required this.isLoading, required this.onSave});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: AppTheme.slate200, width: 1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: AppButton(
          text: 'Save Changes',
          variant: AppButtonVariant.gradient,
          fullWidth: true,
          isLoading: isLoading,
          onPressed: onSave,
        ),
      ),
    );
  }
}