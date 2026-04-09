import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:helper_today/database/daos/categories_dao.dart';
import 'package:helper_today/database/daos/invoices_dao.dart';
import 'package:helper_today/database/daos/orders_dao.dart';
import 'package:helper_today/database/daos/plans_dao.dart';
import 'package:helper_today/database/daos/report_dao.dart';
import 'package:helper_today/database/daos/sms_dao.dart';
import 'package:helper_today/database/tables/categories_table.dart';
import 'package:helper_today/database/tables/invoices_table.dart';
import 'package:helper_today/database/tables/orders_table.dart';
import 'package:helper_today/database/tables/sms_records_table.dart';
import 'package:helper_today/database/tables/user_plans_table.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    OrdersTable,
    InvoicesTable,
    SmsRecordsTable,
    CategoriesTable,
    UserPlansTable,
  ],
  daos: [
    OrdersDao,
    InvoicesDao,
    SmsDao,
    CategoriesDao,
    PlansDao,
    ReportDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await categoriesDao.seedDefaults();
        },
        onUpgrade: (m, from, to) async {
          // Future migrations will be added here
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
    final dir = await getApplicationDocumentsDirectory();
    final file = p.join(dir.path, 'helper_today.sqlite');
    if (kDebugMode) {
      debugPrint('Database path: $file');
    }
    return NativeDatabase.createInBackground(File(file));
  });
}
