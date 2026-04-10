import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/app/di/injection.dart';
import 'package:helper_today/app/router/app_router.dart';
import 'package:helper_today/core/design_system/themes/app_theme.dart';
import 'package:helper_today/features/invoices/presentation/cubit/invoice_cubit.dart';
import 'package:helper_today/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

class App extends StatefulWidget {
  const App({super.key, required this.prefs});
  final SharedPreferences prefs;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  GoRouter? _router;

  @override
  void initState() {
    super.initState();
    _initRouter();
  }

  void _initRouter() {
    final hasCompletedOnboarding =
        widget.prefs.getBool('onboarding_completed') ?? false;
    final initialLocation = hasCompletedOnboarding ? '/orders' : '/onboarding';

    _router = GoRouter(
      initialLocation: initialLocation,
      debugLogDiagnostics: true,
      routes: AppRouter.routes,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return BlocProvider(
          create: (_) => getIt<InvoiceCubit>(),
          child: MaterialApp.router(
            title: 'Helper Today',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(isArabic: true),
            darkTheme: AppTheme.dark(isArabic: true),
            themeMode: themeMode,
            routerConfig: _router!,
            locale: const Locale('ar'),
            supportedLocales: const [
              Locale('ar'),
              Locale('en'),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            builder: (context, child) {
              return Directionality(
                textDirection: TextDirection.rtl,
                child: child!,
              );
            },
          ),
        );
      },
    );
  }
}
