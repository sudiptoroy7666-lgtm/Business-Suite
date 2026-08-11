// lib/core/widgets/form_section.dart
import 'package:flutter/material.dart';
import '../../app/theme.dart';

class FormSection extends StatelessWidget {
  final String title;
  final String? description;
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;

  const FormSection({
    super.key,
    required this.title,
    this.description,
    required this.children,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: padding ?? const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Row(
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : AppTheme.slate900,
                ),
              ),
            ],
          ),
          if (description != null) ...[
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(
                description!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.slate500,
                ),
              ),
            ),
          ],
          const SizedBox(height: 20),

          // Section Content (The Fields)
          Padding(
            padding: const EdgeInsets.only(left: 16), // Indent slightly to align with header
            child: Column(
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}