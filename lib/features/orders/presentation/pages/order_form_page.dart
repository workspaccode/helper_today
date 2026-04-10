import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/usecases/create_order.dart';
import 'package:helper_today/features/orders/domain/usecases/update_order.dart';
import 'package:helper_today/features/orders/presentation/cubit/order_form_cubit.dart';
import 'package:intl/intl.dart';

class OrderFormPage extends StatefulWidget {
  const OrderFormPage({super.key, this.existingOrder});
  final OrderEntity? existingOrder;

  @override
  State<OrderFormPage> createState() => _OrderFormPageState();
}

class _OrderFormPageState extends State<OrderFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _amountCtrl;
  late final TextEditingController _notesCtrl;

  @override
  void initState() {
    super.initState();
    final order = widget.existingOrder;
    _titleCtrl = TextEditingController(text: order?.title ?? '');
    _amountCtrl = TextEditingController(
      text: order?.amount.toStringAsFixed(2) ?? '',
    );
    _notesCtrl = TextEditingController(text: order?.notes ?? '');

    if (order != null) {
      context.read<OrderFormCubit>().initFromEntity(order);
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _amountCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingOrder != null;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          isEditing ? 'تعديل الطلب' : 'طلب جديد',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<OrderFormCubit, OrderFormState>(
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                _buildSectionTitle('معلومات الطلب', Icons.receipt_long),
                const SizedBox(height: AppSpacing.base),
                _buildTextField(
                  controller: _titleCtrl,
                  label: 'اسم الطلب *',
                  hint: 'مثال: إيجار شهر يونيو',
                  icon: Icons.title,
                  onChanged: context.read<OrderFormCubit>().setTitle,
                  validator: (v) =>
                      v == null || v.isEmpty ? 'الرجاء إدخال اسم الطلب' : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                _buildSectionTitle('التصنيف', Icons.folder_outlined),
                const SizedBox(height: AppSpacing.base),
                _buildCategorySelector(context, state),
                const SizedBox(height: AppSpacing.lg),
                _buildSectionTitle('المبلغ والتاريخ', Icons.calendar_today),
                const SizedBox(height: AppSpacing.base),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: _buildTextField(
                        controller: _amountCtrl,
                        label: 'المبلغ *',
                        hint: '0.00',
                        icon: Icons.attach_money,
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        onChanged: (v) {
                          final amount = double.tryParse(v) ?? 0.0;
                          context.read<OrderFormCubit>().setAmount(amount);
                        },
                        validator: (v) {
                          final amount = double.tryParse(v ?? '');
                          if (amount == null || amount <= 0) {
                            return 'مطلوب';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: AppSpacing.base),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.base,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cardSurface,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Text(
                        'ر.س',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.base),
                _buildDatePicker(context, state),
                const SizedBox(height: AppSpacing.lg),
                _buildSectionTitle('ملاحظات إضافية', Icons.notes),
                const SizedBox(height: AppSpacing.base),
                _buildTextField(
                  controller: _notesCtrl,
                  label: 'ملاحظات',
                  hint: 'أضف أي ملاحظات هنا...',
                  icon: Icons.notes,
                  maxLines: 3,
                  onChanged: context.read<OrderFormCubit>().setNotes,
                ),
                const SizedBox(height: AppSpacing.xxl),
                if (state.errorMessage != null)
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.base),
                    margin: const EdgeInsets.only(bottom: AppSpacing.base),
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline,
                            color: AppColors.error, size: 20),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            state.errorMessage!,
                            style: const TextStyle(
                              color: AppColors.error,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                SizedBox(
                  height: 56,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg),
                      ),
                    ),
                    onPressed:
                        state.isSubmitting ? null : () => _submit(context),
                    child: state.isSubmitting
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            isEditing ? 'حفظ التغييرات' : 'إضافة الطلب',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: AppSpacing.base),
                if (isEditing)
                  SizedBox(
                    height: 56,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.error),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusLg),
                        ),
                      ),
                      onPressed: () => _showDeleteConfirmation(context),
                      child: const Text(
                        'حذف الطلب',
                        style: TextStyle(
                          color: AppColors.error,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: AppSpacing.sm),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
    required ValueChanged<String> onChanged,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: AppColors.primary),
        filled: true,
        fillColor: AppColors.cardSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.base,
          vertical: AppSpacing.base,
        ),
      ),
      onChanged: onChanged,
      validator: validator,
    );
  }

  Widget _buildCategorySelector(BuildContext context, OrderFormState state) {
    final categories = [
      ('سكن', Icons.home, Colors.blue),
      ('مواصلات', Icons.directions_car, Colors.orange),
      ('مستلزمات', Icons.shopping_cart, Colors.green),
      ('فواتير', Icons.receipt, Colors.purple),
      ('أخرى', Icons.more_horiz, Colors.grey),
    ];

    return Wrap(
      spacing: AppSpacing.base,
      runSpacing: AppSpacing.base,
      children: categories.map((cat) {
        final isSelected = state.categoryId == cat.$1;
        return ChoiceChip(
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                cat.$2,
                size: 18,
                color: isSelected ? Colors.white : cat.$3,
              ),
              const SizedBox(width: 4),
              Text(cat.$1),
            ],
          ),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              // Convert category name to a numeric ID (using hashCode as simple mapping)
              context.read<OrderFormCubit>().setCategory(cat.$1.hashCode);
            }
          },
          selectedColor: AppColors.primary,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
          backgroundColor: AppColors.cardSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            side: BorderSide(
              color: isSelected ? AppColors.primary : AppColors.divider,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDatePicker(BuildContext context, OrderFormState state) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: () => _pickDate(context),
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.base,
          vertical: AppSpacing.lg,
        ),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(
            color: state.dueDate == null
                ? AppColors.error.withValues(alpha: 0.5)
                : AppColors.divider,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today,
              color:
                  state.dueDate == null ? AppColors.error : AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.base),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'تاريخ الاستحقاق *',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    state.dueDate != null
                        ? DateFormat('EEEE، d MMMM yyyy', 'ar')
                            .format(state.dueDate!)
                        : 'اختر التاريخ',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: state.dueDate == null
                          ? AppColors.error
                          : AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف الطلب'),
        content: const Text('هل أنت متأكد من حذف هذا الطلب؟'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () {
              // TODO: Implement delete
              context.pop();
              context.pop();
            },
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: context.read<OrderFormCubit>().state.dueDate ??
          DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (date != null && mounted) {
      context.read<OrderFormCubit>().setDueDate(date);
    }
  }

  Future<void> _submit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;
    final state = context.read<OrderFormCubit>().state;
    if (state.dueDate == null) {
      context.read<OrderFormCubit>().setError('الرجاء اختيار تاريخ الاستحقاق');
      return;
    }

    context.read<OrderFormCubit>().setSubmitting(true);
    try {
      final isEditing = widget.existingOrder != null;
      if (isEditing) {
        final updated = widget.existingOrder!.copyWith(
          title: state.title,
          amount: state.amount,
          currency: state.currency,
          dueDate: state.dueDate,
          categoryId: state.categoryId,
          notes: state.notes,
        );
        await context.read<UpdateOrder>().call(updated);
      } else {
        await context.read<CreateOrder>().call(
              CreateOrderParams(
                title: state.title,
                amount: state.amount,
                currency: state.currency,
                dueDate: state.dueDate!,
                planType: state.planType,
                categoryId: state.categoryId,
                notes: state.notes,
              ),
            );
      }
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      context.read<OrderFormCubit>().setError(e.toString());
    } finally {
      if (mounted) context.read<OrderFormCubit>().setSubmitting(false);
    }
  }
}
