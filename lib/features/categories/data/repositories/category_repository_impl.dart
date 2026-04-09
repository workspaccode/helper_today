import 'package:drift/drift.dart';
import 'package:helper_today/database/daos/categories_dao.dart';
import 'package:helper_today/database/tables/categories_table.dart';
import 'package:helper_today/features/categories/domain/entities/category_entity.dart';
import 'package:helper_today/features/categories/domain/repositories/category_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: CategoryRepository)
class CategoryRepositoryImpl implements CategoryRepository {
  const CategoryRepositoryImpl(this._dao);
  final CategoriesDao _dao;

  @override
  Stream<List<CategoryEntity>> watchAll() =>
      _dao.watchAll().map((rows) => rows.map(_fromRow).toList());

  @override
  Future<List<CategoryEntity>> getAll() async {
    final rows = await _dao.getAll();
    return rows.map(_fromRow).toList();
  }

  @override
  Future<CategoryEntity?> getById(int id) async {
    final row = await _dao.getById(id);
    return row != null ? _fromRow(row) : null;
  }

  @override
  Future<int> create(CategoryEntity category) => _dao.insert(
        CategoriesTableCompanion.insert(
          name: category.name,
          icon: Value(category.icon),
          color: Value(category.color),
          monthlyLimit: Value(category.monthlyLimit),
          isDefault: Value(category.isDefault),
          planType: Value(category.planType),
        ),
      );

  @override
  Future<void> update(CategoryEntity category) => _dao.update(
        CategoriesTableCompanion(
          id: Value(category.id),
          name: Value(category.name),
          icon: Value(category.icon),
          color: Value(category.color),
          monthlyLimit: Value(category.monthlyLimit),
          planType: Value(category.planType),
        ),
      );

  @override
  Future<void> delete(int id) => _dao.deleteById(id);

  static CategoryEntity _fromRow(CategoryRow row) => CategoryEntity(
        id: row.id,
        name: row.name,
        icon: row.icon,
        color: row.color,
        monthlyLimit: row.monthlyLimit,
        isDefault: row.isDefault,
        planType: row.planType,
      );
}
