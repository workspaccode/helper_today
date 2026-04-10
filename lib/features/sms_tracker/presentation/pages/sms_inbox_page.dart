import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_filter.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_bloc.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_event.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_state.dart';

class SmsInboxPage extends StatelessWidget {
  const SmsInboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'رسائل البنك',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.account_balance),
            onPressed: () => context.push('/banks'),
            tooltip: 'إدارة البنوك',
          ),
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () {
              context.read<SmsTrackerBloc>().add(const SmsInboxSynced());
            },
          ),
        ],
      ),
      body: BlocConsumer<SmsTrackerBloc, SmsTrackerState>(
        listener: (context, state) {
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error!),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.isLoading && state.records.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!state.hasPermission) {
            return _buildPermissionRequest(context);
          }

          if (state.records.isEmpty) {
            return _buildEmpty(context);
          }

          return Column(
            children: [
              _buildFilterChips(context, state),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(AppSpacing.base),
                  itemCount: state.filteredRecords.length,
                  itemBuilder: (context, index) {
                    final record = state.filteredRecords[index];
                    return _SmsRecordCard(
                      record: record,
                      onTap: () {
                        context.push('/sms/${record.id}');
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPermissionRequest(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.sms_failed_outlined,
            size: 64,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: AppSpacing.base),
          Text(
            'صلاحية قراءة SMS مطلوبة',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'لقراءة رسائل البنوك التلقائية',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton(
            onPressed: () {
              context
                  .read<SmsTrackerBloc>()
                  .add(const SmsPermissionRequested());
            },
            child: const Text('منح الصلاحية'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.mark_email_read_outlined,
            size: 64,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: AppSpacing.base),
          Text(
            'لا توجد رسائل بنكية',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'اضغط sync لمزامنة رسائل البنك',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context, SmsTrackerState state) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.base,
        vertical: AppSpacing.base,
      ),
      child: Row(
        children: [
          Expanded(
            child: _FilterChip(
              selected: state.filter == SmsFilter.all,
              label: 'الكل',
              count: state.records.length,
              onSelected: (_) => context.read<SmsTrackerBloc>().add(
                    const SmsFilterChanged(SmsFilter.all),
                  ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: _FilterChip(
              selected: state.filter == SmsFilter.unlinked,
              label: 'غير مربوط',
              count: state.unlinkedCount,
              onSelected: (_) => context.read<SmsTrackerBloc>().add(
                    const SmsFilterChanged(SmsFilter.unlinked),
                  ),
              accentColor: colorScheme.secondary,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: _FilterChip(
              selected: state.filter == SmsFilter.linked,
              label: 'مربوط',
              count: state.linkedCount,
              onSelected: (_) => context.read<SmsTrackerBloc>().add(
                    const SmsFilterChanged(SmsFilter.linked),
                  ),
              accentColor: colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final bool selected;
  final String label;
  final int count;
  final Color? accentColor;
  final ValueChanged<bool> onSelected;

  const _FilterChip({
    required this.selected,
    required this.label,
    required this.count,
    required this.onSelected,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = accentColor ?? colorScheme.primary;
    final theme = Theme.of(context);

    return InkWell(
      onTap: () => onSelected(!selected),
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.base,
          horizontal: AppSpacing.base,
        ),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: 0.1)
              : colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(
            color: selected ? color : colorScheme.outline,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Text(
              count.toString(),
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: selected ? color : colorScheme.onSurface,
              ),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: selected ? color : colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SmsRecordCard extends StatelessWidget {
  const _SmsRecordCard({
    required this.record,
    required this.onTap,
  });

  final dynamic record;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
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
                      color:
                          colorScheme.primaryContainer.withValues(alpha: 0.3),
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
                    Icon(
                      Icons.link,
                      size: 16,
                      color: colorScheme.primary,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              if (record.amount != null)
                Text(
                  'ر.س ${record.amount!.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                record.body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                _formatDate(record.receivedAt),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
