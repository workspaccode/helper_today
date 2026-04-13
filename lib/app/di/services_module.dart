import 'package:helper_today/core/services/data_clear_service.dart';
import 'package:helper_today/core/services/notification_service.dart';
import 'package:helper_today/core/services/sms_auto_link_service.dart';
import 'package:helper_today/database/app_database.dart';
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
  NotificationService notificationService() => NotificationService();

  @lazySingleton
  SmsAutoLinkService smsAutoLinkService(
    SmsDao smsDao,
    OrdersDao ordersDao,
  ) =>
      SmsAutoLinkService(smsDao, ordersDao);
}
