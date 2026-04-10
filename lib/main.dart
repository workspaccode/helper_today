import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/app/app.dart';
import 'package:helper_today/app/di/injection.dart';
import 'package:helper_today/app/observers/app_bloc_observer.dart';
import 'package:helper_today/features/categories/presentation/cubit/category_cubit.dart';
import 'package:helper_today/features/orders/domain/usecases/create_order.dart';
import 'package:helper_today/features/orders/domain/usecases/delete_order.dart';
import 'package:helper_today/features/orders/domain/usecases/get_orders.dart';
import 'package:helper_today/features/orders/domain/usecases/update_order.dart';
import 'package:helper_today/features/orders/domain/usecases/update_order_status.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:helper_today/features/orders/presentation/cubit/order_form_cubit.dart';
import 'package:helper_today/features/plans/presentation/cubit/plan_cubit.dart';
import 'package:helper_today/features/settings/domain/repositories/settings_repository.dart';
import 'package:helper_today/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Setup BLoC observer
  Bloc.observer = AppBlocObserver();

  // Initialize SharedPreferences before DI
  final prefs = await SharedPreferences.getInstance();

  // Configure dependency injection
  await configureDependencies();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(
          create: (_) => getIt<ThemeCubit>(),
        ),
        BlocProvider<PlanCubit>(
          create: (_) => getIt<PlanCubit>()..init(),
        ),
        BlocProvider<OrdersBloc>(
          create: (_) => getIt<OrdersBloc>(),
        ),
        BlocProvider<OrderFormCubit>(
          create: (_) => getIt<OrderFormCubit>(),
        ),
        BlocProvider<CategoryCubit>(
          create: (_) => getIt<CategoryCubit>()..watchAll(),
        ),
      ],
      child: MultiRepositoryProvider(
        providers: [
          RepositoryProvider<CreateOrder>(
            create: (_) => getIt<CreateOrder>(),
          ),
          RepositoryProvider<UpdateOrder>(
            create: (_) => getIt<UpdateOrder>(),
          ),
          RepositoryProvider<DeleteOrder>(
            create: (_) => getIt<DeleteOrder>(),
          ),
          RepositoryProvider<GetOrders>(
            create: (_) => getIt<GetOrders>(),
          ),
          RepositoryProvider<UpdateOrderStatus>(
            create: (_) => getIt<UpdateOrderStatus>(),
          ),
          RepositoryProvider<SettingsRepository>(
            create: (_) => getIt<SettingsRepository>(),
          ),
        ],
        child: App(prefs: prefs),
      ),
    ),
  );
}
