import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/tables/recurring_commitments_table.dart';
import 'package:helper_today/features/recurring_commitments/presentation/cubit/recurring_commitments_cubit.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';

class RecurringCommitmentsPage extends StatefulWidget {
  const RecurringCommitmentsPage({super.key});

  @override
  State<RecurringCommitmentsPage> createState() =>
      _RecurringCommitmentsPageState();
}

class _RecurringCommitmentsPageState extends State<RecurringCommitmentsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    context.read<RecurringCommitmentsCubit>().loadCommitments();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الالتزامات المتكررة'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'النشطة'),
            Tab(text: 'القادمة'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddDialog(context),
          ),
        ],
      ),
      body: BlocBuilder<RecurringCommitmentsCubit, RecurringCommitmentsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              _buildMonthlyTotal(state),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildList(state.activeCommitments),
                    _buildList(state.upcomingCommitments),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMonthlyTotal(RecurringCommitmentsState state) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_month, color: Colors.white, size: 40),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('الإجمالي الشهري',
                  style: TextStyle(color: Colors.white70, fontSize: 14)),
              Text(
                '${state.monthlyTotal.toStringAsFixed(2)} SAR',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${state.activeCommitments.length} نشط',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(List<RecurringCommitmentRow> items) {
    if (items.isEmpty) {
      return const Center(
        child: Text('لا توجد التزامات', style: TextStyle(fontSize: 18)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: items.length,
      itemBuilder: (context, index) => _buildCommitmentCard(items[index]),
    );
  }

  Widget _buildCommitmentCard(RecurringCommitmentRow commitment) {
    final daysUntil = commitment.nextDueDate.difference(DateTime.now()).inDays;
    final isUrgent = daysUntil <= 3 && daysUntil >= 0;
    final isOverdue = daysUntil < 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _showOptionsDialog(commitment),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color:
                          _getStatusColor(commitment.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getRecurrenceIcon(commitment.recurrenceType),
                      color: _getStatusColor(commitment.status),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(commitment.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(_getRecurrenceText(commitment.recurrenceType),
                            style: TextStyle(
                                color: Colors.grey[600], fontSize: 12)),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${commitment.amount.toStringAsFixed(2)} ${commitment.currency}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: _getStatusColor(commitment.status)
                              .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          commitment.status == 'active' ? 'نشط' : 'متوقف',
                          style: TextStyle(
                            color: _getStatusColor(commitment.status),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.schedule,
                    size: 16,
                    color: isOverdue
                        ? AppColors.error
                        : isUrgent
                            ? AppColors.warning
                            : Colors.grey,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    isOverdue
                        ? 'متأخر ${-daysUntil} يوم'
                        : daysUntil == 0
                            ? 'اليوم'
                            : 'خلال $daysUntil يوم',
                    style: TextStyle(
                      color: isOverdue
                          ? AppColors.error
                          : isUrgent
                              ? AppColors.warning
                              : Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    _formatDate(commitment.nextDueDate),
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'active':
        return AppColors.success;
      case 'paused':
        return AppColors.warning;
      case 'completed':
        return AppColors.info;
      default:
        return Colors.grey;
    }
  }

  IconData _getRecurrenceIcon(RecurrenceType type) {
    switch (type) {
      case RecurrenceType.weekly:
        return Icons.view_week;
      case RecurrenceType.monthly:
        return Icons.calendar_month;
      case RecurrenceType.quarterly:
        return Icons.calendar_view_month;
      case RecurrenceType.semiAnnual:
        return Icons.date_range;
      case RecurrenceType.annual:
        return Icons.event;
    }
  }

  String _getRecurrenceText(RecurrenceType type) {
    switch (type) {
      case RecurrenceType.weekly:
        return 'أسبوعي';
      case RecurrenceType.monthly:
        return 'شهري';
      case RecurrenceType.quarterly:
        return 'ربع سنوي';
      case RecurrenceType.semiAnnual:
        return 'نصف سنوي';
      case RecurrenceType.annual:
        return 'سنوي';
    }
  }

  String _formatDate(DateTime d) =>
      '${d.year}/${d.month.toString().padLeft(2, '0')}/${d.day.toString().padLeft(2, '0')}';

  void _showAddDialog(BuildContext context) {
    final titleController = TextEditingController();
    final amountController = TextEditingController();
    final notesController = TextEditingController();
    RecurrenceType recurrenceType = RecurrenceType.monthly;
    String currency = 'SAR';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('إضافة التزام متكرر'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'العنوان'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: amountController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'المبلغ'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: currency,
                        items: const [
                          DropdownMenuItem(value: 'SAR', child: Text('SAR')),
                          DropdownMenuItem(value: 'EGP', child: Text('EGP')),
                          DropdownMenuItem(value: 'USD', child: Text('USD')),
                        ],
                        onChanged: (v) => setState(() => currency = v!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<RecurrenceType>(
                  initialValue: recurrenceType,
                  decoration: const InputDecoration(labelText: 'التكرار'),
                  items: RecurrenceType.values.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Text(_getRecurrenceText(type)),
                    );
                  }).toList(),
                  onChanged: (v) => setState(() => recurrenceType = v!),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: notesController,
                  decoration:
                      const InputDecoration(labelText: 'ملاحظات (اختياري)'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                final amount = double.tryParse(amountController.text);
                if (titleController.text.isNotEmpty && amount != null) {
                  context.read<RecurringCommitmentsCubit>().addCommitment(
                        title: titleController.text,
                        amount: amount,
                        currency: currency,
                        recurrenceType: recurrenceType,
                        startDate: DateTime.now(),
                        notes: notesController.text.isEmpty
                            ? null
                            : notesController.text,
                      );
                  Navigator.pop(ctx);
                }
              },
              child: const Text('إضافة'),
            ),
          ],
        ),
      ),
    );
  }

  void _showOptionsDialog(RecurringCommitmentRow commitment) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.check_circle, color: AppColors.success),
              title: const Text('تم السداد'),
              onTap: () {
                Navigator.pop(ctx);
                context
                    .read<RecurringCommitmentsCubit>()
                    .markAsPaid(commitment.id);
              },
            ),
            ListTile(
              leading: Icon(
                commitment.status == 'active'
                    ? Icons.pause_circle
                    : Icons.play_circle,
              ),
              title:
                  Text(commitment.status == 'active' ? 'إيقاف' : 'إعادة تفعيل'),
              onTap: () {
                Navigator.pop(ctx);
                context.read<RecurringCommitmentsCubit>().toggleStatus(
                      commitment.id,
                      commitment.status != 'active',
                    );
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: AppColors.error),
              title: const Text('حذف'),
              onTap: () {
                Navigator.pop(ctx);
                _confirmDelete(commitment);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(RecurringCommitmentRow commitment) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف الالتزام'),
        content: Text('هل تريد حذف "${commitment.title}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              context
                  .read<RecurringCommitmentsCubit>()
                  .deleteCommitment(commitment.id);
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
}
