import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'تعديل الطلب' : 'طلب جديد'),
      ),
      body: BlocBuilder<OrderFormCubit, OrderFormState>(
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.base),
              children: [
                TextFormField(
                  controller: _titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'اسم الطلب *',
                    hintText: 'مثال: إيجار شهر يونيو',
                    prefixIcon: Icon(Icons.title),
                  ),
                  onChanged: context.read<OrderFormCubit>().setTitle,
                  validator: (v) =>
                      v == null || v.isEmpty ? 'الرجاء إدخال اسم الطلب' : null,
                ),
                const SizedBox(height: AppSpacing.base),
                TextFormField(
                  controller: _amountCtrl,
                  decoration: const InputDecoration(
                    labelText: 'المبلغ *',
                    hintText: '0.00',
                    prefixIcon: Icon(Icons.attach_money),
                    suffixText: 'ر.س',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  onChanged: (v) {
                    final amount = double.tryParse(v) ?? 0.0;
                    context.read<OrderFormCubit>().setAmount(amount);
                  },
                  validator: (v) {
                    final amount = double.tryParse(v ?? '');
                    if (amount == null || amount <= 0) {
                      return 'الرجاء إدخال مبلغ صحيح';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.base),
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: Text(
                    state.dueDate != null
                        ? DateFormat('yyyy/MM/dd').format(state.dueDate!)
                        : 'اختر تاريخ الاستحقاق *',
                  ),
                  onTap: () => _pickDate(context),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                const SizedBox(height: AppSpacing.base),
                TextFormField(
                  controller: _notesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'ملاحظات',
                    prefixIcon: Icon(Icons.notes),
                  ),
                  maxLines: 3,
                  onChanged: context.read<OrderFormCubit>().setNotes,
                ),
                const SizedBox(height: AppSpacing.xxl),
                if (state.errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.base),
                    child: Text(
                      state.errorMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                ElevatedButton(
                  onPressed: state.isSubmitting ? null : () => _submit(context),
                  child: state.isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(isEditing ? 'حفظ التغييرات' : 'إضافة الطلب'),
                ),
              ],
            ),
          );
        },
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
