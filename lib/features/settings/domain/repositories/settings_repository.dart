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
}
