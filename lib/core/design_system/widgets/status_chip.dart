import 'package:flutter/material.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';

enum OrderStatus { pending, paid, overdue, cancelled }

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final (color, label) = _statusProps;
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
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }

  (Color, String) get _statusProps => switch (status) {
        OrderStatus.pending => (AppColors.statusPending, 'معلق'),
        OrderStatus.paid => (AppColors.statusPaid, 'مدفوع'),
        OrderStatus.overdue => (AppColors.statusOverdue, 'متأخر'),
        OrderStatus.cancelled => (AppColors.statusCancelled, 'ملغي'),
      };
}
