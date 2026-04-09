import 'package:equatable/equatable.dart';

enum ParseStatus { success, partial, failed }

class ParsedSms extends Equatable {
  const ParsedSms({
    required this.sender,
    required this.body,
    required this.receivedAt,
    this.bankName,
    this.amount,
    this.currency = 'SAR',
    this.referenceNumber,
    this.transactionType,
    this.merchantName,
    this.balance,
    this.parseStatus = ParseStatus.failed,
    this.confidence = 0.0,
    this.rawHash,
  });

  final String sender;
  final String body;
  final DateTime receivedAt;
  final String? bankName;
  final double? amount;
  final String currency;
  final String? referenceNumber;
  final String? transactionType;
  final String? merchantName;
  final double? balance;
  final ParseStatus parseStatus;
  final double confidence;
  final String? rawHash;

  bool get isValid => parseStatus != ParseStatus.failed && amount != null;

  @override
  List<Object?> get props => [
        sender,
        body,
        receivedAt,
        bankName,
        amount,
        currency,
        referenceNumber,
        parseStatus,
        confidence,
      ];
}
