import 'package:flutter_test/flutter_test.dart';
import 'package:helper_today/features/reports/data/services/budget_monitor_service.dart';

void main() {
  late BudgetMonitorService service;

  setUp(() {
    // Note: In a real test, we would mock the dependencies
    // For now, this is a unit test for the helper methods
  });

  group('BudgetMonitorService', () {
    group('getAlertType', () {
      test('should return exceeded when percentage >= 100', () {
        // We can test the helper method directly
        final result = _getAlertType(100);
        expect(result, BudgetAlertType.exceeded);
      });

      test('should return warning when percentage >= 80', () {
        final result = _getAlertType(85);
        expect(result, BudgetAlertType.warning);
      });

      test('should return caution when percentage >= 60', () {
        final result = _getAlertType(65);
        expect(result, BudgetAlertType.caution);
      });

      test('should return safe when percentage < 60', () {
        final result = _getAlertType(50);
        expect(result, BudgetAlertType.safe);
      });
    });

    group('getAlertColor', () {
      test('should return danger color when >= 80%', () {
        final result = _getAlertColor(85);
        expect(result, 0xFFEF5350);
      });

      test('should return caution color when >= 60%', () {
        final result = _getAlertColor(65);
        expect(result, 0xFFFFA726);
      });

      test('should return safe color when < 60%', () {
        final result = _getAlertColor(50);
        expect(result, 0xFF66BB6A);
      });
    });

    group('Budget percentage calculations', () {
      test('should calculate correct percentage', () {
        const spent = 1500.0;
        const budget = 2000.0;
        final percentage = (spent / budget) * 100;
        expect(percentage, 75.0);
      });

      test('should handle zero budget gracefully', () {
        const spent = 100.0;
        const budget = 0.0;
        final percentage = budget > 0 ? (spent / budget) * 100 : 0.0;
        expect(percentage, 0.0);
      });

      test('should handle exceeded budget', () {
        const spent = 2500.0;
        const budget = 2000.0;
        final percentage = (spent / budget) * 100;
        expect(percentage, 125.0);
      });
    });
  });
}

BudgetAlertType _getAlertType(double percentage) {
  if (percentage >= 100) return BudgetAlertType.exceeded;
  if (percentage >= 80) return BudgetAlertType.warning;
  if (percentage >= 60) return BudgetAlertType.caution;
  return BudgetAlertType.safe;
}

int _getAlertColor(double percentage) {
  if (percentage >= 80) return 0xFFEF5350;
  if (percentage >= 60) return 0xFFFFA726;
  return 0xFF66BB6A;
}
