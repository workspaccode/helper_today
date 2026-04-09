import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:helper_today/app/di/injection.dart';
import 'package:helper_today/app/router/app_router.dart';
import 'package:helper_today/core/design_system/themes/app_theme.dart';
import 'package:helper_today/features/invoices/presentation/cubit/invoice_cubit.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<InvoiceCubit>(),
      child: MaterialApp.router(
        title: 'مساعدي اليوم',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(isArabic: true),
        darkTheme: AppTheme.dark(isArabic: true),
        themeMode: ThemeMode.system,
        routerConfig: AppRouter.router,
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
  }
}
