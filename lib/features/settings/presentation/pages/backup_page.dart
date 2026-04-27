import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:helper_today/app/di/injection.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/core/services/backup_service.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

class BackupPage extends StatefulWidget {
  const BackupPage({super.key});

  @override
  State<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends State<BackupPage> {
  final _backup = getIt<BackupService>();
  bool _isWorking = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lastBackup = _backup.lastBackupDate;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'النسخ الاحتياطي',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          _buildStatusCard(context, lastBackup),
          const SizedBox(height: AppSpacing.lg),
          _buildAutoBackupTile(context),
          const SizedBox(height: AppSpacing.lg),
          _buildSectionHeader(context, 'إجراءات'),
          const SizedBox(height: AppSpacing.sm),
          _buildActionButton(
            context,
            icon: Icons.cloud_upload_outlined,
            label: 'تصدير نسخة احتياطية',
            subtitle: 'حفظ البيانات في ملف مشفر',
            color: theme.colorScheme.primary,
            onTap: _isWorking ? null : () => _exportBackup(context),
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildActionButton(
            context,
            icon: Icons.cloud_download_outlined,
            label: 'استيراد نسخة احتياطية',
            subtitle: 'استعادة البيانات من ملف',
            color: theme.colorScheme.secondary,
            onTap: _isWorking ? null : () => _importBackup(context),
          ),
          const SizedBox(height: AppSpacing.xl),
          _buildInfoBox(context),
        ],
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context, DateTime? lastBackup) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hasBackup = lastBackup != null;
    final isRecent = hasBackup &&
        DateTime.now().difference(lastBackup).inDays < 7;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isRecent
              ? [colorScheme.primary, colorScheme.primaryContainer]
              : [colorScheme.error, colorScheme.errorContainer],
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
              isRecent ? Icons.shield_outlined : Icons.warning_amber_outlined,
              size: 36,
              color: colorScheme.onPrimary,
            ),
          ),
          const SizedBox(width: AppSpacing.base),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isRecent ? 'بياناتك محمية' : 'لا توجد نسخة احتياطية حديثة',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  hasBackup
                      ? 'آخر نسخة: ${DateFormat('d MMM yyyy، HH:mm', 'ar').format(lastBackup)}'
                      : 'لم يتم إنشاء أي نسخة احتياطية بعد',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onPrimary.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAutoBackupTile(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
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
          child: Icon(Icons.schedule, color: colorScheme.primary, size: 20),
        ),
        title: Text(
          'النسخ الاحتياطي التلقائي',
          style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          'نسخة احتياطية أسبوعية تلقائية',
          style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant),
        ),
        trailing: Switch(
          value: _backup.autoBackupEnabled,
          onChanged: (value) async {
            await _backup.setAutoBackup(value);
            setState(() {});
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final colorScheme = Theme.of(context).colorScheme;
    return Text(
      title,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String subtitle,
    required Color color,
    required VoidCallback? onTap,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(
          label,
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
        trailing: _isWorking
            ? const SizedBox(
                width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
            : Icon(Icons.chevron_right, color: colorScheme.onSurfaceVariant),
        onTap: onTap,
      ),
    );
  }

  Widget _buildInfoBox(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.base),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
            color: colorScheme.secondaryContainer.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline,
              color: colorScheme.secondary, size: 20),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              'الملفات مشفرة بكلمة مرور. '
              'احفظ كلمة المرور في مكان آمن — '
              'لا يمكن استعادة البيانات بدونها.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSecondaryContainer,
                    height: 1.5,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _exportBackup(BuildContext context) async {
    final password = await _askPassword(context, isConfirm: true);
    if (password == null || !mounted) return;

    setState(() => _isWorking = true);
    try {
      final file = await _backup.exportBackup(password);
      if (!mounted) return;
      setState(() {});
      await Share.shareXFiles(
        [XFile(file.path)],
        subject: 'نسخة احتياطية - Helper Today',
      );
    } catch (e) {
      if (!mounted) return;
      _showError(context, 'فشل التصدير: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _isWorking = false);
    }
  }

  Future<void> _importBackup(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['htb'],
    );
    if (result == null || result.files.single.path == null) return;
    if (!mounted) return;

    final password = await _askPassword(context, isConfirm: false);
    if (password == null || !mounted) return;

    setState(() => _isWorking = true);
    try {
      await _backup.importBackup(
        File(result.files.single.path!),
        password,
      );
      if (!mounted) return;
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('تم استيراد البيانات بنجاح'),
          backgroundColor: Theme.of(context).colorScheme.primary,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      _showError(
        context,
        e.toString().contains('غير صالح')
            ? 'ملف غير صالح أو كلمة مرور خاطئة'
            : 'فشل الاستيراد: ${e.toString()}',
      );
    } finally {
      if (mounted) setState(() => _isWorking = false);
    }
  }

  Future<String?> _askPassword(BuildContext context,
      {required bool isConfirm}) async {
    final ctrl1 = TextEditingController();
    final ctrl2 = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final result = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(isConfirm ? 'تعيين كلمة المرور' : 'أدخل كلمة المرور'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: ctrl1,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'كلمة المرور',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                validator: (v) =>
                    (v == null || v.length < 4) ? 'على الأقل 4 أحرف' : null,
              ),
              if (isConfirm) ...[
                const SizedBox(height: AppSpacing.base),
                TextFormField(
                  controller: ctrl2,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'تأكيد كلمة المرور',
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                  validator: (v) =>
                      v != ctrl1.text ? 'كلمات المرور غير متطابقة' : null,
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(ctx, ctrl1.text);
              }
            },
            child: Text(isConfirm ? 'تصدير' : 'استيراد'),
          ),
        ],
      ),
    );

    ctrl1.dispose();
    ctrl2.dispose();
    return result;
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
