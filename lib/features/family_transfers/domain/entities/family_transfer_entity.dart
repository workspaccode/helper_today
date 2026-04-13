import 'package:equatable/equatable.dart';

class FamilyTransferEntity extends Equatable {
  final int id;
  final String recipientName;
  final String relationship;
  final double amount;
  final String currency;
  final double? amountInBaseCurrency;
  final DateTime transferDate;
  final String? notes;
  final String status;
  final int? smsProofId;

  const FamilyTransferEntity({
    required this.id,
    required this.recipientName,
    required this.relationship,
    required this.amount,
    required this.currency,
    this.amountInBaseCurrency,
    required this.transferDate,
    this.notes,
    required this.status,
    this.smsProofId,
  });

  @override
  List<Object?> get props => [
        id,
        recipientName,
        relationship,
        amount,
        currency,
        amountInBaseCurrency,
        transferDate,
        notes,
        status,
        smsProofId,
      ];
}
