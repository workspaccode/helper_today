import 'package:helper_today/core/constants/app_constants.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/sms_tracker/domain/entities/sms_record_entity.dart';
import 'package:injectable/injectable.dart';

class LinkSuggestion {
  const LinkSuggestion({
    required this.orderId,
    required this.smsId,
    required this.confidence,
  });
  final int orderId;
  final int smsId;
  final double confidence;

  bool get shouldAutoLink =>
      confidence >= AppConstants.smsLinkConfidenceThreshold;
}

@injectable
class OrderLinkingService {
  /// Find best matching order for an SMS record.
  LinkSuggestion? findBestMatch({
    required SmsRecordEntity sms,
    required List<OrderEntity> openOrders,
  }) {
    if (sms.amount == null) return null;

    LinkSuggestion? best;
    var bestConfidence = 0.0;

    for (final order in openOrders) {
      if (order.status != OrderStatus.pending) continue;

      var confidence = 0.0;

      // Amount match (most important: 60 points)
      final diff = (order.amount - sms.amount!).abs();
      if (diff <= AppConstants.smsAmountTolerance) {
        confidence += 0.60;
      } else if (diff <= order.amount * 0.01) {
        confidence += 0.40;
      } else {
        continue;
      }

      // Currency match (20 points)
      if (order.currency == sms.currency) confidence += 0.20;

      // Reference number match (15 points)
      if (sms.referenceNumber != null && sms.referenceNumber!.isNotEmpty) {
        confidence += 0.15;
      }

      // Due date proximity (5 points: within 7 days of SMS)
      final daysDiff = order.dueDate.difference(sms.receivedAt).inDays.abs();
      if (daysDiff <= 7) confidence += 0.05;

      if (confidence > bestConfidence) {
        bestConfidence = confidence;
        best = LinkSuggestion(
          orderId: order.id,
          smsId: sms.id,
          confidence: confidence,
        );
      }
    }

    return best;
  }
}
