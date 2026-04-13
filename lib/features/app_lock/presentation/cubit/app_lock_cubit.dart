import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/app_lock/domain/repositories/app_lock_repository.dart';

part 'app_lock_state.dart';

class AppLockCubit extends Cubit<AppLockState> {
  final AppLockRepository _repository;

  AppLockCubit(this._repository) : super(const AppLockState());

  Future<void> initialize() async {
    emit(state.copyWith(isLoading: true));

    try {
      final isAvailable = await _repository.isBiometricAvailable();
      final isEnabled = await _repository.isAppLockEnabled();
      final biometrics = await _repository.getAvailableBiometrics();

      emit(state.copyWith(
        isLoading: false,
        isBiometricAvailable: isAvailable,
        isAppLockEnabled: isEnabled,
        availableBiometrics: biometrics,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
    }
  }

  Future<bool> authenticate() async {
    emit(state.copyWith(isAuthenticating: true));

    try {
      final success = await _repository.authenticate(
        reason: 'التحقق من هويتك لفتح التطبيق',
      );

      emit(state.copyWith(
        isAuthenticating: false,
        isAuthenticated: success,
      ));

      return success;
    } catch (e) {
      emit(state.copyWith(
        isAuthenticating: false,
        error: e.toString(),
      ));
      return false;
    }
  }

  Future<void> toggleAppLock(bool enabled) async {
    if (enabled && !state.isBiometricAvailable) {
      emit(state.copyWith(
          error: 'المصادقة البيومترية غير متوفرة على هذا الجهاز'));
      return;
    }

    emit(state.copyWith(isLoading: true));

    try {
      if (enabled) {
        final success = await _repository.authenticate(
          reason: 'تأكيد هويتك لتفعيل قفل التطبيق',
        );
        if (!success) {
          emit(state.copyWith(isLoading: false, error: 'فشل التحقق'));
          return;
        }
      }

      await _repository.setAppLockEnabled(enabled);
      emit(state.copyWith(
        isLoading: false,
        isAppLockEnabled: enabled,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
    }
  }

  void clearError() {
    emit(state.copyWith(error: null));
  }

  void resetAuthState() {
    emit(state.copyWith(isAuthenticated: false));
  }
}
