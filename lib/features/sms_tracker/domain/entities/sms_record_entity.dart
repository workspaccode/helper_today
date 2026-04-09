import 'package:equatable/equatable.dart';

class SmsRecordEntity extends Equatable {
  const SmsRecordEntity({
    required this.id,
    required this.sender,
    required this.body,
    required this.receivedAt,
    required this.rawHash,
    required this.parseStatus,
    this.amount,
    this.bankName,
    this.currency = 'SAR',
    this.referenceNumber,
    this.isLinked = false,
    this.matchedOrderId,
  });

  final int id;
  final String sender;
  final String body;
  final DateTime receivedAt;
  final String rawHash;
  final String parseStatus;
  final double? amount;
  final String? bankName;
  final String currency;
  final String? referenceNumber;
  final bool isLinked;
  final int? matchedOrderId;

  bool get hasAmount => amount != null;

  @override
  List<Object?> get props =>
      [id, sender, rawHash, amount, isLinked, matchedOrderId];
}
