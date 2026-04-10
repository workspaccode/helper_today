import 'package:flutter/material.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 64,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: AppSpacing.base),
              Text(
                subtitle!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppSpacing.xl),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                    vertical: AppSpacing.base,
                  ),
                ),
                onPressed: onAction,
                icon: const Icon(Icons.add),
                label: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class EmptyStateOrders extends StatelessWidget {
  final VoidCallback? onCreateOrder;

  const EmptyStateOrders({super.key, this.onCreateOrder});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.receipt_long_outlined,
      title: 'لا توجد طلبات',
      subtitle: 'ابدأ بإضافة طلبك الأول لتتبع مصاريفك',
      actionLabel: 'إضافة طلب',
      onAction: onCreateOrder,
    );
  }
}

class EmptyStateInvoices extends StatelessWidget {
  final VoidCallback? onCreateInvoice;

  const EmptyStateInvoices({super.key, this.onCreateInvoice});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.description_outlined,
      title: 'لا توجد فواتير',
      subtitle: 'أنشئ فاتورة من طلباتك',
      actionLabel: 'إنشاء فاتورة',
      onAction: onCreateInvoice,
    );
  }
}

class EmptyStateSms extends StatelessWidget {
  final VoidCallback? onSync;

  const EmptyStateSms({super.key, this.onSync});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.sms_outlined,
      title: 'لا توجد رسائل',
      subtitle: 'اضغط على زر المزامنة لجلب رسائل البنك',
      actionLabel: 'مزامنة الآن',
      onAction: onSync,
    );
  }
}

class EmptyStateSearch extends StatelessWidget {
  const EmptyStateSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.search_off,
      title: 'لا توجد نتائج',
      subtitle: 'جرب البحث بكلمات مفتاحية أخرى',
    );
  }
}

class EmptyStateNotifications extends StatelessWidget {
  const EmptyStateNotifications({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.notifications_off_outlined,
      title: 'لا توجد إشعارات',
      subtitle: 'سيتم إعلامك عند وجود تحديثات جديدة',
    );
  }
}
