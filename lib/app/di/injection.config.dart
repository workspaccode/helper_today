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

import '../../database/app_database.dart' as _i234;
import '../../database/daos/categories_dao.dart' as _i658;
import '../../database/daos/orders_dao.dart' as _i382;
import '../../database/daos/report_dao.dart' as _i213;
import '../../features/categories/data/repositories/category_repository_impl.dart'
    as _i894;
import '../../features/categories/domain/repositories/category_repository.dart'
    as _i266;
import '../../features/categories/presentation/cubit/category_cubit.dart'
    as _i93;
import '../../features/orders/data/repositories/order_repository_impl.dart'
    as _i376;
import '../../features/orders/domain/repositories/order_repository.dart'
    as _i543;
import '../../features/orders/domain/usecases/create_order.dart' as _i725;
import '../../features/orders/domain/usecases/delete_order.dart' as _i227;
import '../../features/orders/domain/usecases/get_orders.dart' as _i941;
import '../../features/orders/domain/usecases/update_order.dart' as _i502;
import '../../features/orders/domain/usecases/update_order_status.dart'
    as _i407;
import '../../features/orders/presentation/bloc/orders_bloc.dart' as _i349;
import '../../features/orders/presentation/cubit/order_form_cubit.dart' as _i90;
import 'database_module.dart' as _i384;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final databaseModule = _$DatabaseModule();
    gh.factory<_i90.OrderFormCubit>(() => _i90.OrderFormCubit());
    gh.singleton<_i234.AppDatabase>(() => databaseModule.database);
    gh.singleton<_i382.OrdersDao>(
        () => databaseModule.ordersDao(gh<_i234.AppDatabase>()));
    gh.singleton<_i658.CategoriesDao>(
        () => databaseModule.categoriesDao(gh<_i234.AppDatabase>()));
    gh.singleton<_i213.ReportDao>(
        () => databaseModule.reportDao(gh<_i234.AppDatabase>()));
    gh.factory<_i266.CategoryRepository>(
        () => _i894.CategoryRepositoryImpl(gh<_i658.CategoriesDao>()));
    gh.factory<_i543.OrderRepository>(
        () => _i376.OrderRepositoryImpl(gh<_i382.OrdersDao>()));
    gh.factory<_i93.CategoryCubit>(
        () => _i93.CategoryCubit(gh<_i266.CategoryRepository>()));
    gh.factory<_i941.GetOrders>(
        () => _i941.GetOrders(gh<_i543.OrderRepository>()));
    gh.factory<_i502.UpdateOrder>(
        () => _i502.UpdateOrder(gh<_i543.OrderRepository>()));
    gh.factory<_i227.DeleteOrder>(
        () => _i227.DeleteOrder(gh<_i543.OrderRepository>()));
    gh.factory<_i725.CreateOrder>(
        () => _i725.CreateOrder(gh<_i543.OrderRepository>()));
    gh.factory<_i407.UpdateOrderStatus>(
        () => _i407.UpdateOrderStatus(gh<_i543.OrderRepository>()));
    gh.factory<_i349.OrdersBloc>(() => _i349.OrdersBloc(
          gh<_i941.GetOrders>(),
          gh<_i227.DeleteOrder>(),
          gh<_i407.UpdateOrderStatus>(),
        ));
    return this;
  }
}

class _$DatabaseModule extends _i384.DatabaseModule {}
