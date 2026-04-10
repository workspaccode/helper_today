import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_event.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_state.dart';
import 'package:intl/intl.dart';

class WeeklyPlanPage extends StatefulWidget {
  const WeeklyPlanPage({super.key});

  @override
  State<WeeklyPlanPage> createState() => _WeeklyPlanPageState();
}

class _WeeklyPlanPageState extends State<WeeklyPlanPage> {
  @override
  void initState() {
    super.initState();
    context.read<OrdersBloc>().add(const OrdersLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          'المخطط الأسبوعي',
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
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/orders/new'),
          ),
        ],
      ),
      body: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) {
          if (state is OrdersLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is OrdersLoaded) {
            final weeklyOrders = state.orders
                .where((o) =>
                    o.dueDate.isAfter(DateTime.now()) &&
                    o.dueDate.difference(DateTime.now()).inDays <= 7)
                .toList();

            final groupedOrders = _groupByDay(weeklyOrders);

            return ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.base),
              itemCount: 7,
              itemBuilder: (context, index) {
                final date = DateTime.now().add(Duration(days: index));
                final dayName = _getDayName(date.weekday);
                final dayOrders = groupedOrders[date.weekday] ?? [];
                final dayTotal = dayOrders.fold<double>(
                  0,
                  (sum, o) => sum + o.amount,
                );

                return _DaySection(
                  dayName: dayName,
                  date: date,
                  orders: dayOrders,
                  total: dayTotal,
                );
              },
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Map<int, List<OrderEntity>> _groupByDay(List<OrderEntity> orders) {
    final grouped = <int, List<OrderEntity>>{};
    for (final order in orders) {
      final weekday = order.dueDate.weekday;
      grouped.putIfAbsent(weekday, () => []);
      grouped[weekday]!.add(order);
    }
    return grouped;
  }

  String _getDayName(int weekday) {
    const days = [
      '',
      'الاثنين',
      'الثلاثاء',
      'الأربعاء',
      'الخميس',
      'الجمعة',
      'السبت',
      'الأحد'
    ];
    return days[weekday];
  }
}

class _DaySection extends StatelessWidget {
  final String dayName;
  final DateTime date;
  final List<OrderEntity> orders;
  final double total;

  const _DaySection({
    required this.dayName,
    required this.date,
    required this.orders,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currency = NumberFormat.currency(symbol: 'ر.س ', decimalDigits: 2);
    final isToday = DateUtils.isSameDay(date, DateTime.now());

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: isToday ? AppColors.primary : AppColors.cardSurface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: isToday ? null : Border.all(color: AppColors.divider),
                ),
                child: Text(
                  dayName,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isToday ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.base),
              Text(
                DateFormat('d MMMM').format(date),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              if (orders.isNotEmpty)
                Text(
                  currency.format(total),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.base),
          if (orders.isEmpty)
            Container(
              padding: const EdgeInsets.all(AppSpacing.base),
              decoration: BoxDecoration(
                color: AppColors.cardSurface.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                border:
                    Border.all(color: AppColors.divider.withValues(alpha: 0.5)),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    color: AppColors.textDisabled,
                    size: 20,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    'لا توجد مشتريات',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            )
          else
            ...orders.map((order) => _PlanItem(order: order)),
        ],
      ),
    );
  }
}

class _PlanItem extends StatelessWidget {
  final OrderEntity order;

  const _PlanItem({required this.order});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currency = NumberFormat.currency(symbol: 'ر.س ', decimalDigits: 2);

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.divider),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: () => context.push('/orders/${order.id}'),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.base),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: _getCategoryColor(order.category?.name ?? '')
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Icon(
                  _getCategoryIcon(order.category?.name ?? ''),
                  color: _getCategoryColor(order.category?.name ?? ''),
                  size: 20,
                ),
              ),
              const SizedBox(width: AppSpacing.base),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (order.notes != null) ...[
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        order.notes!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              Text(
                currency.format(order.amount),
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(dynamic category) {
    final cat = category?.toString().toLowerCase() ?? '';
    if (cat.contains('food') || cat.contains('طعام')) return Icons.restaurant;
    if (cat.contains('clothes') || cat.contains('ملابس')) {
      return Icons.checkroom;
    }
    if (cat.contains('grocery') || cat.contains('بقالة')) {
      return Icons.shopping_basket;
    }
    if (cat.contains('electronics') || cat.contains('إلكترونيات')) {
      return Icons.devices;
    }
    if (cat.contains('health') || cat.contains('صحة')) {
      return Icons.local_hospital;
    }
    if (cat.contains('transport') || cat.contains('مواصلات')) {
      return Icons.directions_car;
    }
    return Icons.shopping_bag;
  }

  Color _getCategoryColor(dynamic category) {
    final cat = category?.toString().toLowerCase() ?? '';
    if (cat.contains('food') || cat.contains('طعام')) {
      return AppColors.secondary;
    }
    if (cat.contains('clothes') || cat.contains('ملابس')) return AppColors.info;
    if (cat.contains('grocery') || cat.contains('بقالة')) {
      return AppColors.success;
    }
    if (cat.contains('electronics') || cat.contains('إلكترونيات')) {
      return AppColors.primary;
    }
    if (cat.contains('health') || cat.contains('صحة')) return Colors.purple;
    if (cat.contains('transport') || cat.contains('مواصلات')) {
      return Colors.blueGrey;
    }
    return AppColors.primary;
  }
}
