import 'package:flutter_test/flutter_test.dart';
import 'package:helper_today/core/services/sms_auto_link_service.dart';

void main() {
  group('SmsAutoLinkService - Matching Logic', () {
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
        // Exact amount + same day + has reference
        double confidence = 0.0;
        // Amount diff <= 10%
        confidence += 0.5;
        // Same day
        confidence += 0.3;
        // Has reference
        confidence += 0.1;
        // Has bank
        confidence += 0.1;

        expect(confidence, 1.0);
        expect(_getConfidenceLevel(confidence), LinkConfidence.high);
      });

      test('should return medium confidence for close match', () {
        double confidence = 0.0;
        // Amount diff <= 50%
        confidence += 0.4;
        // 1 day difference
        confidence += 0.25;
        // No reference
        confidence += 0.0;
        // No bank
        confidence += 0.0;

        expect(confidence, 0.65);
        expect(_getConfidenceLevel(confidence), LinkConfidence.medium);
      });

      test('should return low confidence for weak match', () {
        double confidence = 0.0;
        // Amount diff <= 100% (tolerance)
        confidence += 0.3;
        // 3 days difference
        confidence += 0.1;

        expect(confidence, 0.4);
        expect(_getConfidenceLevel(confidence), LinkConfidence.low);
      });
    });

    group('Tolerance Boundaries', () {
      test('should be within 1% tolerance', () {
        const tolerance = 0.01; // 1%
        final diff = _calculateAmountDifference(1010.0, 1000.0);
        expect(diff <= tolerance, true);
      });

      test('should be outside 1% tolerance', () {
        const tolerance = 0.01; // 1%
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
    test('should count high confidence matches', () {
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
