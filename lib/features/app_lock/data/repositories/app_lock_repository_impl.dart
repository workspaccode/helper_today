import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:helper_today/features/app_lock/domain/repositories/app_lock_repository.dart';
import 'package:helper_today/core/platform/biometric/biometric_service.dart';

@LazySingleton(as: AppLockRepository)
class AppLockRepositoryImpl implements AppLockRepository {
  final SharedPreferences _prefs;
  final BiometricService _biometricService;

  static const _keyAppLockEnabled = 'app_lock_enabled';

  AppLockRepositoryImpl(this._prefs, this._biometricService);

  @override
  Future<bool> isBiometricAvailable() async {
    return await _biometricService.isAvailable();
  }

  @override
  Future<bool> isAppLockEnabled() async {
    return _prefs.getBool(_keyAppLockEnabled) ?? false;
  }

  @override
  Future<void> setAppLockEnabled(bool enabled) async {
    await _prefs.setBool(_keyAppLockEnabled, enabled);
  }

  @override
  Future<bool> authenticate({String reason = 'التحقق من هويتك'}) async {
    return await _biometricService.authenticate(reason: reason);
  }

  @override
  Future<List<String>> getAvailableBiometrics() async {
    return await _biometricService.getAvailableTypes();
  }
}
