import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/settings/domain/repositories/settings_repository.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_bloc.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_event.dart';

class SmsPermissionsPage extends StatelessWidget {
  const SmsPermissionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) return const _IosManualEntryInfo();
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
                                theme.colorScheme.secondaryContainer
                                    .withValues(alpha: 0.5),
                                theme.colorScheme.secondaryContainer
                                    .withValues(alpha: 0.2)
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusXl),
                          ),
                          child: Icon(
                            Icons.sms_outlined,
                            size: 80,
                            color: theme.colorScheme.secondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        Text(
                          'صلاحية قراءة الرسائل',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurface,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.base),
                        Text(
                          'نحتاج صلاحية قراءة رسائل البنوك لاستخراج المعلومات المالية تلقائياً',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        const _PermissionItem(
                          icon: Icons.message_outlined,
                          title: 'قراءة رسائل البنوك',
                          description: 'لاستخراج المبالغ والمعاملات المالية',
                        ),
                        const SizedBox(height: AppSpacing.base),
                        const _PermissionItem(
                          icon: Icons.notifications_outlined,
                          title: 'تلقي الإشعارات',
                          description: 'للتنبيه بالمعاملات الجديدة',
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
                            onPressed: () => _requestPermission(context),
                            child: Text(
                              'منح الصلاحية',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.onPrimary,
                                fontWeight: FontWeight.w600,
                              ),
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
                            onPressed: () => _skipPermission(context),
                            child: Text(
                              'تخطي للآن',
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

  void _requestPermission(BuildContext context) {
    context.read<SmsTrackerBloc>().add(const SmsPermissionRequested());
    _completePermission(context);
  }

  void _skipPermission(BuildContext context) {
    _completePermission(context);
  }

  Future<void> _completePermission(BuildContext context) async {
    final settingsRepo = context.read<SettingsRepository>();
    await settingsRepo.setSmsPermissionAsked(true);
    if (context.mounted) {
      context.go('/onboarding/notifications');
    }
  }
}

class _IosManualEntryInfo extends StatelessWidget {
  const _IosManualEntryInfo();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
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
                              theme.colorScheme.tertiaryContainer
                                  .withValues(alpha: 0.5),
                              theme.colorScheme.tertiaryContainer
                                  .withValues(alpha: 0.2),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusXl),
                        ),
                        child: Icon(
                          Icons.edit_note_outlined,
                          size: 80,
                          color: theme.colorScheme.tertiary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        'الإدخال اليدوي',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.onSurface,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.base),
                      Text(
                        'قراءة الرسائل البنكية غير متاحة على iOS، يمكنك إضافة معاملاتك يدوياً أو عبر مسح الإيصالات بالكاميرا',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _InfoItem(
                        icon: Icons.add_circle_outline,
                        title: 'إضافة يدوية',
                        description: 'أضف طلباتك ومصروفاتك يدوياً بسرعة',
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(height: AppSpacing.base),
                      _InfoItem(
                        icon: Icons.document_scanner_outlined,
                        title: 'مسح الإيصالات',
                        description: 'التقط صورة للإيصال لاستخراج البيانات تلقائياً',
                        color: theme.colorScheme.secondary,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusLg),
                        ),
                      ),
                      onPressed: () => _continue(context),
                      child: Text(
                        'متابعة',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _continue(BuildContext context) async {
    final settingsRepo = context.read<SettingsRepository>();
    await settingsRepo.setSmsPermissionAsked(true);
    if (context.mounted) context.go('/onboarding/notifications');
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _InfoItem({
    required this.icon,
    required this.title,
    required this.description,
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
              color: color.withValues(alpha: 0.15),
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
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                Text(
                  description,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PermissionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _PermissionItem({
    required this.icon,
    required this.title,
    required this.description,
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
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Icon(icon, color: theme.colorScheme.primary, size: 24),
          ),
          const SizedBox(width: AppSpacing.base),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                Text(
                  description,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
