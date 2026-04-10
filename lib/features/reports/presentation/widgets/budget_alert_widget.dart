import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/reports/data/services/budget_monitor_service.dart';
import 'package:helper_today/features/reports/presentation/cubit/report_cubit.dart';

class BudgetAlertWidget extends StatelessWidget {
  const BudgetAlertWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<BudgetAlert?>(
      future: context.read<ReportCubit>().checkBudget(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data == null) {
          return const SizedBox.shrink();
        }

        final alert = snapshot.data!;
        final color = Color(alert.color ?? 0xFF66BB6A);

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: color),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      alert.message,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: (alert.percentage / 100).clamp(0.0, 1.0),
                backgroundColor: color.withValues(alpha: 0.2),
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
              const SizedBox(height: 4),
              Text(
                '${alert.percentage.toStringAsFixed(0)}% - ${alert.currentSpent.toStringAsFixed(0)} / ${alert.budgetLimit.toStringAsFixed(0)} ر.س',
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
