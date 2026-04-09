import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/tables/categories_table.dart';

part 'categories_dao.g.dart';

@DriftAccessor(tables: [CategoriesTable])
class CategoriesDao extends DatabaseAccessor<AppDatabase>
    with _$CategoriesDaoMixin {
  CategoriesDao(super.db);

  Stream<List<CategoryRow>> watchAll() => select(categoriesTable).watch();

  Future<List<CategoryRow>> getAll() => select(categoriesTable).get();

  Future<CategoryRow?> getById(int id) =>
      (select(categoriesTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insert(CategoriesTableCompanion entry) =>
      into(categoriesTable).insert(entry);

  Future<bool> updateCategory(CategoriesTableCompanion entry) =>
      (update(categoriesTable)).replace(entry);

  Future<int> deleteById(int id) =>
      (delete(categoriesTable)..where((t) => t.id.equals(id))).go();

  Future<void> seedDefaults() async {
    final existing = await getAll();
    if (existing.isNotEmpty) return;

    final defaults = [
      CategoriesTableCompanion.insert(
        name: 'طعام ومطاعم',
        icon: const Value('restaurant'),
        color: const Value(0xFFE53935),
        isDefault: const Value(true),
      ),
      CategoriesTableCompanion.insert(
        name: 'مواصلات',
        icon: const Value('directions_car'),
        color: const Value(0xFF1E88E5),
        isDefault: const Value(true),
      ),
      CategoriesTableCompanion.insert(
        name: 'تسوق',
        icon: const Value('shopping_bag'),
        color: const Value(0xFF8E24AA),
        isDefault: const Value(true),
      ),
      CategoriesTableCompanion.insert(
        name: 'فواتير ومرافق',
        icon: const Value('receipt_long'),
        color: const Value(0xFFFF8F00),
        isDefault: const Value(true),
      ),
      CategoriesTableCompanion.insert(
        name: 'صحة',
        icon: const Value('local_hospital'),
        color: const Value(0xFF00897B),
        isDefault: const Value(true),
      ),
      CategoriesTableCompanion.insert(
        name: 'أخرى',
        icon: const Value('more_horiz'),
        color: const Value(0xFF546E7A),
        isDefault: const Value(true),
      ),
    ];

    for (final cat in defaults) {
      await into(categoriesTable).insert(cat);
    }
  }
}
