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

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<OrdersBloc>().add(const OrdersLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الرئيسية'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'إضافة مصروف',
            onPressed: () => context.push('/expenses/new'),
          ),
        ],
      ),
      body: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) {
          if (state is OrdersLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is OrdersLoaded) {
            return _buildContent(context, state);
          }
          if (state is OrdersError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, OrdersLoaded state) {
    final now = DateTime.now();
    final todayOrders = state.orders
        .where((o) =>
            o.dueDate.year == now.year &&
            o.dueDate.month == now.month &&
            o.dueDate.day == now.day)
        .toList();
    final upcomingOrders = state.orders
        .where((o) =>
            o.isPending &&
            o.dueDate.isAfter(now) &&
            o.dueDate.isBefore(now.add(const Duration(days: 7))))
        .toList();
    final overdueOrders = state.orders.where((o) => o.isOverdue).toList();

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.base),
      children: [
        _SummaryCard(stats: state.stats),
        const SizedBox(height: AppSpacing.base),
        if (overdueOrders.isNotEmpty) ...[
          _SectionHeader(
            title: 'متأخرة',
            count: overdueOrders.length,
            color: AppColors.statusOverdue,
          ),
          ...overdueOrders.map((o) => _OrderTile(order: o)),
          const SizedBox(height: AppSpacing.base),
        ],
        if (todayOrders.isNotEmpty) ...[
          _SectionHeader(
            title: 'اليوم',
            count: todayOrders.length,
            color: AppColors.primary,
          ),
          ...todayOrders.map((o) => _OrderTile(order: o)),
          const SizedBox(height: AppSpacing.base),
        ],
        if (upcomingOrders.isNotEmpty) ...[
          _SectionHeader(
            title: 'الأسبوع القادم',
            count: upcomingOrders.length,
            color: AppColors.statusPending,
          ),
          ...upcomingOrders.map((o) => _OrderTile(order: o)),
        ],
        if (overdueOrders.isEmpty && todayOrders.isEmpty && upcomingOrders.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxxl),
              child: Column(
                children: [
                  const Icon(Icons.check_circle_outline,
                      size: 64, color: AppColors.statusPaid),
                  const SizedBox(height: AppSpacing.base),
                  Text(
                    'لا يوجد مصاريف قادمة',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.stats});
  final OrderStats stats;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.base),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DateFormat('MMMM yyyy', 'ar').format(DateTime.now()),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'ر.س ${stats.totalAmount.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppSpacing.base),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatChip(
                    label: 'إجمالي', value: stats.total, color: AppColors.primary),
                _StatChip(
                    label: 'مدفوع',
                    value: stats.paid,
                    color: AppColors.statusPaid),
                _StatChip(
                    label: 'معلق',
                    value: stats.pending,
                    color: AppColors.statusPending),
                _StatChip(
                    label: 'متأخر',
                    value: stats.overdue,
                    color: AppColors.statusOverdue),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip(
      {required this.label, required this.value, required this.color});
  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Text('$value',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(color: color, fontWeight: FontWeight.bold)),
          Text(label,
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(color: AppColors.textSecondary)),
        ],
      );
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(
      {required this.title, required this.count, required this.color});
  final String title;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.xs),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 18,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              '$title ($count)',
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      );
}

class _OrderTile extends StatelessWidget {
  const _OrderTile({required this.order});
  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        onTap: () => context.push('/expenses/${order.id}', extra: order),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.base,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(order.title,
                        style: Theme.of(context).textTheme.bodyLarge),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today,
                            size: 12, color: AppColors.textSecondary),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('yyyy/MM/dd').format(order.dueDate),
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.textSecondary),
                        ),
                        if (order.isRecurring) ...[
                          const SizedBox(width: AppSpacing.sm),
                          const Icon(Icons.repeat,
                              size: 12, color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(
                            order.frequency.label,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              Text(
                'ر.س ${order.amount.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
