import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/tables/recurring_commitments_table.dart';

part 'recurring_commitments_dao.g.dart';

@DriftAccessor(tables: [RecurringCommitmentsTable])
class RecurringCommitmentsDao extends DatabaseAccessor<AppDatabase>
    with _$RecurringCommitmentsDaoMixin {
  RecurringCommitmentsDao(super.db);

  Stream<List<RecurringCommitmentRow>> watchAll() =>
      (select(recurringCommitmentsTable)
            ..orderBy([(t) => OrderingTerm.asc(t.nextDueDate)]))
          .watch();

  Stream<List<RecurringCommitmentRow>> watchActive() =>
      (select(recurringCommitmentsTable)
            ..where((t) => t.status.equals('active'))
            ..orderBy([(t) => OrderingTerm.asc(t.nextDueDate)]))
          .watch();

  Stream<List<RecurringCommitmentRow>> watchUpcoming({int days = 7}) {
    final now = DateTime.now();
    final end = now.add(Duration(days: days));
    return (select(recurringCommitmentsTable)
          ..where((t) =>
              t.status.equals('active') &
              t.nextDueDate.isBiggerOrEqualValue(now) &
              t.nextDueDate.isSmallerOrEqualValue(end))
          ..orderBy([(t) => OrderingTerm.asc(t.nextDueDate)]))
        .watch();
  }

  Future<List<RecurringCommitmentRow>> getAll() =>
      (select(recurringCommitmentsTable)
            ..orderBy([(t) => OrderingTerm.asc(t.nextDueDate)]))
          .get();

  Future<List<RecurringCommitmentRow>> getActive() =>
      (select(recurringCommitmentsTable)
            ..where((t) => t.status.equals('active'))
            ..orderBy([(t) => OrderingTerm.asc(t.nextDueDate)]))
          .get();

  Future<List<RecurringCommitmentRow>> getUpcoming({int days = 7}) {
    final now = DateTime.now();
    final end = now.add(Duration(days: days));
    return (select(recurringCommitmentsTable)
          ..where((t) =>
              t.status.equals('active') &
              t.nextDueDate.isBiggerOrEqualValue(now) &
              t.nextDueDate.isSmallerOrEqualValue(end)))
        .get();
  }

  Future<RecurringCommitmentRow?> getById(int id) =>
      (select(recurringCommitmentsTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insert(RecurringCommitmentsTableCompanion entry) =>
      into(recurringCommitmentsTable).insert(entry);

  Future<void> updateEntry(int id, RecurringCommitmentsTableCompanion entry) =>
      (update(recurringCommitmentsTable)..where((t) => t.id.equals(id)))
          .write(entry);

  Future<void> updateNextDueDate(int id, DateTime nextDueDate) =>
      (update(recurringCommitmentsTable)..where((t) => t.id.equals(id))).write(
        RecurringCommitmentsTableCompanion(
          nextDueDate: Value(nextDueDate),
          updatedAt: Value(DateTime.now()),
        ),
      );

  Future<void> updateStatus(int id, String status) =>
      (update(recurringCommitmentsTable)..where((t) => t.id.equals(id))).write(
        RecurringCommitmentsTableCompanion(
          status: Value(status),
          updatedAt: Value(DateTime.now()),
        ),
      );

  Future<void> deleteEntry(int id) =>
      (delete(recurringCommitmentsTable)..where((t) => t.id.equals(id))).go();

  Future<double> getTotalMonthlyAmount() async {
    final all = await getActive();
    double total = 0;
    for (final item in all) {
      switch (item.recurrenceType) {
        case RecurrenceType.weekly:
          total += item.amount * 4.33;
          break;
        case RecurrenceType.monthly:
          total += item.amount;
          break;
        case RecurrenceType.quarterly:
          total += item.amount / 3;
          break;
        case RecurrenceType.semiAnnual:
          total += item.amount / 6;
          break;
        case RecurrenceType.annual:
          total += item.amount / 12;
          break;
      }
    }
    return total;
  }

  DateTime calculateNextDueDate(DateTime current, RecurrenceType type) {
    switch (type) {
      case RecurrenceType.weekly:
        return current.add(const Duration(days: 7));
      case RecurrenceType.monthly:
        return DateTime(current.year, current.month + 1, current.day);
      case RecurrenceType.quarterly:
        return DateTime(current.year, current.month + 3, current.day);
      case RecurrenceType.semiAnnual:
        return DateTime(current.year, current.month + 6, current.day);
      case RecurrenceType.annual:
        return DateTime(current.year + 1, current.month, current.day);
    }
  }
}
