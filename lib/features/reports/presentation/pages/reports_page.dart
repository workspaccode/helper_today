import 'dart:io';

import 'package:csv/csv.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/reports/domain/entities/report_entity.dart';
import 'package:helper_today/features/reports/presentation/cubit/report_cubit.dart';
import 'package:helper_today/features/reports/presentation/widgets/budget_alert_widget.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  int _selectedPeriod = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider(
      create: (context) => context.read<ReportCubit>()..loadThisMonth(),
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          title: Text(
            'التقارير',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),
          centerTitle: true,
          actions: [
            BlocBuilder<ReportCubit, ReportState>(
              builder: (context, state) => IconButton(
                icon: const Icon(Icons.file_download_outlined),
                tooltip: 'تصدير CSV',
                onPressed: state is ReportLoaded
                    ? () => _exportCsv(context, state.report)
                    : null,
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            _PeriodSelector(
              selected: _selectedPeriod,
              onChanged: (i) {
                setState(() => _selectedPeriod = i);
                final cubit = context.read<ReportCubit>();
                if (i == 0) {
                  cubit.loadThisMonth();
                } else if (i == 1) {
                  cubit.loadThisYear();
                }
              },
            ),
            Expanded(
              child: BlocBuilder<ReportCubit, ReportState>(
                builder: (context, state) {
                  if (state is ReportLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is ReportError) {
                    return Center(child: Text(state.message));
                  }
                  if (state is ReportLoaded) {
                    return _ReportContent(report: state.report);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _exportCsv(BuildContext context, ReportEntity report) async {
    final rows = <List<dynamic>>[
      ['التقرير', 'القيمة', 'العملة'],
      ['إجمالي الطلبات', report.totalOrders, ''],
      ['مدفوع', report.paidOrders, ''],
      ['معلق', report.pendingOrders, ''],
      ['متأخر', report.overdueOrders, ''],
      ['إجمالي المدفوع', report.totalSpent, report.currency],
      ['إجمالي المعلق', report.totalPending, report.currency],
      [],
      ['الشهر', 'الإجمالي', report.currency],
      ...report.monthlyTotals.map((m) => [m.label, m.total, report.currency]),
      [],
      ['الفئة', 'المبلغ', report.currency],
      ...report.categoryBreakdown.entries
          .map((e) => [e.key, e.value, report.currency]),
    ];

    final csv = const CsvEncoder().convert(rows);
    final dir = await getTemporaryDirectory();
    final file = File(
        '${dir.path}/report_${DateFormat('yyyy_MM_dd').format(DateTime.now())}.csv');
    await file.writeAsString(csv);

    if (!context.mounted) return;
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        subject: 'تقرير Helper Today',
      ),
    );
  }
}

class _PeriodSelector extends StatelessWidget {
  const _PeriodSelector({required this.selected, required this.onChanged});
  final int selected;
  final void Function(int) onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _PeriodChip(
              label: 'هذا الشهر',
              selected: selected == 0,
              onTap: () => onChanged(0),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _PeriodChip(
              label: 'هذه السنة',
              selected: selected == 1,
              onTap: () => onChanged(1),
            ),
          ),
        ],
      ),
    );
  }
}

class _PeriodChip extends StatelessWidget {
  const _PeriodChip(
      {required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? theme.colorScheme.primary
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: selected
                  ? theme.colorScheme.onPrimary
                  : theme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _ReportContent extends StatelessWidget {
  const _ReportContent({required this.report});
  final ReportEntity report;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currencyFormat =
        NumberFormat.currency(symbol: 'ر.س', decimalDigits: 2);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const BudgetAlertWidget(),
        const SizedBox(height: 16),
        _SummaryCards(report: report, currencyFormat: currencyFormat),
        const SizedBox(height: 24),
        Text('حالة الطلبات', style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        _OrdersPieChart(report: report),
        const SizedBox(height: 24),
        Text('إجمالي المصروفات', style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        _ExpenseBarChart(report: report, currencyFormat: currencyFormat),
      ],
    );
  }
}

class _SummaryCards extends StatelessWidget {
  const _SummaryCards({required this.report, required this.currencyFormat});
  final ReportEntity report;
  final NumberFormat currencyFormat;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: _SummaryCard(
            title: 'المدفوع',
            value: currencyFormat.format(report.totalSpent),
            color: theme.colorScheme.primaryContainer,
            textColor: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _SummaryCard(
            title: 'المعلق',
            value: currencyFormat.format(report.totalPending),
            color: theme.colorScheme.secondaryContainer,
            textColor: theme.colorScheme.secondary,
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard(
      {required this.title,
      required this.value,
      required this.color,
      required this.textColor});
  final String title;
  final String value;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: textColor, fontSize: 14)),
          const SizedBox(height: 4),
          Text(value,
              style: TextStyle(
                  color: textColor, fontWeight: FontWeight.bold, fontSize: 18)),
        ],
      ),
    );
  }
}

class _OrdersPieChart extends StatelessWidget {
  const _OrdersPieChart({required this.report});
  final ReportEntity report;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (report.totalOrders == 0) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text('لا توجد بيانات')),
      );
    }

    return SizedBox(
      height: 200,
      child: PieChart(
        PieChartData(
          sectionsSpace: 2,
          centerSpaceRadius: 40,
          sections: [
            PieChartSectionData(
              value: report.paidOrders.toDouble(),
              title: '${report.paidOrders}',
              color: theme.colorScheme.primary,
              radius: 50,
              titleStyle: TextStyle(
                  color: theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.bold),
            ),
            PieChartSectionData(
              value: report.pendingOrders.toDouble(),
              title: '${report.pendingOrders}',
              color: theme.colorScheme.secondary,
              radius: 50,
              titleStyle: TextStyle(
                  color: theme.colorScheme.onSecondary,
                  fontWeight: FontWeight.bold),
            ),
            PieChartSectionData(
              value: report.overdueOrders.toDouble(),
              title: '${report.overdueOrders}',
              color: theme.colorScheme.error,
              radius: 50,
              titleStyle: TextStyle(
                  color: theme.colorScheme.onError,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpenseBarChart extends StatelessWidget {
  const _ExpenseBarChart({required this.report, required this.currencyFormat});
  final ReportEntity report;
  final NumberFormat currencyFormat;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            currencyFormat.format(report.totalSpent),
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            '${report.totalOrders} طلب',
            style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
