import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/settings/domain/repositories/settings_repository.dart';

class NotificationPermissionsPage extends StatelessWidget {
  const NotificationPermissionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                theme.colorScheme.primaryContainer
                                    .withValues(alpha: 0.5),
                                theme.colorScheme.primaryContainer
                                    .withValues(alpha: 0.2),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusXl),
                          ),
                          child: Icon(
                            Icons.notifications_active_outlined,
                            size: 80,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        Text(
                          'لا تفوتك أي دفعة!',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurface,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.base),
                        Text(
                          'سنُذكّرك بـ:',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        _NotificationFeatureItem(
                          icon: Icons.access_time,
                          title: 'الطلبات المتأخرة',
                          color: theme.colorScheme.error,
                        ),
                        const SizedBox(height: AppSpacing.base),
                        _NotificationFeatureItem(
                          icon: Icons.warning_amber_outlined,
                          title: 'اقتراب حد الميزانية',
                          color: Colors.amber.shade700,
                        ),
                        const SizedBox(height: AppSpacing.base),
                        _NotificationFeatureItem(
                          icon: Icons.sms_outlined,
                          title: 'رسائل بنكية جديدة',
                          color: theme.colorScheme.secondary,
                        ),
                        const SizedBox(height: AppSpacing.base),
                        _NotificationFeatureItem(
                          icon: Icons.calendar_today_outlined,
                          title: 'ملخص أسبوعي كل أحد',
                          color: theme.colorScheme.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: theme.colorScheme.primary,
                              foregroundColor: theme.colorScheme.onPrimary,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusLg),
                              ),
                            ),
                            onPressed: () => _enableNotifications(context),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.notifications_active,
                                  size: 20,
                                  color: theme.colorScheme.onPrimary,
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Text(
                                  'تفعيل التنبيهات',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: theme.colorScheme.onPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.base),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor:
                                  theme.colorScheme.onSurfaceVariant,
                              side:
                                  BorderSide(color: theme.colorScheme.outline),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusLg),
                              ),
                            ),
                            onPressed: () => _skipNotifications(context),
                            child: Text(
                              'ليس الآن — سأفعّله لاحقاً',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _enableNotifications(BuildContext context) async {
    final settingsRepo = context.read<SettingsRepository>();
    await settingsRepo.setNotificationsAsked(true);
    if (context.mounted) {
      context.go('/orders');
    }
  }

  Future<void> _skipNotifications(BuildContext context) async {
    final settingsRepo = context.read<SettingsRepository>();
    await settingsRepo.setNotificationsAsked(true);
    if (context.mounted) {
      context.go('/orders');
    }
  }
}

class _NotificationFeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _NotificationFeatureItem({
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.base),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: theme.colorScheme.outline),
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
            child: Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
