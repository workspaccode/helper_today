import 'package:flutter/material.dart';

abstract class SettingsRepository {
  Future<bool> hasCompletedOnboarding();
  Future<void> setOnboardingCompleted(bool completed);
  Future<bool> isDarkMode();
  Future<void> setDarkMode(bool enabled);
  Future<String?> getLanguage();
  Future<void> setLanguage(String language);
  Future<ThemeMode> getThemeMode();
  Future<void> setThemeMode(ThemeMode mode);

  // Onboarding Flow Flags (SSOT)
  Future<bool> isOnboardingDone();
  Future<void> setOnboardingDone(bool done);

  Future<bool> isPlanSelected();
  Future<void> setPlanSelected(bool selected);
  Future<String?> getPlanType();
  Future<void> setPlanType(String type);
  Future<double?> getMonthlyBudget();
  Future<void> setMonthlyBudget(double budget);

  Future<bool> isSmsPermissionAsked();
  Future<void> setSmsPermissionAsked(bool asked);

  Future<bool> isNotificationsAsked();
  Future<void> setNotificationsAsked(bool asked);

  Future<bool> isAppLockEnabled();
  Future<void> setAppLockEnabled(bool enabled);
}
