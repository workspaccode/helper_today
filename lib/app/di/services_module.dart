import 'package:helper_today/core/services/data_clear_service.dart';
import 'package:helper_today/database/app_database.dart';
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
}
