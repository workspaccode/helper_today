import 'package:equatable/equatable.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/sms_tracker/domain/entities/sms_record_entity.dart';

class InvoiceEntity extends Equatable {
  const InvoiceEntity({
    required this.id,
    required this.orderId,
    required this.invoiceNumber,
    required this.totalAmount,
    required this.currency,
    required this.createdAt,
    this.pdfPath,
    this.smsProof,
    this.order,
    this.smsRecord,
  });

  final int id;
  final int orderId;
  final String invoiceNumber;
  final double totalAmount;
  final String currency;
  final DateTime createdAt;
  final String? pdfPath;
  final String? smsProof;
  final OrderEntity? order;
  final SmsRecordEntity? smsRecord;

  String get formattedAmount => '$totalAmount $currency';

  InvoiceEntity copyWith({
    int? id,
    int? orderId,
    String? invoiceNumber,
    double? totalAmount,
    String? currency,
    DateTime? createdAt,
    String? pdfPath,
    String? smsProof,
    OrderEntity? order,
    SmsRecordEntity? smsRecord,
  }) =>
      InvoiceEntity(
        id: id ?? this.id,
        orderId: orderId ?? this.orderId,
        invoiceNumber: invoiceNumber ?? this.invoiceNumber,
        totalAmount: totalAmount ?? this.totalAmount,
        currency: currency ?? this.currency,
        createdAt: createdAt ?? this.createdAt,
        pdfPath: pdfPath ?? this.pdfPath,
        smsProof: smsProof ?? this.smsProof,
        order: order ?? this.order,
        smsRecord: smsRecord ?? this.smsRecord,
      );

  @override
  List<Object?> get props => [
        id,
        orderId,
        invoiceNumber,
        totalAmount,
        currency,
        createdAt,
        pdfPath,
        smsProof,
      ];
}
