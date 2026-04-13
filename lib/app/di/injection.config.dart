// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../core/platform/biometric/android_biometric_service.dart' as _i101;
import '../../core/platform/biometric/biometric_service.dart' as _i202;
import '../../core/platform/sms_inbox_service.dart' as _i285;
import '../../core/platform/sms_listener_service.dart' as _i166;
import '../../core/platform/sms_permission_service.dart' as _i62;
import '../../core/platform/telephony_sms_service.dart' as _i1035;
import '../../core/services/data_clear_service.dart' as _i406;
import '../../core/services/notification_service.dart' as _i4;
import '../../core/services/sms_auto_link_service.dart' as _i148;
import '../../database/app_database.dart' as _i234;
import '../../database/daos/categories_dao.dart' as _i658;
import '../../database/daos/family_transfers_dao.dart' as _i321;
import '../../database/daos/invoices_dao.dart' as _i47;
import '../../database/daos/orders_dao.dart' as _i382;
import '../../database/daos/plans_dao.dart' as _i556;
import '../../database/daos/recurring_commitments_dao.dart' as _i512;
import '../../database/daos/report_dao.dart' as _i213;
import '../../database/daos/savings_goals_dao.dart' as _i678;
import '../../database/daos/sms_dao.dart' as _i623;
import '../../features/app_lock/data/repositories/app_lock_repository_impl.dart'
    as _i501;
import '../../features/app_lock/domain/repositories/app_lock_repository.dart'
    as _i303;
import '../../features/app_lock/presentation/cubit/app_lock_cubit.dart'
    as _i110;
import '../../features/categories/data/repositories/category_repository_impl.dart'
    as _i894;
import '../../features/categories/domain/repositories/category_repository.dart'
    as _i266;
import '../../features/categories/presentation/cubit/category_cubit.dart'
    as _i93;
import '../../features/family_transfers/presentation/cubit/family_transfers_cubit.dart'
    as _i109;
import '../../features/invoice_generator/presentation/cubit/invoice_generator_cubit.dart'
    as _i445;
import '../../features/invoices/data/repositories/invoice_repository_impl.dart'
    as _i240;
import '../../features/invoices/data/services/invoice_pdf_service.dart'
    as _i632;
import '../../features/invoices/domain/repositories/invoice_repository.dart'
    as _i433;
import '../../features/invoices/presentation/cubit/invoice_cubit.dart' as _i71;
import '../../features/orders/data/repositories/order_repository_impl.dart'
    as _i376;
import '../../features/orders/data/services/order_linking_service.dart'
    as _i513;
import '../../features/orders/domain/repositories/order_repository.dart'
    as _i543;
import '../../features/orders/domain/usecases/create_order.dart' as _i725;
import '../../features/orders/domain/usecases/delete_order.dart' as _i227;
import '../../features/orders/domain/usecases/get_orders.dart' as _i941;
import '../../features/orders/domain/usecases/link_sms_to_order.dart' as _i787;
import '../../features/orders/domain/usecases/update_order.dart' as _i502;
import '../../features/orders/domain/usecases/update_order_status.dart'
    as _i407;
import '../../features/orders/domain/usecases/watch_overdue_orders.dart'
    as _i432;
import '../../features/orders/presentation/bloc/orders_bloc.dart' as _i349;
import '../../features/orders/presentation/cubit/order_form_cubit.dart' as _i90;
import '../../features/plans/data/repositories/plan_repository_impl.dart'
    as _i761;
import '../../features/plans/domain/repositories/plan_repository.dart' as _i746;
import '../../features/plans/domain/usecases/get_active_plan.dart' as _i653;
import '../../features/plans/domain/usecases/switch_plan.dart' as _i520;
import '../../features/plans/presentation/cubit/plan_cubit.dart' as _i472;
import '../../features/recurring_commitments/presentation/cubit/recurring_commitments_cubit.dart'
    as _i821;
import '../../features/reports/data/repositories/report_repository_impl.dart'
    as _i246;
import '../../features/reports/data/services/budget_monitor_service.dart'
    as _i239;
import '../../features/reports/domain/repositories/report_repository.dart'
    as _i939;
import '../../features/reports/presentation/cubit/report_cubit.dart' as _i402;
import '../../features/salary_report/presentation/cubit/salary_report_cubit.dart'
    as _i567;
import '../../features/savings_goals/presentation/cubit/savings_goals_cubit.dart'
    as _i332;
import '../../features/settings/data/repositories/settings_repository_impl.dart'
    as _i955;
import '../../features/settings/domain/repositories/settings_repository.dart'
    as _i674;
import '../../features/settings/presentation/cubit/theme_cubit.dart' as _i124;
import '../../features/sms_tracker/data/repositories/sms_repository_impl.dart'
    as _i971;
import '../../features/sms_tracker/domain/repositories/sms_repository.dart'
    as _i529;
import '../../features/sms_tracker/presentation/bloc/sms_tracker_bloc.dart'
    as _i836;
import 'database_module.dart' as _i384;
import 'services_module.dart' as _i205;
import 'shared_prefs_module.dart' as _i295;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final databaseModule = _$DatabaseModule();
    final sharedPrefsModule = _$SharedPrefsModule();
    final servicesModule = _$ServicesModule();
    gh.factory<_i632.InvoicePdfService>(() => _i632.InvoicePdfService());
    gh.factory<_i513.OrderLinkingService>(() => _i513.OrderLinkingService());
    gh.factory<_i90.OrderFormCubit>(() => _i90.OrderFormCubit());
    gh.singleton<_i234.AppDatabase>(() => databaseModule.database);
    await gh.singletonAsync<_i460.SharedPreferences>(
      () => sharedPrefsModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i4.NotificationService>(() => _i4.NotificationService());
    gh.factory<_i62.SmsPermissionService>(
        () => _i1035.AndroidSmsPermissionService());
    gh.factory<_i166.SmsListenerService>(
        () => _i1035.AndroidSmsListenerService());
    gh.factory<_i674.SettingsRepository>(
        () => _i955.SettingsRepositoryImpl(gh<_i460.SharedPreferences>()));
    gh.factory<_i285.SmsInboxService>(() => _i1035.AndroidSmsInboxService());
    gh.singleton<_i406.DataClearService>(() => servicesModule.dataClearService(
          gh<_i234.AppDatabase>(),
          gh<_i460.SharedPreferences>(),
        ));
    gh.singleton<_i124.ThemeCubit>(
        () => _i124.ThemeCubit(gh<_i674.SettingsRepository>()));
    gh.singleton<_i382.OrdersDao>(
        () => databaseModule.ordersDao(gh<_i234.AppDatabase>()));
    gh.singleton<_i47.InvoicesDao>(
        () => databaseModule.invoicesDao(gh<_i234.AppDatabase>()));
    gh.singleton<_i623.SmsDao>(
        () => databaseModule.smsDao(gh<_i234.AppDatabase>()));
    gh.singleton<_i658.CategoriesDao>(
        () => databaseModule.categoriesDao(gh<_i234.AppDatabase>()));
    gh.singleton<_i556.PlansDao>(
        () => databaseModule.plansDao(gh<_i234.AppDatabase>()));
    gh.singleton<_i213.ReportDao>(
        () => databaseModule.reportDao(gh<_i234.AppDatabase>()));
    gh.singleton<_i321.FamilyTransfersDao>(
        () => databaseModule.familyTransfersDao(gh<_i234.AppDatabase>()));
    gh.singleton<_i512.RecurringCommitmentsDao>(
        () => databaseModule.recurringCommitmentsDao(gh<_i234.AppDatabase>()));
    gh.singleton<_i678.SavingsGoalsDao>(
        () => databaseModule.savingsGoalsDao(gh<_i234.AppDatabase>()));
    gh.factory<_i266.CategoryRepository>(
        () => _i894.CategoryRepositoryImpl(gh<_i658.CategoriesDao>()));
    gh.factory<_i939.ReportRepository>(
        () => _i246.ReportRepositoryImpl(gh<_i213.ReportDao>()));
    gh.factory<_i433.InvoiceRepository>(
        () => _i240.InvoiceRepositoryImpl(gh<_i47.InvoicesDao>()));
    gh.factory<_i746.PlanRepository>(
        () => _i761.PlanRepositoryImpl(gh<_i556.PlansDao>()));
    gh.factory<_i239.BudgetMonitorService>(() => _i239.BudgetMonitorService(
          gh<_i213.ReportDao>(),
          gh<_i746.PlanRepository>(),
        ));
    gh.factory<_i543.OrderRepository>(
        () => _i376.OrderRepositoryImpl(gh<_i382.OrdersDao>()));
    gh.lazySingleton<_i148.SmsAutoLinkService>(
        () => servicesModule.smsAutoLinkService(
              gh<_i623.SmsDao>(),
              gh<_i382.OrdersDao>(),
            ));
    gh.factory<_i202.BiometricService>(() => _i101.AndroidBiometricService());
    gh.factory<_i303.AppLockRepository>(() => _i501.AppLockRepositoryImpl(
          gh<_i460.SharedPreferences>(),
          gh<_i202.BiometricService>(),
        ));
    gh.factory<_i110.AppLockCubit>(
        () => _i110.AppLockCubit(gh<_i303.AppLockRepository>()));
    gh.factory<_i529.SmsRepository>(() => _i971.SmsRepositoryImpl(
          gh<_i623.SmsDao>(),
          gh<_i285.SmsInboxService>(),
        ));
    gh.factory<_i653.GetActivePlan>(
        () => _i653.GetActivePlan(gh<_i746.PlanRepository>()));
    gh.factory<_i520.SwitchPlan>(
        () => _i520.SwitchPlan(gh<_i746.PlanRepository>()));
    gh.factory<_i402.ReportCubit>(() => _i402.ReportCubit(
          gh<_i939.ReportRepository>(),
          gh<_i239.BudgetMonitorService>(),
        ));
    gh.factory<_i93.CategoryCubit>(
        () => _i93.CategoryCubit(gh<_i266.CategoryRepository>()));
    gh.factory<_i725.CreateOrder>(
        () => _i725.CreateOrder(gh<_i543.OrderRepository>()));
    gh.factory<_i227.DeleteOrder>(
        () => _i227.DeleteOrder(gh<_i543.OrderRepository>()));
    gh.factory<_i941.GetOrders>(
        () => _i941.GetOrders(gh<_i543.OrderRepository>()));
    gh.factory<_i787.LinkSmsToOrder>(
        () => _i787.LinkSmsToOrder(gh<_i543.OrderRepository>()));
    gh.factory<_i502.UpdateOrder>(
        () => _i502.UpdateOrder(gh<_i543.OrderRepository>()));
    gh.factory<_i407.UpdateOrderStatus>(
        () => _i407.UpdateOrderStatus(gh<_i543.OrderRepository>()));
    gh.factory<_i432.WatchOverdueOrders>(
        () => _i432.WatchOverdueOrders(gh<_i543.OrderRepository>()));
    gh.factory<_i71.InvoiceCubit>(() => _i71.InvoiceCubit(
          gh<_i433.InvoiceRepository>(),
          gh<_i543.OrderRepository>(),
          gh<_i632.InvoicePdfService>(),
        ));
    gh.factory<_i445.InvoiceGeneratorCubit>(
        () => _i445.InvoiceGeneratorCubit(gh<_i632.InvoicePdfService>()));
    gh.factory<_i109.FamilyTransfersCubit>(
        () => _i109.FamilyTransfersCubit(gh<_i321.FamilyTransfersDao>()));
    gh.factory<_i821.RecurringCommitmentsCubit>(() =>
        _i821.RecurringCommitmentsCubit(gh<_i512.RecurringCommitmentsDao>()));
    gh.factory<_i332.SavingsGoalsCubit>(
        () => _i332.SavingsGoalsCubit(gh<_i678.SavingsGoalsDao>()));
    gh.factory<_i567.SalaryReportCubit>(() => _i567.SalaryReportCubit(
          gh<_i382.OrdersDao>(),
          gh<_i321.FamilyTransfersDao>(),
          gh<_i512.RecurringCommitmentsDao>(),
          gh<_i678.SavingsGoalsDao>(),
        ));
    gh.factory<_i836.SmsTrackerBloc>(() => _i836.SmsTrackerBloc(
          gh<_i529.SmsRepository>(),
          gh<_i62.SmsPermissionService>(),
          gh<_i166.SmsListenerService>(),
          gh<_i433.InvoiceRepository>(),
          gh<_i543.OrderRepository>(),
          gh<_i148.SmsAutoLinkService>(),
        ));
    gh.factory<_i472.PlanCubit>(() => _i472.PlanCubit(
          gh<_i653.GetActivePlan>(),
          gh<_i520.SwitchPlan>(),
        ));
    gh.factory<_i349.OrdersBloc>(() => _i349.OrdersBloc(
          gh<_i941.GetOrders>(),
          gh<_i227.DeleteOrder>(),
          gh<_i407.UpdateOrderStatus>(),
        ));
    return this;
  }
}

class _$DatabaseModule extends _i384.DatabaseModule {}

class _$SharedPrefsModule extends _i295.SharedPrefsModule {}

class _$ServicesModule extends _i205.ServicesModule {}
