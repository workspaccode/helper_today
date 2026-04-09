import 'package:drift/drift.dart';

@DataClassName('CategoryRow')
class CategoriesTable extends Table {
  @override
  String get tableName => 'categories';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get icon => text().withDefault(const Constant('category'))();
  IntColumn get color => integer().withDefault(const Constant(0xFF00897B))();
  RealColumn get monthlyLimit => real().nullable()();
  BoolColumn get isDefault =>
      boolean().withDefault(const Constant(false))();
  TextColumn get planType =>
      text().withDefault(const Constant('normal'))();
}
