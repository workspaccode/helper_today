import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/categories/domain/entities/category_entity.dart';
import 'package:helper_today/features/categories/domain/repositories/category_repository.dart';
import 'package:injectable/injectable.dart';

sealed class CategoryState {}
class CategoryInitial extends CategoryState {}
class CategoryLoading extends CategoryState {}
class CategoryLoaded extends CategoryState {
  CategoryLoaded(this.categories);
  final List<CategoryEntity> categories;
}
class CategoryError extends CategoryState {
  CategoryError(this.message);
  final String message;
}

@injectable
class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit(this._repository) : super(CategoryInitial());
  final CategoryRepository _repository;

  void watchAll() {
    emit(CategoryLoading());
    _repository.watchAll().listen(
      (cats) => emit(CategoryLoaded(cats)),
      onError: (e) => emit(CategoryError(e.toString())),
    );
  }

  Future<void> create(CategoryEntity category) async {
    try {
      await _repository.create(category);
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }

  Future<void> delete(int id) async {
    try {
      await _repository.delete(id);
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }
}
