import 'dart:io';

import 'package:helper_today/features/invoices/domain/entities/invoice_entity.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

@injectable
class InvoicePdfService {
  Future<String> generatePdf(InvoiceEntity invoice, OrderEntity? order) async {
    final pdf = pw.Document();
    final currencyFormat = NumberFormat.currency(
      symbol: invoice.currency == 'SAR' ? 'ر.س' : '\$',
      decimalDigits: 2,
    );
    final dateFormat = DateFormat('yyyy/MM/dd', 'ar');

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Header(
              level: 0,
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'فاتورة Invoice',
                        style: pw.TextStyle(
                          fontSize: 24,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        invoice.invoiceNumber,
                        style: const pw.TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'التاريخ: ${dateFormat.format(invoice.createdAt)}',
                        style: const pw.TextStyle(fontSize: 12),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        'حالة الدفع: ${_getStatusText(invoice)}',
                        style: const pw.TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 20),
            pw.Container(
              padding: const pw.EdgeInsets.all(16),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400),
                borderRadius: pw.BorderRadius.circular(8),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'تفاصيل الطلب',
                    style: pw.TextStyle(
                      fontSize: 16,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 12),
                  _buildDetailRow('عنوان الطلب:', order?.title ?? '-'),
                  _buildDetailRow(
                      'المبلغ:', currencyFormat.format(invoice.totalAmount)),
                  _buildDetailRow('العملة:', invoice.currency),
                  if (order != null) ...[
                    _buildDetailRow(
                        'تاريخ الاستحقاق:', dateFormat.format(order.dueDate)),
                    _buildDetailRow(
                        'الحالة:', _getOrderStatusText(order.status)),
                  ],
                ],
              ),
            ),
            if (invoice.smsProof != null) ...[
              pw.SizedBox(height: 20),
              pw.Container(
                padding: const pw.EdgeInsets.all(16),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey400),
                  borderRadius: pw.BorderRadius.circular(8),
                  color: PdfColors.grey100,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'إثبات الدفع (SMS)',
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Text(
                      invoice.smsProof!,
                      style: const pw.TextStyle(fontSize: 10),
                      maxLines: 5,
                    ),
                  ],
                ),
              ),
            ],
            pw.Spacer(),
            pw.Center(
              child: pw.Text(
                'شكراً لتعاملكم',
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.teal,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final filePath = '${dir.path}/invoices/${invoice.invoiceNumber}.pdf';
    final file = File(filePath);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(await pdf.save());

    return filePath;
  }

  Future<void> sharePdf(InvoiceEntity invoice, OrderEntity? order) async {
    final pdf = pw.Document();
    final currencyFormat = NumberFormat.currency(
      symbol: invoice.currency == 'SAR' ? 'ر.س' : '\$',
      decimalDigits: 2,
    );
    final dateFormat = DateFormat('yyyy/MM/dd', 'ar');

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Header(
              level: 0,
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'فاتورة Invoice',
                        style: pw.TextStyle(
                          fontSize: 24,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        invoice.invoiceNumber,
                        style: const pw.TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'التاريخ: ${dateFormat.format(invoice.createdAt)}',
                        style: const pw.TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 20),
            pw.Container(
              padding: const pw.EdgeInsets.all(16),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400),
                borderRadius: pw.BorderRadius.circular(8),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'تفاصيل الطلب',
                    style: pw.TextStyle(
                      fontSize: 16,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 12),
                  _buildDetailRow('عنوان الطلب:', order?.title ?? '-'),
                  _buildDetailRow(
                      'المبلغ:', currencyFormat.format(invoice.totalAmount)),
                  _buildDetailRow('العملة:', invoice.currency),
                  if (order != null) ...[
                    _buildDetailRow(
                        'تاريخ الاستحقاق:', dateFormat.format(order.dueDate)),
                  ],
                ],
              ),
            ),
            pw.Spacer(),
            pw.Center(
              child: pw.Text(
                'شكراً لتعاملكم',
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.teal,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: '${invoice.invoiceNumber}.pdf',
    );
  }

  Future<void> printPdf(InvoiceEntity invoice, OrderEntity? order) async {
    final pdf = pw.Document();
    final currencyFormat = NumberFormat.currency(
      symbol: invoice.currency == 'SAR' ? 'ر.س' : '\$',
      decimalDigits: 2,
    );
    final dateFormat = DateFormat('yyyy/MM/dd', 'ar');

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Header(
              level: 0,
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'فاتورة Invoice',
                        style: pw.TextStyle(
                          fontSize: 24,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        invoice.invoiceNumber,
                        style: const pw.TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'التاريخ: ${dateFormat.format(invoice.createdAt)}',
                        style: const pw.TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 20),
            pw.Container(
              padding: const pw.EdgeInsets.all(16),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400),
                borderRadius: pw.BorderRadius.circular(8),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'تفاصيل الطلب',
                    style: pw.TextStyle(
                      fontSize: 16,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 12),
                  _buildDetailRow('عنوان الطلب:', order?.title ?? '-'),
                  _buildDetailRow(
                      'المبلغ:', currencyFormat.format(invoice.totalAmount)),
                  _buildDetailRow('العملة:', invoice.currency),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
    );
  }

  pw.Widget _buildDetailRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: 120,
            child: pw.Text(
              label,
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.Expanded(child: pw.Text(value)),
        ],
      ),
    );
  }

  String _getStatusText(InvoiceEntity invoice) {
    if (invoice.order?.isPaid == true) return 'مدفوعة';
    if (invoice.order?.isOverdue == true) return 'متأخرة';
    return 'معلقة';
  }

  String _getOrderStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.paid:
        return 'مدفوعة';
      case OrderStatus.pending:
        return 'معلقة';
      case OrderStatus.overdue:
        return 'متأخرة';
      case OrderStatus.cancelled:
        return 'ملغاة';
    }
  }
}
