import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:helper_today/database/daos/categories_dao.dart';
import 'package:helper_today/database/daos/family_transfers_dao.dart';
import 'package:helper_today/database/daos/invoices_dao.dart';
import 'package:helper_today/database/daos/orders_dao.dart';
import 'package:helper_today/database/daos/plans_dao.dart';
import 'package:helper_today/database/daos/recurring_commitments_dao.dart';
import 'package:helper_today/database/daos/report_dao.dart';
import 'package:helper_today/database/daos/savings_goals_dao.dart';
import 'package:helper_today/database/daos/sms_dao.dart';
import 'package:helper_today/database/tables/categories_table.dart';
import 'package:helper_today/database/tables/family_transfers_table.dart';
import 'package:helper_today/database/tables/invoices_table.dart';
import 'package:helper_today/database/tables/orders_table.dart';
import 'package:helper_today/database/tables/recurring_commitments_table.dart';
import 'package:helper_today/database/tables/savings_goals_table.dart';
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
    RecurringCommitmentsTable,
    FamilyTransfersTable,
    SavingsGoalsTable,
  ],
  daos: [
    OrdersDao,
    InvoicesDao,
    SmsDao,
    CategoriesDao,
    PlansDao,
    ReportDao,
    RecurringCommitmentsDao,
    FamilyTransfersDao,
    SavingsGoalsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await categoriesDao.seedDefaults();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(recurringCommitmentsTable);
            await m.createTable(familyTransfersTable);
            await m.createTable(savingsGoalsTable);
          }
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
