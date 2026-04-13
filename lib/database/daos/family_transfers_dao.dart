import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/tables/family_transfers_table.dart';

part 'family_transfers_dao.g.dart';

@DriftAccessor(tables: [FamilyTransfersTable])
class FamilyTransfersDao extends DatabaseAccessor<AppDatabase>
    with _$FamilyTransfersDaoMixin {
  FamilyTransfersDao(super.db);

  Stream<List<FamilyTransferRow>> watchAll() => (select(familyTransfersTable)
        ..orderBy([(t) => OrderingTerm.desc(t.transferDate)]))
      .watch();

  Stream<List<FamilyTransferRow>> watchByYear(int year) {
    final start = DateTime(year, 1, 1);
    final end = DateTime(year, 12, 31, 23, 59, 59);
    return (select(familyTransfersTable)
          ..where((t) =>
              t.transferDate.isBiggerOrEqualValue(start) &
              t.transferDate.isSmallerOrEqualValue(end))
          ..orderBy([(t) => OrderingTerm.desc(t.transferDate)]))
        .watch();
  }

  Stream<List<FamilyTransferRow>> watchByRecipient(String recipientName) =>
      (select(familyTransfersTable)
            ..where((t) => t.recipientName.equals(recipientName))
            ..orderBy([(t) => OrderingTerm.desc(t.transferDate)]))
          .watch();

  Future<List<FamilyTransferRow>> getAll() => (select(familyTransfersTable)
        ..orderBy([(t) => OrderingTerm.desc(t.transferDate)]))
      .get();

  Future<List<FamilyTransferRow>> getByYear(int year) {
    final start = DateTime(year, 1, 1);
    final end = DateTime(year, 12, 31, 23, 59, 59);
    return (select(familyTransfersTable)
          ..where((t) =>
              t.transferDate.isBiggerOrEqualValue(start) &
              t.transferDate.isSmallerOrEqualValue(end)))
        .get();
  }

  Future<FamilyTransferRow?> getById(int id) =>
      (select(familyTransfersTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insert(FamilyTransfersTableCompanion entry) =>
      into(familyTransfersTable).insert(entry);

  Future<void> updateEntry(int id, FamilyTransfersTableCompanion entry) =>
      (update(familyTransfersTable)..where((t) => t.id.equals(id)))
          .write(entry);

  Future<void> updateStatus(int id, String status) =>
      (update(familyTransfersTable)..where((t) => t.id.equals(id))).write(
        FamilyTransfersTableCompanion(
          status: Value(status),
          updatedAt: Value(DateTime.now()),
        ),
      );

  Future<void> deleteEntry(int id) =>
      (delete(familyTransfersTable)..where((t) => t.id.equals(id))).go();

  Future<double> getTotalByYear(int year, {String currency = 'SAR'}) async {
    final transfers = await getByYear(year);
    double total = 0;
    for (final t in transfers) {
      if (t.currency == currency) {
        total += t.amount;
      }
    }
    return total;
  }

  Future<double> getTotalAllTime({String currency = 'SAR'}) async {
    final transfers = await getAll();
    double total = 0;
    for (final t in transfers) {
      if (t.currency == currency) {
        total += t.amount;
      }
    }
    return total;
  }

  Future<Map<String, double>> getTotalByRecipient(
      {String currency = 'SAR'}) async {
    final transfers = await getAll();
    final totals = <String, double>{};
    for (final t in transfers) {
      if (t.currency == currency) {
        totals[t.recipientName] = (totals[t.recipientName] ?? 0) + t.amount;
      }
    }
    return totals;
  }

  Future<int> getCountByYear(int year) async {
    final transfers = await getByYear(year);
    return transfers.length;
  }
}
