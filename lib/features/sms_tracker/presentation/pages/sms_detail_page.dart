import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/sms_tracker/domain/entities/sms_record_entity.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_bloc.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_event.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_state.dart';

class SmsDetailPage extends StatelessWidget {
  const SmsDetailPage({
    super.key,
    required this.smsId,
  });

  final int smsId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'تفاصيل الرسالة',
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
        actions: [
          IconButton(
            icon: Icon(Icons.delete_outline, color: theme.colorScheme.error),
            onPressed: () => _showDeleteConfirmation(context),
          ),
        ],
      ),
      body: BlocBuilder<SmsTrackerBloc, SmsTrackerState>(
        builder: (context, state) {
          final record = state.records.cast<SmsRecordEntity?>().firstWhere(
                (r) => r?.id == smsId,
                orElse: () => null,
              );

          if (record == null) {
            return const Center(child: Text('الرسالة غير موجودة'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context, record),
                const SizedBox(height: AppSpacing.lg),
                _buildAmountCard(context, record),
                const SizedBox(height: AppSpacing.lg),
                _buildDetailsCard(context, record),
                const SizedBox(height: AppSpacing.lg),
                if (!record.isLinked) _buildLinkActions(context, record),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, SmsRecordEntity record) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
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
                    color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusCircle),
                  ),
                  child: Text(
                    record.bankName ?? 'بنك',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                const Spacer(),
                if (record.isLinked)
                  Chip(
                    avatar: const Icon(Icons.link, size: 16),
                    label: const Text('مربوط بطلب'),
                    backgroundColor: colorScheme.primary.withValues(alpha: 0.2),
                    side: BorderSide.none,
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.base),
            Text(
              'المرسل: ${record.sender}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'التاريخ: ${_formatDate(record.receivedAt)}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountCard(BuildContext context, SmsRecordEntity record) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      color: colorScheme.primaryContainer.withValues(alpha: 0.2),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            Text(
              'المبلغ المستخرج',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              record.amount != null
                  ? 'ر.س ${record.amount!.toStringAsFixed(2)}'
                  : 'غير محدد',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            if (record.referenceNumber != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                'رقم المرجع: ${record.referenceNumber}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsCard(BuildContext context, SmsRecordEntity record) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.base),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'نص الرسالة',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.base),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(AppSpacing.sm),
              ),
              child: Text(
                record.body,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 1.5,
                    ),
              ),
            ),
            const SizedBox(height: AppSpacing.base),
            const Divider(),
            const SizedBox(height: AppSpacing.sm),
            _buildDetailRow(context, 'حالة التحليل:', record.parseStatus),
            _buildDetailRow(context, 'معرف الرسالة:', '#${record.id}'),
            if (record.matchedOrderId != null)
              _buildDetailRow(
                  context, 'معرف الطلب المرتبط:', '#${record.matchedOrderId}'),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkActions(BuildContext context, SmsRecordEntity record) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.base),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إجراءات',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppSpacing.sm),
            FilledButton.icon(
              onPressed: () => _showLinkToOrderDialog(context, record),
              icon: const Icon(Icons.link),
              label: const Text('ربط بطلب موجود'),
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              onPressed: () {
                // Navigate to create new order with SMS data
                context.push('/orders/new?smsId=${record.id}');
              },
              icon: const Icon(Icons.add),
              label: const Text('إنشاء طلب جديد من الرسالة'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف الرسالة'),
        content: const Text('هل أنت متأكد من حذف هذه الرسالة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              context.read<SmsTrackerBloc>().add(SmsRecordDeleted(smsId));
              Navigator.pop(context);
              context.pop();
            },
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  void _showLinkToOrderDialog(BuildContext context, SmsRecordEntity record) {
    // TODO: Implement order selection dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ربط بطلب'),
        content: const Text('اختر الطلب للربط...'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
