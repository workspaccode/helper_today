import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/settings/presentation/cubit/theme_cubit.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'الإعدادات',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return ListView(
            padding: const EdgeInsets.all(AppSpacing.base),
            children: [
              _buildProfileCard(context),
              const SizedBox(height: AppSpacing.lg),
              const _SectionHeader(
                  title: 'المظهر والعرض', icon: Icons.palette_outlined),
              _SettingsTile(
                icon: Icons.light_mode,
                title: 'الوضع الفاتح',
                subtitle: 'تفعيل المظهر الفاتح',
                trailing: Switch(
                  value: themeMode == ThemeMode.light,
                  onChanged: (value) {
                    context.read<ThemeCubit>().setThemeMode(
                          value ? ThemeMode.light : ThemeMode.dark,
                        );
                  },
                ),
              ),
              _SettingsTile(
                icon: Icons.dark_mode,
                title: 'الوضع الداكن',
                subtitle: 'تفعيل المظهر الداكن',
                trailing: Switch(
                  value: themeMode == ThemeMode.dark,
                  onChanged: (value) {
                    context.read<ThemeCubit>().setThemeMode(
                          value ? ThemeMode.dark : ThemeMode.light,
                        );
                  },
                ),
              ),
              const Divider(),
              const _SectionHeader(
                  title: 'الطلبات والتنظيم', icon: Icons.folder_outlined),
              _SettingsTile(
                icon: Icons.calendar_month,
                title: 'الالتزامات الشهرية',
                subtitle: 'إدارة المصاريف الثابتة',
                onTap: () => context.push('/orders/commitments'),
              ),
              _SettingsTile(
                icon: Icons.view_week,
                title: 'المخطط الأسبوعي',
                subtitle: 'تخطيط مشتريات الأسبوع',
                onTap: () => context.push('/orders/weekly'),
              ),
              _SettingsTile(
                icon: Icons.repeat,
                title: 'الطلبات المتكررة',
                subtitle: 'إدارة الاشتراكات الدورية',
                onTap: () => context.push('/orders/recurring'),
              ),
              const Divider(),
              const _SectionHeader(
                  title: 'النظام والأمان', icon: Icons.security_outlined),
              _SettingsTile(
                icon: Icons.account_balance,
                title: 'إدارة البنوك',
                subtitle: 'التحكم في مزامنة البنوك',
                onTap: () => context.push('/banks'),
              ),
              _SettingsTile(
                icon: Icons.lock_outline,
                title: 'قفل التطبيق',
                subtitle: 'تفعيل الحماية بالرمز',
                onTap: () => context.push('/onboarding/security'),
              ),
              _SettingsTile(
                icon: Icons.sms_outlined,
                title: 'صلاحيات الرسائل',
                subtitle: 'إدارة صلاحيات SMS',
                onTap: () => context.push('/onboarding/permissions'),
              ),
              const Divider(),
              const _SectionHeader(
                  title: 'حول التطبيق', icon: Icons.info_outline),
              _SettingsTile(
                icon: Icons.help_outline,
                title: 'المساعدة والدعم',
                subtitle: 'الأسئلة الشائعة',
                onTap: () {},
              ),
              _SettingsTile(
                icon: Icons.star_outline,
                title: 'تقييم التطبيق',
                subtitle: 'شاركنا رأيك',
                onTap: () {},
              ),
              const Divider(),
              const _SectionHeader(
                title: 'إدارة البيانات',
                icon: Icons.storage_outlined,
              ),
              _SettingsTile(
                icon: Icons.backup_outlined,
                title: 'النسخ الاحتياطي',
                subtitle: 'تصدير واستيراد بياناتك',
                onTap: () => context.push('/settings/backup'),
              ),
              _SettingsTile(
                icon: Icons.delete_forever,
                title: 'مسح جميع البيانات',
                subtitle: 'حذف قاعدة البيانات والإعدادات',
                onTap: () => _showClearDataConfirmation(context),
              ),
              const SizedBox(height: AppSpacing.base),
              Center(
                child: Text(
                  'Helper Today v1.0.0',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colorScheme.primary, colorScheme.primaryContainer],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.base),
            decoration: BoxDecoration(
              color: colorScheme.onPrimary.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.person,
              size: 40,
              color: colorScheme.onPrimary,
            ),
          ),
          const SizedBox(width: AppSpacing.base),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'مرحباً بك',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colorScheme.onPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  'إدارة مالية ذكية',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colorScheme.onPrimary.withValues(alpha: 0.7),
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showClearDataConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('مسح جميع البيانات'),
        content: const Text(
          'هل أنت متأكد من مسح جميع البيانات؟\n'
          'سيتم حذف جميع الطلبات والفواتير والإعدادات.\n'
          'لا يمكن التراجع عن هذا الإجراء.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () {
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم مسح جميع البيانات'),
                ),
              );
            },
            child: const Text('مسح'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon});
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: colorScheme.primary),
          const SizedBox(width: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          child: Icon(icon, color: colorScheme.primary, size: 20),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        subtitle: Text(
          subtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
        ),
        trailing: trailing ??
            Icon(Icons.chevron_right, color: colorScheme.onSurfaceVariant),
        onTap: onTap,
      ),
    );
  }
}
