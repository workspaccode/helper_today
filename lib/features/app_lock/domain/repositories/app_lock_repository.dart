abstract class AppLockRepository {
  Future<bool> isBiometricAvailable();
  Future<bool> isAppLockEnabled();
  Future<void> setAppLockEnabled(bool enabled);
  Future<bool> authenticate({String reason});
  Future<List<String>> getAvailableBiometrics();
}
