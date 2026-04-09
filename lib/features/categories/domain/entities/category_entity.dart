import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  const CategoryEntity({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    this.monthlyLimit,
    this.isDefault = false,
    this.planType = 'normal',
  });

  final int id;
  final String name;
  final String icon;
  final int color;
  final double? monthlyLimit;
  final bool isDefault;
  final String planType;

  CategoryEntity copyWith({
    int? id,
    String? name,
    String? icon,
    int? color,
    double? monthlyLimit,
    bool? isDefault,
    String? planType,
  }) =>
      CategoryEntity(
        id: id ?? this.id,
        name: name ?? this.name,
        icon: icon ?? this.icon,
        color: color ?? this.color,
        monthlyLimit: monthlyLimit ?? this.monthlyLimit,
        isDefault: isDefault ?? this.isDefault,
        planType: planType ?? this.planType,
      );

  @override
  List<Object?> get props =>
      [id, name, icon, color, monthlyLimit, isDefault, planType];
}
