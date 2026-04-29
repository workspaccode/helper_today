import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/features/home/presentation/pages/home_page.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/presentation/pages/order_detail_page.dart';
import 'package:helper_today/features/orders/presentation/pages/order_form_page.dart';
import 'package:helper_today/features/orders/presentation/pages/orders_page.dart';
import 'package:helper_today/features/settings/presentation/pages/settings_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/home',
    debugLogDiagnostics: true,
    routes: [
      ShellRoute(
        builder: (context, state, child) => _AppShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomePage(),
          ),
          GoRoute(
            path: '/expenses',
            builder: (context, state) => const OrdersPage(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const OrderFormPage(),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) {
                  final order = state.extra as OrderEntity?;
                  if (order == null) {
                    return const Scaffold(
                      body: Center(child: Text('مصروف غير موجود')),
                    );
                  }
                  return OrderDetailPage(order: order);
                },
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) {
                      final order = state.extra as OrderEntity?;
                      return OrderFormPage(existingOrder: order);
                    },
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/reports',
            builder: (context, state) =>
                const _PlaceholderPage(title: 'التقارير'),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsPage(),
          ),
        ],
      ),
    ],
  );
}

class _AppShell extends StatelessWidget {
  const _AppShell({required this.child});
  final Widget child;

  static const _destinations = [
    (path: '/home', icon: Icons.home_outlined, label: 'الرئيسية'),
    (path: '/expenses', icon: Icons.receipt_long, label: 'المصاريف'),
    (path: '/reports', icon: Icons.bar_chart, label: 'التقارير'),
    (path: '/settings', icon: Icons.settings_outlined, label: 'الإعدادات'),
  ];

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final currentIndex = _destinations.indexWhere(
      (d) => location.startsWith(d.path),
    );

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex < 0 ? 0 : currentIndex,
        onDestinationSelected: (i) => context.go(_destinations[i].path),
        destinations: _destinations
            .map(
              (d) => NavigationDestination(
                icon: Icon(d.icon),
                label: d.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Center(
          child: Text(
            '$title — قريباً',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
      );
}
