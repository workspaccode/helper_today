import 'package:equatable/equatable.dart';
import 'package:helper_today/features/categories/domain/entities/category_entity.dart';

enum OrderStatus { pending, paid, overdue, cancelled }
enum PlanType { normal, expat }

extension OrderStatusExt on OrderStatus {
  String get value => name;
  static OrderStatus fromString(String s) =>
      OrderStatus.values.firstWhere((e) => e.name == s,
          orElse: () => OrderStatus.pending);
}

class OrderEntity extends Equatable {
  const OrderEntity({
    required this.id,
    required this.title,
    required this.amount,
    required this.currency,
    required this.dueDate,
    required this.status,
    required this.planType,
    required this.createdAt,
    required this.updatedAt,
    this.categoryId,
    this.smsId,
    this.notes,
    this.category,
  });

  final int id;
  final String title;
  final double amount;
  final String currency;
  final DateTime dueDate;
  final OrderStatus status;
  final PlanType planType;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int? categoryId;
  final int? smsId;
  final String? notes;
  final CategoryEntity? category;

  bool get isPaid => status == OrderStatus.paid;
  bool get isPending => status == OrderStatus.pending;
  bool get isOverdue => status == OrderStatus.overdue;
  bool get isCancelled => status == OrderStatus.cancelled;
  bool get hasLinkedSms => smsId != null;

  OrderEntity copyWith({
    int? id,
    String? title,
    double? amount,
    String? currency,
    DateTime? dueDate,
    OrderStatus? status,
    PlanType? planType,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? categoryId,
    int? smsId,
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
        planType: planType ?? this.planType,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        categoryId: categoryId ?? this.categoryId,
        smsId: smsId ?? this.smsId,
        notes: notes ?? this.notes,
        category: category ?? this.category,
      );

  @override
  List<Object?> get props => [
        id, title, amount, currency, dueDate, status,
        planType, createdAt, updatedAt, categoryId, smsId,
      ];
}
