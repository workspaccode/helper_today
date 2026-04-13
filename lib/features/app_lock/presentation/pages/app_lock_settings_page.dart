import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/app_lock/presentation/cubit/app_lock_cubit.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';

class AppLockSettingsPage extends StatefulWidget {
  const AppLockSettingsPage({super.key});

  @override
  State<AppLockSettingsPage> createState() => _AppLockSettingsPageState();
}

class _AppLockSettingsPageState extends State<AppLockSettingsPage> {
  @override
  void initState() {
    super.initState();
    context.read<AppLockCubit>().initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('قفل التطبيق'),
      ),
      body: BlocConsumer<AppLockCubit, AppLockState>(
        listener: (context, state) {
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error!),
                backgroundColor: AppColors.error,
              ),
            );
            context.read<AppLockCubit>().clearError();
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildHeaderCard(state),
              const SizedBox(height: 16),
              _buildBiometricCard(state),
              const SizedBox(height: 16),
              _buildToggleCard(state),
              const SizedBox(height: 24),
              _buildSecurityTips(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeaderCard(AppLockState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                state.isAppLockEnabled ? Icons.lock : Icons.lock_open,
                size: 48,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              state.isAppLockEnabled ? 'التطبيق مقفل' : 'التطبيق غير مقفل',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              state.isAppLockEnabled
                  ? 'يلزم التحقق من هويتك لفتح التطبيق'
                  : 'قم بتفعيل القفل لحماية بياناتك',
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBiometricCard(AppLockState state) {
    if (!state.isBiometricAvailable) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.warning_amber,
                  color: AppColors.warning,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'المصادقة البيومترية غير متوفرة',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'هذا الجهاز لا يدعم البصمة أو Face ID',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.security, color: AppColors.success),
                SizedBox(width: 8),
                Text(
                  'طرق التحقق المتاحة',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...state.availableBiometrics.map((bio) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        _getBiometricIcon(bio),
                        color: AppColors.success,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(bio),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.check_circle,
                        color: AppColors.success,
                        size: 16,
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleCard(AppLockState state) {
    return Card(
      child: SwitchListTile(
        title: const Text(
          'تفعيل قفل التطبيق',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: const Text(
          'يتطلب التحقق عند فتح التطبيق',
        ),
        secondary: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: state.isAppLockEnabled
                ? AppColors.success.withOpacity(0.1)
                : Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.fingerprint,
            color: state.isAppLockEnabled ? AppColors.success : Colors.grey,
          ),
        ),
        value: state.isAppLockEnabled,
        onChanged: state.isBiometricAvailable
            ? (value) => context.read<AppLockCubit>().toggleAppLock(value)
            : null,
      ),
    );
  }

  Widget _buildSecurityTips() {
    return Card(
      color: AppColors.info.withOpacity(0.05),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.lightbulb_outline, color: AppColors.info),
                SizedBox(width: 8),
                Text(
                  'نصائح أمنية',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildTip('سجّل بصمتك فقط من إعدادات الجهاز'),
            _buildTip('لا تشارك بياناتك مع أي شخص'),
            _buildTip('حدّث التطبيق لآخر إصدار'),
          ],
        ),
      ),
    );
  }

  Widget _buildTip(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check, color: AppColors.success, size: 16),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  IconData _getBiometricIcon(String biometric) {
    switch (biometric.toLowerCase()) {
      case 'fingerprint':
        return Icons.fingerprint;
      case 'face id':
        return Icons.face;
      case 'iris':
        return Icons.remove_red_eye;
      default:
        return Icons.lock;
    }
  }
}
