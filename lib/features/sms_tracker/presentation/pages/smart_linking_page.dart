import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/core/services/sms_auto_link_service.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_event.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_state.dart';
import 'package:helper_today/features/sms_tracker/domain/entities/sms_record_entity.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_bloc.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_event.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_state.dart';
import 'package:intl/intl.dart';

class SmartLinkingPage extends StatefulWidget {
  final SmsRecordEntity smsRecord;

  const SmartLinkingPage({
    super.key,
    required this.smsRecord,
  });

  @override
  State<SmartLinkingPage> createState() => _SmartLinkingPageState();
}

class _SmartLinkingPageState extends State<SmartLinkingPage> {
  OrderEntity? _selectedOrder;

  @override
  void initState() {
    super.initState();
    context.read<OrdersBloc>().add(const OrdersLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currency = NumberFormat.currency(symbol: 'ر.س ', decimalDigits: 2);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'الربط الذكي',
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
      body: Column(
        children: [
          _buildSmsCard(currency),
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.base),
            child: Row(
              children: [
                Icon(Icons.auto_awesome,
                    color: theme.colorScheme.secondary, size: 20),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  'اقتراحات الربط',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => context.push('/orders/new'),
                  child: const Text('طلب جديد'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.base),
          Expanded(
            child: BlocBuilder<OrdersBloc, OrdersState>(
              builder: (context, state) {
                if (state is OrdersLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is OrdersLoaded) {
                  final matchingOrders = _findMatchingOrders(state.orders);

                  if (matchingOrders.isEmpty) {
                    return _buildEmptyState();
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(AppSpacing.base),
                    itemCount: matchingOrders.length,
                    itemBuilder: (context, index) => _OrderSuggestionCard(
                      order: matchingOrders[index],
                      smsAmount: widget.smsRecord.amount ?? 0,
                      isSelected:
                          _selectedOrder?.id == matchingOrders[index].id,
                      onTap: () => setState(
                          () => _selectedOrder = matchingOrders[index]),
                    ),
                  );
                }

                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
          if (_selectedOrder != null)
            Container(
              padding: const EdgeInsets.all(AppSpacing.base),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppSpacing.radiusXl),
                ),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.shadow.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg),
                      ),
                    ),
                    onPressed: _linkOrder,
                    child: const Text(
                      'ربط بالطلب المحدد',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSmsCard(NumberFormat currency) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.all(AppSpacing.base),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.tertiary.withValues(alpha: 0.2),
            theme.colorScheme.tertiary.withValues(alpha: 0.05)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
            color: theme.colorScheme.tertiary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: theme.colorScheme.tertiary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Icon(Icons.sms,
                    color: theme.colorScheme.tertiary, size: 20),
              ),
              const SizedBox(width: AppSpacing.base),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.smsRecord.sender,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      DateFormat.yMMMd()
                          .add_jm()
                          .format(widget.smsRecord.receivedAt),
                      style: TextStyle(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'المبلغ المستلم',
                    style: TextStyle(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    currency.format(widget.smsRecord.amount ?? 0),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                ],
              ),
              if (widget.smsRecord.referenceNumber != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.base,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  child: Text(
                    'رقم: ${widget.smsRecord.referenceNumber}',
                    style: TextStyle(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      fontSize: 12,
                    ),
                  ),
                ),
            ],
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
          Icon(Icons.search_off,
              size: 64,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.38)),
          const SizedBox(height: AppSpacing.base),
          Text(
            'لا توجد طلبات مطابقة',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'أضف طلباً جديداً أو تحقق من المبلغ',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.38),
                ),
          ),
        ],
      ),
    );
  }

  List<OrderEntity> _findMatchingOrders(List<OrderEntity> orders) {
    final smsAmount = widget.smsRecord.amount ?? 0;
    final tolerance = smsAmount * 0.1;

    return orders.where((order) {
      final amountDiff = (order.amount - smsAmount).abs();
      return amountDiff <= tolerance && order.status != OrderStatus.paid;
    }).toList()
      ..sort((a, b) {
        final diffA = (a.amount - smsAmount).abs();
        final diffB = (b.amount - smsAmount).abs();
        return diffA.compareTo(diffB);
      });
  }

  void _linkOrder() {
    if (_selectedOrder != null) {
      context.read<SmsTrackerBloc>().add(
            SmsLinkedToOrder(
              smsId: widget.smsRecord.id,
              orderId: _selectedOrder!.id,
            ),
          );
      final theme = Theme.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تم ربط الرسالة بالطلب: ${_selectedOrder!.title}'),
          backgroundColor: theme.colorScheme.tertiaryContainer,
        ),
      );
      context.pop();
    }
  }
}

class _OrderSuggestionCard extends StatelessWidget {
  final OrderEntity order;
  final double smsAmount;
  final bool isSelected;
  final VoidCallback onTap;

  const _OrderSuggestionCard({
    required this.order,
    required this.smsAmount,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currency = NumberFormat.currency(symbol: 'ر.س ', decimalDigits: 2);
    final amountDiff = (order.amount - smsAmount).abs();
    final matchPercent = 100 - ((amountDiff / smsAmount) * 100);

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.base),
      decoration: BoxDecoration(
        color: isSelected
            ? theme.colorScheme.primary.withValues(alpha: 0.1)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: isSelected ? theme.colorScheme.primary : theme.dividerColor,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.base),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: isSelected
                      ? Icon(Icons.check, color: theme.colorScheme.onPrimary)
                      : Text(
                          '${matchPercent.toInt()}%',
                          style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: AppSpacing.base),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (order.notes != null) ...[
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        order.notes!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      currency.format(order.amount),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AutoLinkingHubPage extends StatefulWidget {
  const AutoLinkingHubPage({super.key});

  @override
  State<AutoLinkingHubPage> createState() => _AutoLinkingHubPageState();
}

class _AutoLinkingHubPageState extends State<AutoLinkingHubPage> {
  @override
  void initState() {
    super.initState();
    context.read<SmsTrackerBloc>().add(const AutoLinkFindMatches());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'الربط التلقائي',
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
      body: BlocConsumer<SmsTrackerBloc, SmsTrackerState>(
        listener: (context, state) {
          if (state.autoLinkResult != null) {
            final result = state.autoLinkResult!;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'تم ربط ${result.matches.length} رسالة تلقائياً',
                ),
                backgroundColor: theme.colorScheme.primaryContainer,
              ),
            );
          }
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error!),
                backgroundColor: theme.colorScheme.errorContainer,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.autoLinkMatches.isEmpty) {
            return _buildEmptyState(context);
          }

          return Column(
            children: [
              _buildSummaryCard(state, theme),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(AppSpacing.base),
                  itemCount: state.autoLinkMatches.length,
                  itemBuilder: (context, index) {
                    final match = state.autoLinkMatches[index];
                    return _AutoLinkMatchCard(
                      match: match,
                      onLink: () => _linkMatch(match),
                    );
                  },
                ),
              ),
              _buildActionBar(state, theme),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSummaryCard(SmsTrackerState state, ThemeData theme) {
    return Container(
      margin: const EdgeInsets.all(AppSpacing.base),
      padding: const EdgeInsets.all(AppSpacing.base),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary.withValues(alpha: 0.1),
            theme.colorScheme.secondary.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _SummaryItem(
            icon: Icons.check_circle,
            color: Colors.green,
            count: state.highConfidenceMatchCount,
            label: 'تطابق عالي',
          ),
          _SummaryItem(
            icon: Icons.info_outline,
            color: Colors.orange,
            count: state.mediumConfidenceMatchCount,
            label: 'تطابق متوسط',
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.link_off,
            size: 80,
            color: theme.colorScheme.primary.withValues(alpha: 0.5),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'لا توجد تطابقات',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.base),
          Text(
            'لا توجد رسائل أو طلبات قابلة للربط',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          FilledButton.icon(
            onPressed: () =>
                context.read<SmsTrackerBloc>().add(const AutoLinkFindMatches()),
            icon: const Icon(Icons.refresh),
            label: const Text('إعادة البحث'),
          ),
        ],
      ),
    );
  }

  Widget _buildActionBar(SmsTrackerState state, ThemeData theme) {
    if (state.autoLinkMatches.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(AppSpacing.base),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                ),
                onPressed: () => context.read<SmsTrackerBloc>().add(
                      const AutoLinkExecuteAll(onlyHighConfidence: true),
                    ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.auto_fix_high),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'ربط الكل (${state.highConfidenceMatchCount})',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                ),
                onPressed: () => context.read<SmsTrackerBloc>().add(
                      const AutoLinkClearMatches(),
                    ),
                child: const Text('إلغاء'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _linkMatch(AutoLinkMatch match) {
    context.read<SmsTrackerBloc>().add(AutoLinkExecuteMatch(match));
  }
}

class _SummaryItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final int count;
  final String label;

  const _SummaryItem({
    required this.icon,
    required this.color,
    required this.count,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: AppSpacing.xxs),
            Text(
              count.toString(),
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _AutoLinkMatchCard extends StatelessWidget {
  final AutoLinkMatch match;
  final VoidCallback onLink;

  const _AutoLinkMatchCard({
    required this.match,
    required this.onLink,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.base),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color:
              _getConfidenceColor(match.confidenceLevel).withValues(alpha: 0.3),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.base),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: _getConfidenceColor(match.confidenceLevel)
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getConfidenceIcon(match.confidenceLevel),
                        size: 14,
                        color: _getConfidenceColor(match.confidenceLevel),
                      ),
                      const SizedBox(width: AppSpacing.xxs),
                      Text(
                        '${(match.confidence * 100).toInt()}%',
                        style: TextStyle(
                          color: _getConfidenceColor(match.confidenceLevel),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.link),
                  onPressed: onLink,
                  style: IconButton.styleFrom(
                    backgroundColor:
                        theme.colorScheme.primary.withValues(alpha: 0.1),
                    foregroundColor: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.base),
            Text(
              match.matchReason,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getConfidenceColor(LinkConfidence level) {
    switch (level) {
      case LinkConfidence.high:
        return Colors.green;
      case LinkConfidence.medium:
        return Colors.orange;
      case LinkConfidence.low:
        return Colors.red;
    }
  }

  IconData _getConfidenceIcon(LinkConfidence level) {
    switch (level) {
      case LinkConfidence.high:
        return Icons.check_circle;
      case LinkConfidence.medium:
        return Icons.info_outline;
      case LinkConfidence.low:
        return Icons.warning;
    }
  }
}
