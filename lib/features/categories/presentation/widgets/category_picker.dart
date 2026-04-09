import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/core/design_system/widgets/bottom_sheet_handle.dart';
import 'package:helper_today/features/categories/domain/entities/category_entity.dart';
import 'package:helper_today/features/categories/presentation/cubit/category_cubit.dart';

class CategoryPicker extends StatelessWidget {
  const CategoryPicker({
    super.key,
    required this.selectedId,
    required this.onSelected,
  });

  final int? selectedId;
  final ValueChanged<CategoryEntity?> onSelected;

  static Future<CategoryEntity?> show(
    BuildContext context, {
    int? selectedId,
  }) {
    return showModalBottomSheet<CategoryEntity>(
      context: context,
      isScrollControlled: true,
      builder: (_) => BlocProvider.value(
        value: context.read<CategoryCubit>()..watchAll(),
        child: CategoryPicker(
          selectedId: selectedId,
          onSelected: (cat) => Navigator.of(context).pop(cat),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      minChildSize: 0.4,
      expand: false,
      builder: (_, scrollController) => Column(
        children: [
          const BottomSheetHandle(),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.base),
            child: Text(
              'اختر التصنيف',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: BlocBuilder<CategoryCubit, CategoryState>(
              builder: (context, state) {
                if (state is CategoryLoaded) {
                  return GridView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.all(AppSpacing.base),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 1.0,
                      crossAxisSpacing: AppSpacing.sm,
                      mainAxisSpacing: AppSpacing.sm,
                    ),
                    itemCount: state.categories.length,
                    itemBuilder: (context, i) {
                      final cat = state.categories[i];
                      final isSelected = cat.id == selectedId;
                      return _CategoryItem(
                        category: cat,
                        isSelected: isSelected,
                        onTap: () => onSelected(cat),
                      );
                    },
                  );
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  const _CategoryItem({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });
  final CategoryEntity category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = Color(category.color);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.15)
              : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.category, color: color, size: 28),
            const SizedBox(height: AppSpacing.xs),
            Text(
              category.name,
              style: Theme.of(context).textTheme.labelSmall,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
