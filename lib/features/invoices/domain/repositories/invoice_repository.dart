import 'package:helper_today/features/invoices/domain/entities/invoice_entity.dart';

abstract class InvoiceRepository {
  Stream<List<InvoiceEntity>> watchAll();
  Stream<List<InvoiceEntity>> watchByMonth(int year, int month);
  Future<List<InvoiceEntity>> getByMonth(int year, int month);
  Future<InvoiceEntity?> getById(int id);
  Future<InvoiceEntity?> getByOrderId(int orderId);
  Future<int> createInvoice(InvoiceEntity invoice);
  Future<void> updatePdfPath(int id, String pdfPath);
  Future<int> deleteInvoice(int id);
  Future<int> countByMonth(int year, int month);
}
