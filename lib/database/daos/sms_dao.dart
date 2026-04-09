import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/tables/sms_records_table.dart';

part 'sms_dao.g.dart';

@DriftAccessor(tables: [SmsRecordsTable])
class SmsDao extends DatabaseAccessor<AppDatabase> with _$SmsDaoMixin {
  SmsDao(super.db);

  Stream<List<SmsRecordRow>> watchAll() =>
      (select(smsRecordsTable)
            ..orderBy([(t) => OrderingTerm.desc(t.receivedAt)]))
          .watch();

  Stream<List<SmsRecordRow>> watchUnlinked() =>
      (select(smsRecordsTable)
            ..where((t) => t.isLinked.equals(false))
            ..orderBy([(t) => OrderingTerm.desc(t.receivedAt)]))
          .watch();

  Future<SmsRecordRow?> findByHash(String hash) =>
      (select(smsRecordsTable)..where((t) => t.rawHash.equals(hash)))
          .getSingleOrNull();

  Future<int> insertRecord(SmsRecordsTableCompanion entry) =>
      into(smsRecordsTable).insert(entry, mode: InsertMode.insertOrIgnore);

  Future<void> markLinked(int id, int orderId) =>
      (update(smsRecordsTable)..where((t) => t.id.equals(id))).write(
        SmsRecordsTableCompanion(
          isLinked: const Value(true),
          matchedOrderId: Value(orderId),
        ),
      );

  Future<int> deleteById(int id) =>
      (delete(smsRecordsTable)..where((t) => t.id.equals(id))).go();
}
