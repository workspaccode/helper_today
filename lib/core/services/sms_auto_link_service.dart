import 'package:drift/drift.dart';
import 'package:helper_today/core/constants/app_constants.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/daos/orders_dao.dart';
import 'package:helper_today/database/daos/sms_dao.dart';
import 'package:injectable/injectable.dart';

enum LinkConfidence { high, medium, low }

class AutoLinkMatch {
  final int smsId;
  final int orderId;
  final double confidence;
  final LinkConfidence confidenceLevel;
  final String matchReason;
  final double amountDifference;
  final int daysDifference;

  const AutoLinkMatch({
    required this.smsId,
    required this.orderId,
    required this.confidence,
    required this.confidenceLevel,
    required this.matchReason,
    required this.amountDifference,
    required this.daysDifference,
  });

  bool get isHighConfidence => confidenceLevel == LinkConfidence.high;
  bool get isMediumConfidence => confidenceLevel == LinkConfidence.medium;
}

class AutoLinkResult {
  final List<AutoLinkMatch> matches;
  final int totalSmsProcessed;
  final int totalOrdersChecked;
  final Duration processingTime;

  const AutoLinkResult({
    required this.matches,
    required this.totalSmsProcessed,
    required this.totalOrdersChecked,
    required this.processingTime,
  });

  int get highConfidenceCount =>
      matches.where((m) => m.isHighConfidence).length;
  int get mediumConfidenceCount =>
      matches.where((m) => m.isMediumConfidence).length;

  List<AutoLinkMatch> get highConfidenceMatches =>
      matches.where((m) => m.isHighConfidence).toList();

  List<AutoLinkMatch> get mediumConfidenceMatches =>
      matches.where((m) => m.isMediumConfidence).toList();
}

@lazySingleton
class SmsAutoLinkService {
  final SmsDao _smsDao;
  final OrdersDao _ordersDao;

  SmsAutoLinkService(this._smsDao, this._ordersDao);

  Future<List<AutoLinkMatch>> findPotentialMatches({
    double amountTolerance = AppConstants.smsAmountTolerance,
    double confidenceThreshold = AppConstants.smsLinkConfidenceThreshold,
    int maxDaysDifference = 3,
  }) async {
    final stopwatch = Stopwatch()..start();

    final unlinkedSms = await _getUnlinkedSms();
    final pendingOrders = await _getPendingOrders();

    if (unlinkedSms.isEmpty || pendingOrders.isEmpty) {
      return [];
    }

    final matches = <AutoLinkMatch>[];

    for (final sms in unlinkedSms) {
      if (sms.amount == null) continue;

      AutoLinkMatch? bestMatch;

      for (final order in pendingOrders) {
        final match = _calculateMatch(
          sms: sms,
          order: order,
          amountTolerance: amountTolerance,
          maxDaysDifference: maxDaysDifference,
        );

        if (match != null &&
            (bestMatch == null || match.confidence > bestMatch.confidence)) {
          bestMatch = match;
        }
      }

      if (bestMatch != null && bestMatch.confidence >= confidenceThreshold) {
        matches.add(bestMatch);
      }
    }

    stopwatch.stop();
    return matches;
  }

  Future<AutoLinkResult> autoLinkAll({
    double amountTolerance = AppConstants.smsAmountTolerance,
    double confidenceThreshold = AppConstants.smsLinkConfidenceThreshold,
    int maxDaysDifference = 3,
    bool onlyHighConfidence = false,
  }) async {
    final stopwatch = Stopwatch()..start();

    final matches = await findPotentialMatches(
      amountTolerance: amountTolerance,
      confidenceThreshold: confidenceThreshold,
      maxDaysDifference: maxDaysDifference,
    );

    int linkedCount = 0;

    for (final match in matches) {
      if (onlyHighConfidence && !match.isHighConfidence) continue;

      await linkSmsToOrder(match.smsId, match.orderId);
      linkedCount++;
    }

    stopwatch.stop();

    return AutoLinkResult(
      matches: matches,
      totalSmsProcessed: (await _getUnlinkedSms()).length + linkedCount,
      totalOrdersChecked: (await _getPendingOrders()).length,
      processingTime: stopwatch.elapsed,
    );
  }

  Future<AutoLinkMatch?> calculateMatchForSms(int smsId) async {
    final sms = await _getSmsById(smsId);
    if (sms == null || sms.amount == null) return null;

    final pendingOrders = await _getPendingOrders();

    AutoLinkMatch? bestMatch;

    for (final order in pendingOrders) {
      final match = _calculateMatch(
        sms: sms,
        order: order,
        amountTolerance: AppConstants.smsAmountTolerance,
        maxDaysDifference: 3,
      );

      if (match != null &&
          (bestMatch == null || match.confidence > bestMatch.confidence)) {
        bestMatch = match;
      }
    }

    return bestMatch;
  }

  Future<AutoLinkMatch?> calculateMatchForOrder(int orderId) async {
    final order = await _ordersDao.getById(orderId);
    if (order == null) return null;

    final unlinkedSms = await _getUnlinkedSms();

    AutoLinkMatch? bestMatch;

    for (final sms in unlinkedSms) {
      if (sms.amount == null) continue;

      final match = _calculateMatch(
        sms: sms,
        order: order,
        amountTolerance: AppConstants.smsAmountTolerance,
        maxDaysDifference: 3,
      );

      if (match != null &&
          (bestMatch == null || match.confidence > bestMatch.confidence)) {
        bestMatch = match;
      }
    }

    return bestMatch;
  }

  Future<List<OrderRow>> getSuggestedOrdersForSms(int smsId) async {
    final match = await calculateMatchForSms(smsId);
    if (match == null) return [];

    final allOrders = await _getPendingOrders();

    final sortedOrders = allOrders.where((order) {
      if (order.amount == null) return false;
      final amountDiff = (order.amount! - match.amountDifference).abs();
      return amountDiff <= AppConstants.smsAmountTolerance;
    }).toList();

    sortedOrders.sort((a, b) {
      final aDiff = _calculateDaysDifference(
        a.dueDate,
        DateTime.now().add(Duration(days: match.daysDifference)),
      );
      final bDiff = _calculateDaysDifference(
        b.dueDate,
        DateTime.now().add(Duration(days: match.daysDifference)),
      );
      return aDiff.abs().compareTo(bDiff.abs());
    });

    return sortedOrders.take(5).toList();
  }

  Future<List<SmsRecordRow>> getSuggestedSmsForOrder(int orderId) async {
    final order = await _ordersDao.getById(orderId);
    if (order == null) return [];

    final unlinkedSms = await _getUnlinkedSms();

    final sortedSms = unlinkedSms.where((sms) {
      if (sms.amount == null) return false;
      final amountDiff = (sms.amount! - order.amount!).abs();
      return amountDiff <= AppConstants.smsAmountTolerance;
    }).toList();

    sortedSms.sort((a, b) {
      final aDiff = _calculateDaysDifference(
        a.receivedAt,
        order.dueDate,
      );
      final bDiff = _calculateDaysDifference(
        b.receivedAt,
        order.dueDate,
      );
      return aDiff.abs().compareTo(bDiff.abs());
    });

    return sortedSms.take(5).toList();
  }

  AutoLinkMatch? _calculateMatch({
    required SmsRecordRow sms,
    required OrderRow order,
    required double amountTolerance,
    required int maxDaysDifference,
  }) {
    if (sms.amount == null || order.amount == null) return null;

    final amountDiff = _calculateAmountDifference(
      sms.amount!,
      order.amount!,
    );

    if (amountDiff > amountTolerance) return null;

    final daysDiff = _calculateDaysDifference(
      sms.receivedAt,
      order.dueDate,
    );

    if (daysDiff.abs() > maxDaysDifference) return null;

    final confidence = _calculateMatchConfidence(
      sms,
      order,
      amountTolerance,
      maxDaysDifference,
    );

    if (confidence < AppConstants.smsLinkConfidenceThreshold) return null;

    final reasons = <String>[];
    if (amountDiff <= amountTolerance * 0.5) {
      reasons.add('مطابقة دقيقة للمبلغ');
    } else if (amountDiff <= amountTolerance) {
      reasons.add('مطابقة المبلغ ضمن التفاوت المسموح');
    }
    if (daysDiff == 0) {
      reasons.add('نفس تاريخ الاستحقاق');
    } else if (daysDiff.abs() == 1) {
      reasons.add('فرق يوم واحد');
    }

    final confidenceLevel = _getConfidenceLevel(confidence);

    return AutoLinkMatch(
      smsId: sms.id,
      orderId: order.id,
      confidence: confidence,
      confidenceLevel: confidenceLevel,
      matchReason: reasons.isNotEmpty ? reasons.join('، ') : 'مطابقة عامة',
      amountDifference: amountDiff,
      daysDifference: daysDiff,
    );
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

  double _calculateMatchConfidence(
    SmsRecordRow sms,
    OrderRow order,
    double amountTolerance,
    int maxDaysDifference,
  ) {
    if (sms.amount == null || order.amount == null) return 0.0;

    double confidence = 0.0;

    final amountDiff = _calculateAmountDifference(sms.amount!, order.amount!);

    if (amountDiff <= amountTolerance * 0.1) {
      confidence += 0.5;
    } else if (amountDiff <= amountTolerance * 0.5) {
      confidence += 0.4;
    } else if (amountDiff <= amountTolerance) {
      confidence += 0.3;
    } else {
      return 0.0;
    }

    final daysDiff =
        _calculateDaysDifference(sms.receivedAt, order.dueDate).abs();

    if (daysDiff == 0) {
      confidence += 0.3;
    } else if (daysDiff == 1) {
      confidence += 0.25;
    } else if (daysDiff == 2) {
      confidence += 0.15;
    } else if (daysDiff <= maxDaysDifference) {
      confidence += 0.1;
    } else {
      return 0.0;
    }

    if (sms.referenceNumber != null && sms.referenceNumber!.isNotEmpty) {
      confidence += 0.1;
    }

    if (sms.bankName != null) {
      confidence += 0.1;
    }

    return confidence.clamp(0.0, 1.0);
  }

  LinkConfidence _getConfidenceLevel(double confidence) {
    if (confidence >= 0.85) return LinkConfidence.high;
    if (confidence >= 0.75) return LinkConfidence.medium;
    return LinkConfidence.low;
  }

  Future<List<SmsRecordRow>> _getUnlinkedSms() async {
    return await _smsDao.watchUnlinked().first;
  }

  Future<List<OrderRow>> _getPendingOrders() async {
    final query = _ordersDao.select(_ordersDao.ordersTable)
      ..where((t) =>
          t.smsId.isNull() &
          (t.status.equals('pending') | t.status.equals('overdue')));
    return await query.get();
  }

  Future<SmsRecordRow?> _getSmsById(int id) async {
    final query = _smsDao.select(_smsDao.smsRecordsTable)
      ..where((t) => t.id.equals(id));
    return await query.getSingleOrNull();
  }

  Future<void> linkSmsToOrder(int smsId, int orderId) async {
    await _smsDao.markLinked(smsId, orderId);
    await _ordersDao.linkSms(orderId, smsId);
  }
}
