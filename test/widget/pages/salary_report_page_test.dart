import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/salary_report/presentation/cubit/salary_report_cubit.dart';
import 'package:helper_today/features/salary_report/presentation/pages/salary_report_page.dart';

void main() {
  group('SalaryReportPage Widget Tests', () {
    testWidgets('should display salary report page title', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: SalaryReportPage(),
        ),
      );

      expect(find.text('تقرير الراتب'), findsOneWidget);
    });

    testWidgets('should show loading indicator when loading', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockSalaryReportCubit(isLoading: true),
            child: const SalaryReportPage(),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should display salary card with net income', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockSalaryReportCubit(
              salary: 10000,
              monthlyExpenses: 3000,
              familyTransfers: 2000,
              recurringCommitments: 1000,
              netIncome: 4000,
              savingsRate: 40,
            ),
            child: const SalaryReportPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('صافي الراتب'), findsOneWidget);
      expect(find.text('المصروفات'), findsOneWidget);
      expect(find.text('تفصيل المدفوعات'), findsOneWidget);
    });

    testWidgets('should display breakdown rows', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockSalaryReportCubit(
              salary: 10000,
              monthlyExpenses: 3000,
            ),
            child: const SalaryReportPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('طلبات الشراء'), findsOneWidget);
      expect(find.text('تحويلات الأهل'), findsOneWidget);
      expect(find.text('التزامات متكررة'), findsOneWidget);
    });

    testWidgets('should display edit button', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockSalaryReportCubit(),
            child: const SalaryReportPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.edit), findsOneWidget);
    });
  });
}

class _MockSalaryReportCubit extends Cubit<SalaryReportState> {
  _MockSalaryReportCubit({
    bool isLoading = false,
    double salary = 0,
    double monthlyExpenses = 0,
    double familyTransfers = 0,
    double recurringCommitments = 0,
    double savingsGoals = 0,
    double netIncome = 0,
    double savingsRate = 0,
  }) : super(SalaryReportState(
          isLoading: isLoading,
          salary: salary,
          monthlyExpenses: monthlyExpenses,
          familyTransfers: familyTransfers,
          recurringCommitments: recurringCommitments,
          savingsGoals: savingsGoals,
          netIncome: netIncome,
          savingsRate: savingsRate,
          selectedYear: 2026,
          selectedMonth: 4,
        ));
}
