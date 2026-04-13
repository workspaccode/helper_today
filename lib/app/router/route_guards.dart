import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/features/settings/domain/repositories/settings_repository.dart';

class RouteGuards {
  final SettingsRepository _settingsRepository;

  RouteGuards(this._settingsRepository);

  Future<String> getInitialRoute() async {
    final onboardingDone = await _settingsRepository.isOnboardingDone();
    final planSelected = await _settingsRepository.isPlanSelected();
    final smsAsked = await _settingsRepository.isSmsPermissionAsked();
    final notifAsked = await _settingsRepository.isNotificationsAsked();

    if (!onboardingDone) return '/onboarding';
    if (!planSelected) return '/plans';
    if (!smsAsked) return '/onboarding/permissions';
    if (!notifAsked) return '/onboarding/notifications';

    return '/orders';
  }

  String? redirect(BuildContext context, GoRouterState state) {
    return null;
  }
}
