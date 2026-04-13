import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/savings_goals/presentation/cubit/savings_goals_cubit.dart';
import 'package:helper_today/features/savings_goals/presentation/pages/savings_goals_page.dart';
import 'package:helper_today/database/app_database.dart';

void main() {
  group('SavingsGoalsPage Widget Tests', () {
    testWidgets('should display savings goals page title', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: SavingsGoalsPage(),
        ),
      );

      expect(find.text('أهداف الادخار'), findsOneWidget);
    });

    testWidgets('should show loading indicator when loading', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockSavingsGoalsCubit(isLoading: true),
            child: const SavingsGoalsPage(),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should display overview card', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockSavingsGoalsCubit(
              totalSavings: 5000,
              totalTarget: 10000,
            ),
            child: const SavingsGoalsPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('إجمالي الادخار'), findsOneWidget);
      expect(find.text('الهدف الإجمالي'), findsOneWidget);
      expect(find.text('التقدم الكلي'), findsOneWidget);
    });

    testWidgets('should display empty state when no goals', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockSavingsGoalsCubit(activeGoals: []),
            child: const SavingsGoalsPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('لا توجد أهداف نشطة'), findsOneWidget);
    });

    testWidgets('should display add button in app bar', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (_) => _MockSavingsGoalsCubit(),
            child: const SavingsGoalsPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.add), findsOneWidget);
    });
  });
}

class _MockSavingsGoalsCubit extends Cubit<SavingsGoalsState> {
  _MockSavingsGoalsCubit({
    bool isLoading = false,
    List<SavingsGoalRow> activeGoals = const [],
    List<SavingsGoalRow> completedGoals = const [],
    double totalSavings = 0,
    double totalTarget = 0,
    double overallProgress = 0,
    String? error,
  }) : super(SavingsGoalsState(
          isLoading: isLoading,
          activeGoals: activeGoals,
          completedGoals: completedGoals,
          totalSavings: totalSavings,
          totalTarget: totalTarget,
          overallProgress: overallProgress,
          error: error,
        ));
}
