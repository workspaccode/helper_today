import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:injectable/injectable.dart';

class OrderFormState extends Equatable {
  const OrderFormState({
    this.title = '',
    this.amount = 0.0,
    this.currency = 'SAR',
    this.dueDate,
    this.categoryId,
    this.notes,
    this.frequency = Frequency.oneTime,
    this.isSubmitting = false,
    this.errorMessage,
  });

  final String title;
  final double amount;
  final String currency;
  final DateTime? dueDate;
  final int? categoryId;
  final String? notes;
  final Frequency frequency;
  final bool isSubmitting;
  final String? errorMessage;

  bool get isValid =>
      title.isNotEmpty && amount > 0 && dueDate != null;

  OrderFormState copyWith({
    String? title,
    double? amount,
    String? currency,
    DateTime? dueDate,
    int? categoryId,
    String? notes,
    Frequency? frequency,
    bool? isSubmitting,
    String? errorMessage,
  }) =>
      OrderFormState(
        title: title ?? this.title,
        amount: amount ?? this.amount,
        currency: currency ?? this.currency,
        dueDate: dueDate ?? this.dueDate,
        categoryId: categoryId ?? this.categoryId,
        notes: notes ?? this.notes,
        frequency: frequency ?? this.frequency,
        isSubmitting: isSubmitting ?? this.isSubmitting,
        errorMessage: errorMessage,
      );

  @override
  List<Object?> get props => [
        title, amount, currency, dueDate,
        categoryId, notes, frequency, isSubmitting, errorMessage,
      ];
}

@injectable
class OrderFormCubit extends Cubit<OrderFormState> {
  OrderFormCubit() : super(const OrderFormState());

  void setTitle(String v) => emit(state.copyWith(title: v));
  void setAmount(double v) => emit(state.copyWith(amount: v));
  void setCurrency(String v) => emit(state.copyWith(currency: v));
  void setDueDate(DateTime v) => emit(state.copyWith(dueDate: v));
  void setCategory(int? v) => emit(state.copyWith(categoryId: v));
  void setNotes(String? v) => emit(state.copyWith(notes: v));
  void setFrequency(Frequency v) => emit(state.copyWith(frequency: v));

  void initFromEntity(OrderEntity order) => emit(
        OrderFormState(
          title: order.title,
          amount: order.amount,
          currency: order.currency,
          dueDate: order.dueDate,
          categoryId: order.categoryId,
          notes: order.notes,
          frequency: order.frequency,
        ),
      );

  void setSubmitting(bool v) => emit(state.copyWith(isSubmitting: v));
  void setError(String? msg) => emit(state.copyWith(errorMessage: msg));
  void reset() => emit(const OrderFormState());
}
