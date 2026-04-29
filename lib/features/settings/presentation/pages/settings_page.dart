import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/settings/data/services/drive_backup_service.dart';
import 'package:helper_today/features/settings/data/services/google_auth_service.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.base),
        children: [
          _buildGoogleSection(),
          const SizedBox(height: AppSpacing.base),
          _buildBackupSection(),
          const SizedBox(height: AppSpacing.base),
          _buildAboutSection(),
        ],
      ),
    );
  }

  Widget _buildGoogleSection() {
    final user = GoogleAuthService.currentUser;
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.primary.withValues(alpha: 0.1),
              child: user?.photoUrl != null
                  ? ClipOval(
                      child: Image.network(user!.photoUrl!, fit: BoxFit.cover))
                  : const Icon(Icons.person, color: AppColors.primary),
            ),
            title: Text(user?.displayName ?? 'غير مسجل الدخول'),
            subtitle: Text(user?.email ?? 'سجّل دخولك لتفعيل الباك أب'),
          ),
          const Divider(height: 0),
          if (user == null)
            ListTile(
              leading: const Icon(Icons.login, color: AppColors.primary),
              title: const Text('تسجيل الدخول بـ Google'),
              trailing: const Icon(Icons.chevron_right),
              onTap: _signIn,
            )
          else
            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.error),
              title: const Text('تسجيل الخروج',
                  style: TextStyle(color: AppColors.error)),
              onTap: _signOut,
            ),
        ],
      ),
    );
  }

  Widget _buildBackupSection() {
    final isSignedIn = GoogleAuthService.isSignedIn;
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.base, AppSpacing.base, AppSpacing.base, 0),
            child: Text('النسخ الاحتياطي',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.textSecondary,
                    )),
          ),
          ListTile(
            leading: Icon(
              Icons.backup,
              color: isSignedIn ? AppColors.primary : AppColors.textSecondary,
            ),
            title: const Text('رفع نسخة احتياطية'),
            subtitle: const Text('حفظ البيانات على Google Drive'),
            enabled: isSignedIn && !_isLoading,
            trailing: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.cloud_upload_outlined),
            onTap: isSignedIn ? _backup : null,
          ),
          const Divider(height: 0),
          ListTile(
            leading: Icon(
              Icons.restore,
              color: isSignedIn ? AppColors.primary : AppColors.textSecondary,
            ),
            title: const Text('استعادة نسخة احتياطية'),
            subtitle: const Text('تحميل البيانات من Google Drive'),
            enabled: isSignedIn && !_isLoading,
            trailing: const Icon(Icons.cloud_download_outlined),
            onTap: isSignedIn ? _restore : null,
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('الإصدار'),
            trailing: const Text('2.0.0',
                style: TextStyle(color: AppColors.textSecondary)),  // ignore: prefer_const_constructors
          ),
        ],
      ),
    );
  }

  Future<void> _signIn() async {
    setState(() => _isLoading = true);
    try {
      await GoogleAuthService.signIn();
      setState(() {});
    } catch (e) {
      _showError('فشل تسجيل الدخول: ${e.toString()}');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _signOut() async {
    await GoogleAuthService.signOut();
    setState(() {});
  }

  Future<void> _backup() async {
    setState(() => _isLoading = true);
    try {
      await DriveBackupService.backup();
      _showSuccess('تم حفظ النسخة الاحتياطية بنجاح');
    } catch (e) {
      _showError('فشل الباك أب: ${e.toString()}');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _restore() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('استعادة البيانات'),
        content: const Text(
            'سيتم استبدال البيانات الحالية بالنسخة الاحتياطية. هل أنت متأكد؟'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('إلغاء')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('استعادة',
                style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _isLoading = true);
    try {
      await DriveBackupService.restore();
      _showSuccess('تمت الاستعادة — أعد تشغيل التطبيق');
    } catch (e) {
      _showError('فشل الاستعادة: ${e.toString()}');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showSuccess(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: AppColors.statusPaid,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showError(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
