import 'package:helper_today/features/categories/domain/entities/category_entity.dart';

abstract class CategoryRepository {
  Stream<List<CategoryEntity>> watchAll();
  Future<List<CategoryEntity>> getAll();
  Future<CategoryEntity?> getById(int id);
  Future<int> create(CategoryEntity category);
  Future<void> update(CategoryEntity category);
  Future<void> delete(int id);
}
