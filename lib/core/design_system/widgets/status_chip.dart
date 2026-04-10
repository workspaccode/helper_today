import 'package:flutter/material.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';

enum OrderStatus { pending, paid, overdue, cancelled }

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (color, label) = _getStatusProps(colorScheme);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs + 1,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCircle),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: colorScheme.onPrimary,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }

  (Color, String) _getStatusProps(ColorScheme colorScheme) => switch (status) {
        OrderStatus.pending => (colorScheme.secondary, 'معلق'),
        OrderStatus.paid => (colorScheme.primary, 'مدفوع'),
        OrderStatus.overdue => (colorScheme.error, 'متأخر'),
        OrderStatus.cancelled => (colorScheme.outline, 'ملغي'),
      };
}
