import 'package:drift/drift.dart';

@DataClassName('UserPlanRow')
class UserPlansTable extends Table {
  @override
  String get tableName => 'user_plans';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get planType => text()();
  RealColumn get monthlyBudget =>
      real().withDefault(const Constant(0.0))();
  TextColumn get currency =>
      text().withDefault(const Constant('SAR'))();
  DateTimeColumn get startDate => dateTime()();
  BoolColumn get isActive =>
      boolean().withDefault(const Constant(false))();
}
