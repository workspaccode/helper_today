import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/core/design_system/widgets/empty_state.dart';
import 'package:helper_today/core/design_system/widgets/error_banner.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_event.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_state.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  @override
  void initState() {
    super.initState();
    context.read<OrdersBloc>().add(const OrdersLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الطلبات'),
        actions: [
          Semantics(
            label: 'تصفية الطلبات',
            button: true,
            child: IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: _showFilterSheet,
              tooltip: 'تصفية',
            ),
          ),
        ],
      ),
      body: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) {
          if (state is OrdersLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is OrdersError) {
            return ErrorBanner(
              message: state.message,
              onRetry: () => context
                  .read<OrdersBloc>()
                  .add(const OrdersLoadRequested()),
            );
          }
          if (state is OrdersLoaded) {
            if (state.orders.isEmpty) {
              return _buildEmpty();
            }
            return _buildList(state);
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: 'مسح إيصال بالكاميرا',
            button: true,
            child: FloatingActionButton.small(
              heroTag: 'scan',
              onPressed: () => context.push('/orders/scan'),
              tooltip: 'مسح إيصال',
              child: const Icon(Icons.document_scanner_outlined),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Semantics(
            label: 'إضافة طلب جديد',
            button: true,
            child: FloatingActionButton(
              heroTag: 'add',
              onPressed: () => context.push('/orders/new'),
              tooltip: 'إضافة طلب',
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() => const EmptyState(
        icon: Icons.receipt_long_outlined,
        title: 'لا توجد طلبات بعد',
        subtitle: 'اضغط + لإضافة طلب جديد',
      );

  Widget _buildList(OrdersLoaded state) => Column(
        children: [
          _buildStatsBar(state.stats),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: AppSpacing.xxxl),
              itemCount: state.orders.length,
              itemBuilder: (context, i) => _OrderCard(order: state.orders[i]),
            ),
          ),
        ],
      );

  Widget _buildStatsBar(OrderStats stats) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.base,
        vertical: AppSpacing.sm,
      ),
      color: colorScheme.surface,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(
              label: 'الكل', value: stats.total, color: colorScheme.primary),
          _StatItem(
              label: 'مدفوع', value: stats.paid, color: colorScheme.primary),
          _StatItem(
              label: 'معلق',
              value: stats.pending,
              color: colorScheme.secondary),
          _StatItem(
              label: 'متأخر', value: stats.overdue, color: colorScheme.error),
        ],
      ),
    );
  }

  void _showFilterSheet() {
    final currentFilter = context.read<OrdersBloc>().state is OrdersLoaded
        ? (context.read<OrdersBloc>().state as OrdersLoaded).filter
        : null;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        OrderStatus? selectedStatus = currentFilter?.status;
        return StatefulBuilder(
          builder: (context, setModalState) {
            final theme = Theme.of(context);
            final statusOptions = [
              (null, 'الكل', Icons.all_inclusive),
              (OrderStatus.pending, 'معلق', Icons.schedule),
              (OrderStatus.paid, 'مدفوع', Icons.check_circle_outline),
              (OrderStatus.overdue, 'متأخر', Icons.warning_amber_outlined),
            ];
            return Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('تصفية الطلبات',
                      style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: AppSpacing.lg),
                  Text('الحالة',
                      style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant)),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: statusOptions.map((opt) {
                      final isSelected = selectedStatus == opt.$1;
                      return ChoiceChip(
                        avatar: Icon(opt.$3, size: 16),
                        label: Text(opt.$2),
                        selected: isSelected,
                        onSelected: (_) =>
                            setModalState(() => selectedStatus = opt.$1),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            context.read<OrdersBloc>().add(
                                const OrdersLoadRequested());
                            Navigator.pop(ctx);
                          },
                          child: const Text('إعادة تعيين'),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.base),
                      Expanded(
                        child: FilledButton(
                          onPressed: () {
                            final filter = selectedStatus != null
                                ? OrderFilter(status: selectedStatus)
                                : null;
                            context.read<OrdersBloc>().add(
                                OrdersLoadRequested(filter: filter));
                            Navigator.pop(ctx);
                          },
                          child: const Text('تطبيق'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.base),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.label,
    required this.value,
    required this.color,
  });
  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$value',
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(color: color, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});
  final OrderEntity order;

  @override
  Widget build(BuildContext context) => Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          onTap: () => context.push('/orders/${order.id}', extra: order),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.base),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'ر.س ${order.amount.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                ),
                _statusChip(context),
              ],
            ),
          ),
        ),
      );

  Widget _statusChip(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (color, label) = switch (order.status) {
      OrderStatus.pending => (colorScheme.secondary, 'معلق'),
      OrderStatus.paid => (colorScheme.primary, 'مدفوع'),
      OrderStatus.overdue => (colorScheme.error, 'متأخر'),
      OrderStatus.cancelled => (colorScheme.outline, 'ملغي'),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs + 1,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCircle),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: colorScheme.onPrimary,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
