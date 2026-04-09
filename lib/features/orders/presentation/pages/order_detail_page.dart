import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/invoices/presentation/cubit/invoice_cubit.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_event.dart';
import 'package:intl/intl.dart';

class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({super.key, required this.order});
  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الطلب'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () =>
                Navigator.of(context).pushNamed('/orders/${order.id}/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _confirmDelete(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.base),
        children: [
          _InfoCard(order: order),
          const SizedBox(height: AppSpacing.base),
          if (!order.isPaid)
            ElevatedButton.icon(
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('تحديد كمدفوع'),
              onPressed: () => _markAsPaid(context),
            ),
          const SizedBox(height: AppSpacing.sm),
          ElevatedButton.icon(
            icon: const Icon(Icons.receipt_long),
            label: const Text('إنشاء فاتورة'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () => _createInvoice(context),
          ),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 100,
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ),
            Expanded(
              child: Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      );

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('حذف الطلب'),
        content: const Text('هل أنت متأكد من حذف هذا الطلب؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('حذف', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      context.read<OrdersBloc>().add(OrderDeleteRequested(order.id));
      Navigator.of(context).pop();
    }
  }

  void _markAsPaid(BuildContext context) {
    context.read<OrdersBloc>().add(
          OrderStatusUpdateRequested(
            id: order.id,
            status: OrderStatus.paid,
          ),
        );
    Navigator.of(context).pop();
  }

  void _createInvoice(BuildContext context) {
    final invoiceCubit = context.read<InvoiceCubit>();
    invoiceCubit.createFromOrder(order);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم إنشاء الفاتورة بنجاح')),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.order});
  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    final (statusColor, statusLabel) = switch (order.status) {
      OrderStatus.pending => (AppColors.statusPending, 'معلق'),
      OrderStatus.paid => (AppColors.statusPaid, 'مدفوع'),
      OrderStatus.overdue => (AppColors.statusOverdue, 'متأخر'),
      OrderStatus.cancelled => (AppColors.statusCancelled, 'ملغي'),
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.base),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    order.title,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xxs + 1,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusCircle),
                  ),
                  child: Text(
                    statusLabel,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.base),
            Text(
              'ر.س ${order.amount.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const Divider(height: AppSpacing.xl),
            _infoRow(context, 'تاريخ الاستحقاق',
                DateFormat('yyyy/MM/dd').format(order.dueDate)),
            _infoRow(context, 'العملة', order.currency),
            _infoRow(context, 'نوع الخطة',
                order.planType == PlanType.expat ? 'مغترب' : 'عادي'),
            if (order.notes != null && order.notes!.isNotEmpty)
              _infoRow(context, 'ملاحظات', order.notes!),
            if (order.hasLinkedSms)
              _infoRow(context, 'رسالة SMS', 'مرتبطة ✓'),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(BuildContext context, String label, String value) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Row(
          children: [
            SizedBox(
              width: 120,
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ),
            Expanded(
              child: Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      );
}
