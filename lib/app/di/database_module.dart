import 'package:injectable/injectable.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/daos/categories_dao.dart';
import 'package:helper_today/database/daos/invoices_dao.dart';
import 'package:helper_today/database/daos/orders_dao.dart';
import 'package:helper_today/database/daos/plans_dao.dart';
import 'package:helper_today/database/daos/report_dao.dart';
import 'package:helper_today/database/daos/sms_dao.dart';

@module
abstract class DatabaseModule {
  @singleton
  AppDatabase get database => AppDatabase();

  @singleton
  OrdersDao ordersDao(AppDatabase db) => db.ordersDao;

  @singleton
  InvoicesDao invoicesDao(AppDatabase db) => db.invoicesDao;

  @singleton
  SmsDao smsDao(AppDatabase db) => db.smsDao;

  @singleton
  CategoriesDao categoriesDao(AppDatabase db) => db.categoriesDao;

  @singleton
  PlansDao plansDao(AppDatabase db) => db.plansDao;

  @singleton
  ReportDao reportDao(AppDatabase db) => db.reportDao;
}
