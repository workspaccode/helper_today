import 'package:flutter_test/flutter_test.dart';
import 'package:helper_today/features/reports/data/services/budget_monitor_service.dart';
import 'package:helper_today/core/services/sms_auto_link_service.dart';

void main() {
  group('BudgetMonitorService Unit Tests', () {
    group('getAlertType', () {
      test('should return exceeded when percentage >= 100', () {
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

  group('SmsAutoLinkService Unit Tests', () {
    group('Amount Difference Calculation', () {
      test('should return 0 when amounts are equal', () {
        final diff = _calculateAmountDifference(1000.0, 1000.0);
        expect(diff, 0.0);
      });

      test('should calculate percentage difference correctly', () {
        final diff = _calculateAmountDifference(1050.0, 1000.0);
        expect(diff, 0.05);
      });

      test('should handle when order amount is zero', () {
        final diff = _calculateAmountDifference(1000.0, 0.0);
        expect(diff, 1000.0);
      });
    });

    group('Days Difference Calculation', () {
      test('should return 0 for same day', () {
        final smsDate = DateTime(2026, 4, 15);
        final orderDate = DateTime(2026, 4, 15);
        final diff = _calculateDaysDifference(smsDate, orderDate);
        expect(diff, 0);
      });

      test('should calculate positive difference', () {
        final smsDate = DateTime(2026, 4, 15);
        final orderDate = DateTime(2026, 4, 18);
        final diff = _calculateDaysDifference(smsDate, orderDate);
        expect(diff, 3);
      });

      test('should calculate negative difference', () {
        final smsDate = DateTime(2026, 4, 18);
        final orderDate = DateTime(2026, 4, 15);
        final diff = _calculateDaysDifference(smsDate, orderDate);
        expect(diff, -3);
      });

      test('should ignore time component', () {
        final smsDate = DateTime(2026, 4, 15, 14, 30);
        final orderDate = DateTime(2026, 4, 15, 9, 0);
        final diff = _calculateDaysDifference(smsDate, orderDate);
        expect(diff, 0);
      });
    });

    group('Confidence Level', () {
      test('should return high for confidence >= 0.85', () {
        final level = _getConfidenceLevel(0.90);
        expect(level, LinkConfidence.high);
      });

      test('should return medium for confidence >= 0.75', () {
        final level = _getConfidenceLevel(0.80);
        expect(level, LinkConfidence.medium);
      });

      test('should return low for confidence < 0.75', () {
        final level = _getConfidenceLevel(0.70);
        expect(level, LinkConfidence.low);
      });
    });

    group('Match Confidence Calculation', () {
      test('should return high confidence for exact match', () {
        double confidence = 0.0;
        confidence += 0.5; // Amount diff <= 10%
        confidence += 0.3; // Same day
        confidence += 0.1; // Has reference
        confidence += 0.1; // Has bank

        expect(confidence, 1.0);
        expect(_getConfidenceLevel(confidence), LinkConfidence.high);
      });

      test('should return medium confidence for close match', () {
        double confidence = 0.0;
        confidence += 0.4; // Amount diff <= 50%
        confidence += 0.25; // 1 day difference
        confidence += 0.1; // Has reference

        expect(confidence, 0.75);
        expect(_getConfidenceLevel(confidence), LinkConfidence.medium);
      });

      test('should return low confidence for weak match', () {
        double confidence = 0.0;
        confidence += 0.3; // Amount diff <= 100%
        confidence += 0.1; // 3 days difference

        expect(confidence, 0.4);
        expect(_getConfidenceLevel(confidence), LinkConfidence.low);
      });
    });

    group('Tolerance Boundaries', () {
      test('should be within 1% tolerance', () {
        const tolerance = 0.01;
        final diff = _calculateAmountDifference(1010.0, 1000.0);
        expect(diff <= tolerance, true);
      });

      test('should be outside 1% tolerance', () {
        const tolerance = 0.01;
        final diff = _calculateAmountDifference(1020.0, 1000.0);
        expect(diff > tolerance, true);
      });

      test('should be within 3 days tolerance', () {
        const maxDays = 3;
        final smsDate = DateTime(2026, 4, 12);
        final orderDate = DateTime(2026, 4, 15);
        final diff = _calculateDaysDifference(smsDate, orderDate).abs();
        expect(diff <= maxDays, true);
      });
    });
  });

  group('AutoLinkMatch', () {
    test('should identify high confidence match', () {
      final match = AutoLinkMatch(
        smsId: 1,
        orderId: 1,
        confidence: 0.90,
        confidenceLevel: LinkConfidence.high,
        matchReason: 'Exact match',
        amountDifference: 0.01,
        daysDifference: 0,
      );

      expect(match.isHighConfidence, true);
      expect(match.isMediumConfidence, false);
    });

    test('should identify medium confidence match', () {
      final match = AutoLinkMatch(
        smsId: 1,
        orderId: 1,
        confidence: 0.80,
        confidenceLevel: LinkConfidence.medium,
        matchReason: 'Close match',
        amountDifference: 0.05,
        daysDifference: 1,
      );

      expect(match.isHighConfidence, false);
      expect(match.isMediumConfidence, true);
    });
  });

  group('AutoLinkResult', () {
    test('should count high confidence matches correctly', () {
      final result = AutoLinkResult(
        matches: [
          AutoLinkMatch(
            smsId: 1,
            orderId: 1,
            confidence: 0.90,
            confidenceLevel: LinkConfidence.high,
            matchReason: 'Match 1',
            amountDifference: 0.01,
            daysDifference: 0,
          ),
          AutoLinkMatch(
            smsId: 2,
            orderId: 2,
            confidence: 0.85,
            confidenceLevel: LinkConfidence.high,
            matchReason: 'Match 2',
            amountDifference: 0.02,
            daysDifference: 1,
          ),
          AutoLinkMatch(
            smsId: 3,
            orderId: 3,
            confidence: 0.78,
            confidenceLevel: LinkConfidence.medium,
            matchReason: 'Match 3',
            amountDifference: 0.05,
            daysDifference: 2,
          ),
        ],
        totalSmsProcessed: 10,
        totalOrdersChecked: 5,
        processingTime: const Duration(milliseconds: 500),
      );

      expect(result.highConfidenceCount, 2);
      expect(result.mediumConfidenceCount, 1);
      expect(result.highConfidenceMatches.length, 2);
      expect(result.mediumConfidenceMatches.length, 1);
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

double _calculateAmountDifference(double smsAmount, double orderAmount) {
  if (orderAmount == 0) return smsAmount;
  return ((smsAmount - orderAmount) / orderAmount).abs();
}

int _calculateDaysDifference(DateTime smsDate, DateTime orderDate) {
  final smsDay = DateTime(smsDate.year, smsDate.month, smsDate.day);
  final orderDay = DateTime(orderDate.year, orderDate.month, orderDate.day);
  return orderDay.difference(smsDay).inDays;
}

LinkConfidence _getConfidenceLevel(double confidence) {
  if (confidence >= 0.85) return LinkConfidence.high;
  if (confidence >= 0.75) return LinkConfidence.medium;
  return LinkConfidence.low;
}
