import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          'الإشعارات',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Mark all as read
            },
            child: const Text('تحديد الكل مقروء'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.base),
        children: [
          _buildSectionTitle(context, 'إشعارات الميزانية'),
          const SizedBox(height: AppSpacing.base),
          _BudgetAlertCard(
            title: 'تنبيه الميزانية',
            message: 'لقد تجاوزت 80% من ميزانيتك الشهرية',
            severity: BudgetSeverity.warning,
            onTap: () => context.push('/reports'),
          ),
          const SizedBox(height: AppSpacing.xl),
          _buildSectionTitle(context, 'تذكيرات الطلبات'),
          const SizedBox(height: AppSpacing.base),
          _OrderReminderCard(
            title: 'طلب متأخر',
            message: 'طلب "فاتورة الكهرباء" مستحق الدفع',
            amount: 450.0,
            dueDate: 'اليوم',
            onTap: () => context.push('/orders'),
          ),
          const SizedBox(height: AppSpacing.base),
          _OrderReminderCard(
            title: 'طلب قادم',
            message: 'طلب "اشتراك النت" سيستحق قريباً',
            amount: 299.0,
            dueDate: 'بعد 3 أيام',
            onTap: () => context.push('/orders'),
          ),
          const SizedBox(height: AppSpacing.xl),
          _buildSectionTitle(context, 'رسائل جديدة'),
          const SizedBox(height: AppSpacing.base),
          _SmsNotificationCard(
            title: 'رسالة بنكية جديدة',
            message: 'تم استلام رسالة من AlRajhiBank',
            time: 'منذ 10 دقائق',
            onTap: () => context.push('/sms'),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
    );
  }
}

enum BudgetSeverity { safe, caution, warning, danger }

class _BudgetAlertCard extends StatelessWidget {
  final String title;
  final String message;
  final BudgetSeverity severity;
  final VoidCallback onTap;

  const _BudgetAlertCard({
    required this.title,
    required this.message,
    required this.severity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (severity) {
      BudgetSeverity.safe => (AppColors.budgetSafe, Icons.check_circle),
      BudgetSeverity.caution => (AppColors.budgetCaution, Icons.info),
      BudgetSeverity.warning => (AppColors.budgetCaution, Icons.warning),
      BudgetSeverity.danger => (AppColors.budgetDanger, Icons.error),
    };

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.base),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: AppSpacing.base),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: color,
                        ),
                  ),
                  Text(
                    message,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}

class _OrderReminderCard extends StatelessWidget {
  final String title;
  final String message;
  final double amount;
  final String dueDate;
  final VoidCallback onTap;

  const _OrderReminderCard({
    required this.title,
    required this.message,
    required this.amount,
    required this.dueDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isOverdue = title.contains('متأخر');
    final color = isOverdue ? AppColors.statusOverdue : AppColors.statusPending;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.base),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Icon(
                isOverdue ? Icons.warning : Icons.schedule,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(width: AppSpacing.base),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: color,
                        ),
                  ),
                  Text(
                    message,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                  Text(
                    '$amount ر.س - $dueDate',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textDisabled,
                        ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}

class _SmsNotificationCard extends StatelessWidget {
  final String title;
  final String message;
  final String time;
  final VoidCallback onTap;

  const _SmsNotificationCard({
    required this.title,
    required this.message,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.base),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.info.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: const Icon(Icons.sms, color: AppColors.info, size: 24),
            ),
            const SizedBox(width: AppSpacing.base),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                  ),
                  Text(
                    message,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                  Text(
                    time,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textDisabled,
                        ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
