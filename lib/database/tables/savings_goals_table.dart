import 'package:drift/drift.dart';

enum GoalStatus { active, completed, paused }

@DataClassName('SavingsGoalRow')
class SavingsGoalsTable extends Table {
  @override
  String get tableName => 'savings_goals';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 200)();
  TextColumn get description => text().nullable()();
  RealColumn get targetAmount => real()();
  RealColumn get currentAmount => real().withDefault(const Constant(0.0))();
  TextColumn get currency => text().withDefault(const Constant('SAR'))();
  DateTimeColumn get targetDate => dateTime().nullable()();
  IntColumn get categoryId => integer().nullable()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  BoolColumn get notifyOnProgress =>
      boolean().withDefault(const Constant(true))();
  IntColumn get notifyPercentage => integer().withDefault(const Constant(50))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
