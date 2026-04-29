import 'package:equatable/equatable.dart';
import 'package:helper_today/features/categories/domain/entities/category_entity.dart';

enum OrderStatus { pending, paid, overdue, cancelled }
enum Frequency { oneTime, daily, weekly, monthly }

extension OrderStatusExt on OrderStatus {
  String get value => name;
  static OrderStatus fromString(String s) =>
      OrderStatus.values.firstWhere((e) => e.name == s,
          orElse: () => OrderStatus.pending);
}

extension FrequencyExt on Frequency {
  String get label {
    switch (this) {
      case Frequency.oneTime:
        return 'مرة واحدة';
      case Frequency.daily:
        return 'يومي';
      case Frequency.weekly:
        return 'أسبوعي';
      case Frequency.monthly:
        return 'شهري';
    }
  }

  bool get isRecurring => this != Frequency.oneTime;

  /// Returns the next due date based on frequency
  DateTime nextDueDate(DateTime from) {
    switch (this) {
      case Frequency.oneTime:
        return from;
      case Frequency.daily:
        return from.add(const Duration(days: 1));
      case Frequency.weekly:
        return from.add(const Duration(days: 7));
      case Frequency.monthly:
        return DateTime(from.year, from.month + 1, from.day);
    }
  }

  static Frequency fromString(String s) =>
      Frequency.values.firstWhere((e) => e.name == s,
          orElse: () => Frequency.oneTime);
}

class OrderEntity extends Equatable {
  const OrderEntity({
    required this.id,
    required this.title,
    required this.amount,
    required this.currency,
    required this.dueDate,
    required this.status,
    required this.frequency,
    required this.createdAt,
    required this.updatedAt,
    this.categoryId,
    this.notes,
    this.category,
  });

  final int id;
  final String title;
  final double amount;
  final String currency;
  final DateTime dueDate;
  final OrderStatus status;
  final Frequency frequency;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int? categoryId;
  final String? notes;
  final CategoryEntity? category;

  bool get isPaid => status == OrderStatus.paid;
  bool get isPending => status == OrderStatus.pending;
  bool get isOverdue => status == OrderStatus.overdue;
  bool get isCancelled => status == OrderStatus.cancelled;
  bool get isRecurring => frequency.isRecurring;

  OrderEntity copyWith({
    int? id,
    String? title,
    double? amount,
    String? currency,
    DateTime? dueDate,
    OrderStatus? status,
    Frequency? frequency,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? categoryId,
    String? notes,
    CategoryEntity? category,
  }) =>
      OrderEntity(
        id: id ?? this.id,
        title: title ?? this.title,
        amount: amount ?? this.amount,
        currency: currency ?? this.currency,
        dueDate: dueDate ?? this.dueDate,
        status: status ?? this.status,
        frequency: frequency ?? this.frequency,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        categoryId: categoryId ?? this.categoryId,
        notes: notes ?? this.notes,
        category: category ?? this.category,
      );

  @override
  List<Object?> get props => [
        id, title, amount, currency, dueDate, status,
        frequency, createdAt, updatedAt, categoryId,
      ];
}
