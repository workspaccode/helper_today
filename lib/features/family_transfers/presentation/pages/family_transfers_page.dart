import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/features/family_transfers/presentation/cubit/family_transfers_cubit.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';

class FamilyTransfersPage extends StatefulWidget {
  const FamilyTransfersPage({super.key});

  @override
  State<FamilyTransfersPage> createState() => _FamilyTransfersPageState();
}

class _FamilyTransfersPageState extends State<FamilyTransfersPage> {
  @override
  void initState() {
    super.initState();
    context.read<FamilyTransfersCubit>().loadTransfers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تحويلات الأهل'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddTransferDialog(context),
          ),
        ],
      ),
      body: BlocBuilder<FamilyTransfersCubit, FamilyTransfersState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error != null) {
            return Center(child: Text('خطأ: ${state.error}'));
          }

          return Column(
            children: [
              _buildSummaryCards(state),
              Expanded(child: _buildTransfersList(state)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSummaryCards(FamilyTransfersState state) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _SummaryCard(
              label: 'إجمالي ريال',
              amount: state.totalSar,
              currency: 'SAR',
              color: AppColors.success,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _SummaryCard(
              label: 'إجمالي جنيه',
              amount: state.totalEgp,
              currency: 'EGP',
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _SummaryCard(
              label: 'إجمالي دولار',
              amount: state.totalUsd,
              currency: 'USD',
              color: AppColors.secondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransfersList(FamilyTransfersState state) {
    if (state.transfers.isEmpty) {
      return const Center(
        child: Text('لا توجد تحويلات', style: TextStyle(fontSize: 18)),
      );
    }

    final grouped = <String, List<FamilyTransferRow>>{};
    for (final t in state.transfers) {
      final key =
          '${t.transferDate.year}-${t.transferDate.month.toString().padLeft(2, '0')}';
      grouped.putIfAbsent(key, () => []).add(t);
    }

    return ListView.builder(
      itemCount: grouped.length,
      itemBuilder: (context, index) {
        final key = grouped.keys.elementAt(index);
        final items = grouped[key]!;
        final monthTotal = items.fold<double>(0, (sum, t) => sum + t.amount);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_formatMonthYear(key),
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(monthTotal.toStringAsFixed(2),
                      style: const TextStyle(color: AppColors.primary)),
                ],
              ),
            ),
            ...items.map((t) => _buildTransferTile(t)),
          ],
        );
      },
    );
  }

  Widget _buildTransferTile(FamilyTransferRow transfer) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.primary.withOpacity(0.1),
        child: Text(transfer.recipientName[0],
            style: const TextStyle(color: AppColors.primary)),
      ),
      title: Text(transfer.recipientName),
      subtitle: Text(
          '${transfer.relationship} - ${_formatDate(transfer.transferDate)}'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${transfer.amount.toStringAsFixed(2)} ${transfer.currency}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          if (transfer.smsProofId != null)
            const Padding(
              padding: EdgeInsets.only(left: 4),
              child: Icon(Icons.link, size: 16, color: AppColors.success),
            ),
        ],
      ),
      onLongPress: () => _confirmDelete(transfer),
    );
  }

  String _formatDate(DateTime d) =>
      '${d.year}/${d.month.toString().padLeft(2, '0')}/${d.day.toString().padLeft(2, '0')}';
  String _formatMonthYear(String key) {
    final parts = key.split('-');
    final months = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر'
    ];
    return '${months[int.parse(parts[1]) - 1]} ${parts[0]}';
  }

  void _showAddTransferDialog(BuildContext context) {
    final nameController = TextEditingController();
    final amountController = TextEditingController();
    final notesController = TextEditingController();
    String relationship = 'family';
    String currency = 'SAR';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('إضافة تحويل'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'اسم المستلم'),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: relationship,
                  decoration: const InputDecoration(labelText: 'العلاقة'),
                  items: const [
                    DropdownMenuItem(value: 'family', child: Text('عائلة')),
                    DropdownMenuItem(value: 'parent', child: Text('والدين')),
                    DropdownMenuItem(value: 'sibling', child: Text('أخ/أخت')),
                    DropdownMenuItem(value: 'other', child: Text('أخرى')),
                  ],
                  onChanged: (v) => setState(() => relationship = v!),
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
                if (nameController.text.isNotEmpty && amount != null) {
                  context.read<FamilyTransfersCubit>().addTransfer(
                        recipientName: nameController.text,
                        relationship: relationship,
                        amount: amount,
                        currency: currency,
                        transferDate: DateTime.now(),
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

  void _confirmDelete(FamilyTransferRow transfer) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف التحويل'),
        content: Text('هل تريد حذف تحويل ${transfer.recipientName}؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<FamilyTransfersCubit>().deleteTransfer(transfer.id);
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final double amount;
  final String currency;
  final Color color;

  const _SummaryCard({
    required this.label,
    required this.amount,
    required this.currency,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(label, style: TextStyle(color: color, fontSize: 12)),
            const SizedBox(height: 4),
            Text(
              amount.toStringAsFixed(0),
              style: TextStyle(
                  color: color, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
