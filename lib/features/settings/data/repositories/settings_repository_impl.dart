import 'package:flutter/material.dart';
import 'package:helper_today/core/constants/app_constants.dart';
import 'package:helper_today/features/settings/domain/repositories/settings_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@Injectable(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._prefs);
  final SharedPreferences _prefs;

  static const _onboardingKey = 'onboarding_completed';
  static const _darkModeKey = 'dark_mode';
  static const _languageKey = 'language';
  static const _themeModeKey = 'theme_mode';

  @override
  Future<bool> hasCompletedOnboarding() async {
    return _prefs.getBool(_onboardingKey) ?? false;
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) async {
    await _prefs.setBool(_onboardingKey, completed);
  }

  @override
  Future<bool> isDarkMode() async {
    return _prefs.getBool(_darkModeKey) ?? false;
  }

  @override
  Future<void> setDarkMode(bool enabled) async {
    await _prefs.setBool(_darkModeKey, enabled);
  }

  @override
  Future<String?> getLanguage() async {
    return _prefs.getString(_languageKey);
  }

  @override
  Future<void> setLanguage(String language) async {
    await _prefs.setString(_languageKey, language);
  }

  @override
  Future<ThemeMode> getThemeMode() async {
    final index = _prefs.getInt(_themeModeKey);
    if (index == null) return ThemeMode.system;
    return ThemeMode.values[index];
  }

  @override
  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setInt(_themeModeKey, mode.index);
  }

  // Onboarding Flow Flags (SSOT)
  @override
  Future<bool> isOnboardingDone() async {
    return _prefs.getBool(AppConstants.prefOnboardingDone) ?? false;
  }

  @override
  Future<void> setOnboardingDone(bool done) async {
    await _prefs.setBool(AppConstants.prefOnboardingDone, done);
  }

  @override
  Future<bool> isPlanSelected() async {
    return _prefs.getBool(AppConstants.prefPlanSelected) ?? false;
  }

  @override
  Future<void> setPlanSelected(bool selected) async {
    await _prefs.setBool(AppConstants.prefPlanSelected, selected);
  }

  @override
  Future<String?> getPlanType() async {
    return _prefs.getString(AppConstants.prefPlanType);
  }

  @override
  Future<void> setPlanType(String type) async {
    await _prefs.setString(AppConstants.prefPlanType, type);
  }

  @override
  Future<double?> getMonthlyBudget() async {
    return _prefs.getDouble(AppConstants.prefMonthlyBudget);
  }

  @override
  Future<void> setMonthlyBudget(double budget) async {
    await _prefs.setDouble(AppConstants.prefMonthlyBudget, budget);
  }

  @override
  Future<bool> isSmsPermissionAsked() async {
    return _prefs.getBool(AppConstants.prefSmsPermissionAsked) ?? false;
  }

  @override
  Future<void> setSmsPermissionAsked(bool asked) async {
    await _prefs.setBool(AppConstants.prefSmsPermissionAsked, asked);
  }

  @override
  Future<bool> isNotificationsAsked() async {
    return _prefs.getBool(AppConstants.prefNotificationsAsked) ?? false;
  }

  @override
  Future<void> setNotificationsAsked(bool asked) async {
    await _prefs.setBool(AppConstants.prefNotificationsAsked, asked);
  }

  @override
  Future<bool> isAppLockEnabled() async {
    return _prefs.getBool(AppConstants.prefAppLockEnabled) ?? false;
  }

  @override
  Future<void> setAppLockEnabled(bool enabled) async {
    await _prefs.setBool(AppConstants.prefAppLockEnabled, enabled);
  }
}
