part of 'app_lock_cubit.dart';

class AppLockState {
  final bool isLoading;
  final bool isAuthenticating;
  final bool isAuthenticated;
  final bool isBiometricAvailable;
  final bool isAppLockEnabled;
  final List<String> availableBiometrics;
  final String? error;

  const AppLockState({
    this.isLoading = false,
    this.isAuthenticating = false,
    this.isAuthenticated = false,
    this.isBiometricAvailable = false,
    this.isAppLockEnabled = false,
    this.availableBiometrics = const [],
    this.error,
  });

  AppLockState copyWith({
    bool? isLoading,
    bool? isAuthenticating,
    bool? isAuthenticated,
    bool? isBiometricAvailable,
    bool? isAppLockEnabled,
    List<String>? availableBiometrics,
    String? error,
  }) {
    return AppLockState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticating: isAuthenticating ?? this.isAuthenticating,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isBiometricAvailable: isBiometricAvailable ?? this.isBiometricAvailable,
      isAppLockEnabled: isAppLockEnabled ?? this.isAppLockEnabled,
      availableBiometrics: availableBiometrics ?? this.availableBiometrics,
      error: error,
    );
  }
}
