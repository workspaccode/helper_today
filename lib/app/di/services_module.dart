import 'package:helper_today/core/services/backup_service.dart';
import 'package:helper_today/core/services/category_suggestion_service.dart';
import 'package:helper_today/core/services/currency_service.dart';
import 'package:helper_today/core/services/data_clear_service.dart';
import 'package:helper_today/core/services/receipt_ocr_service.dart';
import 'package:helper_today/core/services/sms_auto_link_service.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/daos/categories_dao.dart';
import 'package:helper_today/database/daos/orders_dao.dart';
import 'package:helper_today/database/daos/sms_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class ServicesModule {
  @singleton
  DataClearService dataClearService(
    AppDatabase database,
    SharedPreferences prefs,
  ) =>
      DataClearService(database, prefs);

  @lazySingleton
  SmsAutoLinkService smsAutoLinkService(
    SmsDao smsDao,
    OrdersDao ordersDao,
  ) =>
      SmsAutoLinkService(smsDao, ordersDao);

  @lazySingleton
  BackupService backupService(
    AppDatabase database,
    SharedPreferences prefs,
  ) =>
      BackupService(database, prefs);

  @lazySingleton
  CurrencyService currencyService(SharedPreferences prefs) =>
      CurrencyService(prefs);

  @lazySingleton
  ReceiptOcrService receiptOcrService() => ReceiptOcrService();

  @lazySingleton
  CategorySuggestionService categorySuggestionService(
    CategoriesDao categoriesDao,
    SharedPreferences prefs,
  ) =>
      CategorySuggestionService(categoriesDao, prefs);
}
