import 'package:equatable/equatable.dart';

enum PlanType { normal, expat }

class UserPlanEntity extends Equatable {
  const UserPlanEntity({
    required this.id,
    required this.planType,
    required this.monthlyBudget,
    required this.currency,
    required this.startDate,
    required this.isActive,
  });

  final int id;
  final PlanType planType;
  final double monthlyBudget;
  final String currency;
  final DateTime startDate;
  final bool isActive;

  bool get isExpat => planType == PlanType.expat;
  bool get isNormal => planType == PlanType.normal;

  UserPlanEntity copyWith({
    int? id,
    PlanType? planType,
    double? monthlyBudget,
    String? currency,
    DateTime? startDate,
    bool? isActive,
  }) =>
      UserPlanEntity(
        id: id ?? this.id,
        planType: planType ?? this.planType,
        monthlyBudget: monthlyBudget ?? this.monthlyBudget,
        currency: currency ?? this.currency,
        startDate: startDate ?? this.startDate,
        isActive: isActive ?? this.isActive,
      );

  @override
  List<Object?> get props =>
      [id, planType, monthlyBudget, currency, startDate, isActive];
}
