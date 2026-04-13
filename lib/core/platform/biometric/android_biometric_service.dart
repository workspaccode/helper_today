import 'package:local_auth/local_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:helper_today/core/platform/biometric/biometric_service.dart';

@LazySingleton(as: BiometricService)
class AndroidBiometricService implements BiometricService {
  final LocalAuthentication _localAuth = LocalAuthentication();

  @override
  Future<bool> isAvailable() async {
    try {
      final canAuthenticateWithBiometrics = await _localAuth.canCheckBiometrics;
      final canAuthenticate =
          canAuthenticateWithBiometrics || await _localAuth.isDeviceSupported();
      return canAuthenticate;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<List<String>> getAvailableTypes() async {
    try {
      final availableBiometrics = await _localAuth.getAvailableBiometrics();
      return availableBiometrics.map((b) {
        switch (b) {
          case BiometricType.face:
            return 'Face ID';
          case BiometricType.fingerprint:
            return 'Fingerprint';
          case BiometricType.iris:
            return 'Iris';
          case BiometricType.strong:
            return 'Biometric';
          case BiometricType.weak:
            return 'Biometric';
        }
      }).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<bool> authenticate({required String reason}) async {
    try {
      final didAuthenticate = await _localAuth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: false,
        ),
      );
      return didAuthenticate;
    } catch (e) {
      return false;
    }
  }
}
