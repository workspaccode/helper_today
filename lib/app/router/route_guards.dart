import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/features/settings/domain/repositories/settings_repository.dart';

class RouteGuards {
  final SettingsRepository _settingsRepository;

  RouteGuards(this._settingsRepository);

  Future<String> getInitialRoute() async {
    final hasCompletedOnboarding = await _settingsRepository.hasCompletedOnboarding();
    return hasCompletedOnboarding ? '/orders' : '/onboarding';
  }

  String? redirect(BuildContext context, GoRouterState state) {
    return null;
  }
}
