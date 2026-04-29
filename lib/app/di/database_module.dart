import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/daos/categories_dao.dart';
import 'package:helper_today/database/daos/orders_dao.dart';
import 'package:helper_today/database/daos/report_dao.dart';
import 'package:injectable/injectable.dart';

@module
abstract class DatabaseModule {
  @singleton
  AppDatabase get database => AppDatabase();

  @singleton
  OrdersDao ordersDao(AppDatabase db) => db.ordersDao;

  @singleton
  CategoriesDao categoriesDao(AppDatabase db) => db.categoriesDao;

  @singleton
  ReportDao reportDao(AppDatabase db) => db.reportDao;
}
