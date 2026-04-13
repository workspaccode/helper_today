import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/salary_report/presentation/cubit/salary_report_cubit.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';

class SalaryReportPage extends StatefulWidget {
  const SalaryReportPage({super.key});

  @override
  State<SalaryReportPage> createState() => _SalaryReportPageState();
}

class _SalaryReportPageState extends State<SalaryReportPage> {
  final _salaryController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showSalaryDialog();
    });
  }

  @override
  void dispose() {
    _salaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تقرير الراتب'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _showSalaryDialog,
          ),
        ],
      ),
      body: BlocBuilder<SalaryReportCubit, SalaryReportState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildSalaryCard(state),
                const SizedBox(height: 16),
                _buildSummaryCard(state),
                const SizedBox(height: 16),
                _buildBreakdownCard(state),
                const SizedBox(height: 16),
                _buildSpendingBreakdown(state),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSalaryCard(SalaryReportState state) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Text(
            'صافي الراتب',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(
            '${state.netIncome.toStringAsFixed(2)} ${state.currency}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: _getSavingsColor(state.savingsRate).withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${state.savingsRate.toStringAsFixed(1)}% معدل الادخار',
              style: TextStyle(color: _getSavingsColor(state.savingsRate)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(SalaryReportState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildSummaryItem(
              'الراتب',
              '${state.salary.toStringAsFixed(0)}',
              AppColors.primary,
            ),
            Container(width: 1, height: 40, color: Colors.grey[300]),
            _buildSummaryItem(
              'المصروفات',
              '${state.monthlyExpenses.toStringAsFixed(0)}',
              AppColors.error,
            ),
            Container(width: 1, height: 40, color: Colors.grey[300]),
            _buildSummaryItem(
              'الصافي',
              '${state.netIncome.toStringAsFixed(0)}',
              AppColors.success,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildBreakdownCard(SalaryReportState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'تفصيل المدفوعات',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildBreakdownRow(
              'طلبات الشراء',
              state.monthlyExpenses,
              state.salary,
              Icons.shopping_cart,
              Colors.blue,
            ),
            const SizedBox(height: 12),
            _buildBreakdownRow(
              'تحويلات الأهل',
              state.familyTransfers,
              state.salary,
              Icons.family_restroom,
              Colors.orange,
            ),
            const SizedBox(height: 12),
            _buildBreakdownRow(
              'التزامات متكررة',
              state.recurringCommitments,
              state.salary,
              Icons.repeat,
              Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBreakdownRow(
    String label,
    double amount,
    double total,
    IconData icon,
    Color color,
  ) {
    final percentage = total > 0 ? (amount / total) * 100 : 0.0;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(label, style: const TextStyle(fontSize: 14)),
                  Text(
                    '${amount.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: percentage / 100,
                  minHeight: 6,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSpendingBreakdown(SalaryReportState state) {
    if (state.savingsGoals <= 0) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.savings, color: AppColors.success),
                const SizedBox(width: 8),
                const Text(
                  'الادخار الحالي',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${state.savingsGoals.toStringAsFixed(2)} ${state.currency}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.success,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getSavingsColor(double rate) {
    if (rate >= 20) return Colors.greenAccent;
    if (rate >= 10) return Colors.yellowAccent;
    return Colors.redAccent;
  }

  void _showSalaryDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('أدخل الراتب الشهري'),
        content: TextField(
          controller: _salaryController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'الراتب',
            suffixText: 'SAR',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              final salary = double.tryParse(_salaryController.text);
              if (salary != null && salary > 0) {
                context.read<SalaryReportCubit>().loadReport(
                      salary: salary,
                      currency: 'SAR',
                    );
                Navigator.pop(ctx);
              }
            },
            child: const Text('تحديث'),
          ),
        ],
      ),
    );
  }
}
