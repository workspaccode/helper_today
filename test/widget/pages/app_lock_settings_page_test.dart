import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/app_lock/presentation/cubit/app_lock_cubit.dart';
import 'package:helper_today/features/app_lock/presentation/pages/app_lock_settings_page.dart';

void main() {
  group('AppLockSettingsPage Widget Tests', () {
    testWidgets('should display app lock page title', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: AppLockSettingsPage(),
        ),
      );

      expect(find.text('قفل التطبيق'), findsOneWidget);
    });

    testWidgets('should show loading indicator when loading', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockAppLockCubit(isLoading: true),
            child: const AppLockSettingsPage(),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should display app lock status card', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockAppLockCubit(isAppLockEnabled: true),
            child: const AppLockSettingsPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('التطبيق مقفل'), findsOneWidget);
    });

    testWidgets('should display unlock status when disabled', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockAppLockCubit(isAppLockEnabled: false),
            child: const AppLockSettingsPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('التطبيق غير مقفل'), findsOneWidget);
    });

    testWidgets('should display biometric availability message',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockAppLockCubit(
              isBiometricAvailable: true,
              availableBiometrics: ['Fingerprint', 'Face ID'],
            ),
            child: const AppLockSettingsPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('طرق التحقق المتاحة'), findsOneWidget);
      expect(find.text('Fingerprint'), findsOneWidget);
    });

    testWidgets('should display biometric not available warning',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockAppLockCubit(
              isBiometricAvailable: false,
            ),
            child: const AppLockSettingsPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('المصادقة البيومترية غير متوفرة'), findsOneWidget);
    });

    testWidgets('should display toggle switch', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockAppLockCubit(
              isBiometricAvailable: true,
            ),
            child: const AppLockSettingsPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byType(SwitchListTile), findsOneWidget);
    });

    testWidgets('should display security tips card', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockAppLockCubit(),
            child: const AppLockSettingsPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('نصائح أمنية'), findsOneWidget);
    });
  });
}

class _MockAppLockCubit extends Cubit<AppLockState> {
  _MockAppLockCubit({
    bool isLoading = false,
    bool isBiometricAvailable = true,
    bool isAppLockEnabled = false,
    List<String> availableBiometrics = const ['Fingerprint'],
    String? error,
  }) : super(AppLockState(
          isLoading: isLoading,
          isBiometricAvailable: isBiometricAvailable,
          isAppLockEnabled: isAppLockEnabled,
          availableBiometrics: availableBiometrics,
          error: error,
        ));
}
