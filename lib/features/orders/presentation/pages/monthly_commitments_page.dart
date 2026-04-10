import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_event.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_state.dart';
import 'package:intl/intl.dart';

class MonthlyCommitmentsPage extends StatefulWidget {
  const MonthlyCommitmentsPage({super.key});

  @override
  State<MonthlyCommitmentsPage> createState() => _MonthlyCommitmentsPageState();
}

class _MonthlyCommitmentsPageState extends State<MonthlyCommitmentsPage> {
  @override
  void initState() {
    super.initState();
    context.read<OrdersBloc>().add(
          const OrdersLoadRequested(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currency = NumberFormat.currency(symbol: 'ر.س ', decimalDigits: 2);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'الالتزامات الشهرية',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) {
          if (state is OrdersLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is OrdersLoaded) {
            final commitments = state.orders
                .where((o) =>
                    o.category == 'utilities' ||
                    o.category == 'rent' ||
                    o.category == 'family' ||
                    o.category == 'debt')
                .toList();

            final totalAmount = commitments.fold<double>(
              0,
              (sum, o) => sum + o.amount,
            );

            return Column(
              children: [
                _buildSummaryCard(totalAmount),
                const SizedBox(height: AppSpacing.base),
                Expanded(
                  child: commitments.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                          padding: const EdgeInsets.all(AppSpacing.base),
                          itemCount: commitments.length,
                          itemBuilder: (context, index) => _CommitmentCard(
                            order: commitments[index],
                            currency: currency,
                          ),
                        ),
                ),
              ],
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/orders/new'),
        backgroundColor: theme.colorScheme.primary,
        icon: const Icon(Icons.add),
        label: const Text('إضافة التزام'),
      ),
    );
  }

  Widget _buildSummaryCard(double total) {
    final theme = Theme.of(context);
    final currency = NumberFormat.currency(symbol: 'ر.س ', decimalDigits: 2);

    return Container(
      margin: const EdgeInsets.all(AppSpacing.base),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [theme.colorScheme.primary, theme.colorScheme.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'إجمالي الالتزامات الشهرية',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            currency.format(total),
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.calendar_month_outlined,
              size: 64,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'لا توجد التزامات شهرية',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'أضف الإيجار، الكهرباء، والديون',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _CommitmentCard extends StatelessWidget {
  final OrderEntity order;
  final NumberFormat currency;

  const _CommitmentCard({
    required this.order,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final icon = _getCategoryIcon(order.category?.name ?? '');
    final color = _getCategoryColor(context, order.category?.name ?? '');

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.base),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: theme.dividerColor),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: () => context.push('/orders/${order.id}'),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.base),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: AppSpacing.base),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    if (order.notes != null) ...[
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        order.notes!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface.withOpacity(0.6),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    currency.format(order.amount),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: color,
                    ),
                  ),
                  _StatusChip(status: order.status),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    return switch (category.toLowerCase()) {
      'rent' || 'الإيجار' => Icons.home,
      'utilities' || 'كهرباء' || 'ماء' || 'gas' => Icons.electrical_services,
      'family' || 'أهل' || 'عائلة' => Icons.family_restroom,
      'debt' || 'دين' || 'loan' => Icons.account_balance,
      'internet' || 'نت' => Icons.wifi,
      _ => Icons.receipt_long,
    };
  }

  Color _getCategoryColor(BuildContext context, String category) {
    final theme = Theme.of(context);
    return switch (category.toLowerCase()) {
      'rent' || 'الإيجار' => theme.colorScheme.primary,
      'utilities' || 'كهرباء' => theme.colorScheme.secondary,
      'family' || 'أهل' => theme.colorScheme.tertiary,
      'debt' || 'دين' => theme.colorScheme.error,
      'internet' || 'نت' => Colors.purple,
      _ => theme.colorScheme.primary,
    };
  }
}

class _StatusChip extends StatelessWidget {
  final OrderStatus status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (label, color) = switch (status) {
      OrderStatus.paid => ('مدفوع', theme.colorScheme.tertiary),
      OrderStatus.pending => ('معلق', theme.colorScheme.secondary),
      OrderStatus.overdue => ('متأخر', theme.colorScheme.error),
      OrderStatus.cancelled => ('ملغي', theme.colorScheme.outline),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
