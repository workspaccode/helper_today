import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/app/di/injection.dart';
import 'package:helper_today/features/app_lock/presentation/cubit/app_lock_cubit.dart';
import 'package:helper_today/features/app_lock/presentation/pages/app_lock_settings_page.dart';
import 'package:helper_today/features/app_lock/presentation/pages/lock_screen_page.dart';
import 'package:helper_today/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:helper_today/features/family_transfers/presentation/cubit/family_transfers_cubit.dart';
import 'package:helper_today/features/family_transfers/presentation/pages/family_transfers_page.dart';
import 'package:helper_today/features/invoice_generator/presentation/cubit/invoice_generator_cubit.dart';
import 'package:helper_today/features/invoice_generator/presentation/pages/invoice_generator_page.dart';
import 'package:helper_today/features/invoices/presentation/cubit/invoice_cubit.dart';
import 'package:helper_today/features/invoices/presentation/pages/invoices_page.dart';
import 'package:helper_today/features/notifications/presentation/pages/notifications_page.dart';
import 'package:helper_today/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:helper_today/features/onboarding/presentation/pages/notification_permissions_page.dart';
import 'package:helper_today/features/onboarding/presentation/pages/security_lock_page.dart';
import 'package:helper_today/features/onboarding/presentation/pages/sms_permissions_page.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_event.dart';
import 'package:helper_today/features/orders/presentation/pages/monthly_commitments_page.dart';
import 'package:helper_today/features/orders/presentation/pages/order_detail_page.dart';
import 'package:helper_today/features/orders/presentation/pages/order_form_page.dart';
import 'package:helper_today/features/orders/presentation/pages/orders_page.dart';
import 'package:helper_today/features/orders/presentation/pages/scan_receipt_page.dart';
import 'package:helper_today/features/orders/presentation/pages/recurring_orders_page.dart';
import 'package:helper_today/features/orders/presentation/pages/weekly_plan_page.dart';
import 'package:helper_today/features/plans/presentation/pages/plan_selection_page.dart';
import 'package:helper_today/features/recurring_commitments/presentation/cubit/recurring_commitments_cubit.dart';
import 'package:helper_today/features/recurring_commitments/presentation/pages/recurring_commitments_page.dart';
import 'package:helper_today/features/reports/presentation/cubit/report_cubit.dart';
import 'package:helper_today/features/reports/presentation/pages/reports_page.dart';
import 'package:helper_today/features/salary_report/presentation/cubit/salary_report_cubit.dart';
import 'package:helper_today/features/salary_report/presentation/pages/salary_report_page.dart';
import 'package:helper_today/features/savings_goals/presentation/cubit/savings_goals_cubit.dart';
import 'package:helper_today/features/savings_goals/presentation/pages/savings_goals_page.dart';
import 'package:helper_today/features/search/presentation/pages/search_page.dart';
import 'package:helper_today/features/settings/presentation/pages/backup_page.dart';
import 'package:helper_today/features/settings/presentation/pages/settings_page.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_bloc.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_event.dart';
import 'package:helper_today/features/sms_tracker/presentation/pages/bank_management_page.dart';
import 'package:helper_today/features/sms_tracker/presentation/pages/sms_detail_page.dart';
import 'package:helper_today/features/sms_tracker/presentation/pages/sms_inbox_page.dart';
import 'package:helper_today/features/sms_tracker/presentation/pages/smart_linking_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/onboarding',
    debugLogDiagnostics: true,
    routes: routes,
  );

  static final List<RouteBase> routes = [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingPage(),
    ),
    GoRoute(
      path: '/onboarding/permissions',
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<SmsTrackerBloc>(),
        child: const SmsPermissionsPage(),
      ),
    ),
    GoRoute(
      path: '/onboarding/notifications',
      builder: (context, state) => const NotificationPermissionsPage(),
    ),
    GoRoute(
      path: '/onboarding/security',
      builder: (context, state) => const SecurityLockPage(),
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) => const SearchPage(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsPage(),
    ),
    ShellRoute(
      builder: (context, state, child) => _AppShell(child: child),
      routes: [
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => MultiBlocProvider(
            providers: [
              BlocProvider(
                  create: (_) => getIt<ReportCubit>()..loadThisMonth()),
              BlocProvider(
                  create: (_) =>
                      getIt<OrdersBloc>()..add(const OrdersLoadRequested())),
            ],
            child: const DashboardPage(),
          ),
        ),
        GoRoute(
          path: '/orders',
          builder: (context, state) => const OrdersPage(),
          routes: [
            GoRoute(
              path: 'new',
              builder: (context, state) => const OrderFormPage(),
            ),
            GoRoute(
              path: 'scan',
              builder: (context, state) => const ScanReceiptPage(),
            ),
            GoRoute(
              path: ':id',
              builder: (context, state) {
                final order = state.extra as OrderEntity?;
                if (order == null) {
                  return const Scaffold(
                    body: Center(child: Text('الطلب غير موجود')),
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
          path: '/orders/commitments',
          builder: (context, state) => BlocProvider(
            create: (_) =>
                getIt<OrdersBloc>()..add(const OrdersLoadRequested()),
            child: const MonthlyCommitmentsPage(),
          ),
        ),
        GoRoute(
          path: '/orders/weekly',
          builder: (context, state) => BlocProvider(
            create: (_) =>
                getIt<OrdersBloc>()..add(const OrdersLoadRequested()),
            child: const WeeklyPlanPage(),
          ),
        ),
        GoRoute(
          path: '/orders/recurring',
          builder: (context, state) => BlocProvider(
            create: (_) =>
                getIt<OrdersBloc>()..add(const OrdersLoadRequested()),
            child: const RecurringOrdersPage(),
          ),
        ),
        GoRoute(
          path: '/plans',
          builder: (context, state) => const PlanSelectionPage(),
        ),
        GoRoute(
          path: '/invoices',
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<InvoiceCubit>(),
            child: const InvoicesPage(),
          ),
        ),
        GoRoute(
          path: '/reports',
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<ReportCubit>(),
            child: const ReportsPage(),
          ),
        ),
        GoRoute(
          path: '/sms',
          builder: (context, state) => BlocProvider(
            create: (_) =>
                getIt<SmsTrackerBloc>()..add(const SmsTrackerStarted()),
            child: const SmsInboxPage(),
          ),
          routes: [
            GoRoute(
              path: ':id',
              builder: (context, state) {
                final id = int.parse(state.pathParameters['id']!);
                return BlocProvider.value(
                  value: getIt<SmsTrackerBloc>(),
                  child: SmsDetailPage(smsId: id),
                );
              },
            ),
          ],
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsPage(),
        ),
        GoRoute(
          path: '/settings/backup',
          builder: (context, state) => const BackupPage(),
        ),
        GoRoute(
          path: '/family-transfers',
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<FamilyTransfersCubit>(),
            child: const FamilyTransfersPage(),
          ),
        ),
        GoRoute(
          path: '/recurring-commitments',
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<RecurringCommitmentsCubit>(),
            child: const RecurringCommitmentsPage(),
          ),
        ),
        GoRoute(
          path: '/savings-goals',
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<SavingsGoalsCubit>(),
            child: const SavingsGoalsPage(),
          ),
        ),
        GoRoute(
          path: '/salary-report',
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<SalaryReportCubit>(),
            child: const SalaryReportPage(),
          ),
        ),
        GoRoute(
          path: '/app-lock',
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<AppLockCubit>(),
            child: const AppLockSettingsPage(),
          ),
        ),
      ],
    ),
    GoRoute(
      path: '/lock',
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<AppLockCubit>(),
        child: const LockScreenPage(),
      ),
    ),
    GoRoute(
      path: '/banks',
      builder: (context, state) => const BankManagementPage(),
    ),
    GoRoute(
      path: '/auto-link',
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<SmsTrackerBloc>(),
        child: const AutoLinkingHubPage(),
      ),
    ),
    GoRoute(
      path: '/create-invoice',
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<InvoiceGeneratorCubit>(),
        child: const InvoiceGeneratorPage(),
      ),
    ),
  ];
}

class _AppShell extends StatefulWidget {
  const _AppShell({required this.child});
  final Widget child;

  @override
  State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  int _currentIndex = 0;

  final _destinations = const [
    (path: '/dashboard', icon: Icons.dashboard_outlined, label: 'الرئيسية'),
    (path: '/orders', icon: Icons.receipt_long, label: 'الطلبات'),
    (path: '/sms', icon: Icons.sms, label: 'الرسائل'),
    (path: '/invoices', icon: Icons.description, label: 'الفواتير'),
    (path: '/settings', icon: Icons.settings, label: 'المزيد'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) {
          setState(() => _currentIndex = i);
          context.go(_destinations[i].path);
        },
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
