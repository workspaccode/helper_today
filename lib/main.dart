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

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = AppBlocObserver();

  await configureDependencies();

  runApp(
    MultiBlocProvider(
      providers: [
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
        ],
        child: const App(),
      ),
    ),
  );
}
