import 'package:drift/drift.dart';

enum RecurrenceType { weekly, monthly, quarterly, semiAnnual, annual }

@DataClassName('RecurringCommitmentRow')
class RecurringCommitmentsTable extends Table {
  @override
  String get tableName => 'recurring_commitments';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 200)();
  RealColumn get amount => real()();
  TextColumn get currency => text().withDefault(const Constant('SAR'))();
  IntColumn get recurrenceType => intEnum<RecurrenceType>()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get nextDueDate => dateTime()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  IntColumn get categoryId => integer().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get notifyBefore => boolean().withDefault(const Constant(true))();
  IntColumn get notifyDaysBefore => integer().withDefault(const Constant(2))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
