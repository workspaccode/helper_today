import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/daos/invoices_dao.dart';
import 'package:helper_today/features/invoices/domain/entities/invoice_entity.dart';
import 'package:helper_today/features/invoices/domain/repositories/invoice_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: InvoiceRepository)
class InvoiceRepositoryImpl implements InvoiceRepository {
  const InvoiceRepositoryImpl(this._invoicesDao);
  final InvoicesDao _invoicesDao;

  @override
  Stream<List<InvoiceEntity>> watchAll() =>
      _invoicesDao.watchAll().map((rows) => rows.map(_fromRow).toList());

  @override
  Stream<List<InvoiceEntity>> watchByMonth(int year, int month) =>
      _invoicesDao.watchByMonth(year, month).map((rows) => rows.map(_fromRow).toList());

  @override
  Future<List<InvoiceEntity>> getByMonth(int year, int month) async {
    final rows = await _invoicesDao.getByMonth(year, month);
    return rows.map(_fromRow).toList();
  }

  @override
  Future<InvoiceEntity?> getById(int id) async {
    final row = await _invoicesDao.getById(id);
    return row != null ? _fromRow(row) : null;
  }

  @override
  Future<InvoiceEntity?> getByOrderId(int orderId) async {
    final row = await _invoicesDao.getByOrderId(orderId);
    return row != null ? _fromRow(row) : null;
  }

  @override
  Future<int> createInvoice(InvoiceEntity invoice) =>
      _invoicesDao.insert(InvoicesTableCompanion.insert(
        orderId: invoice.orderId,
        totalAmount: invoice.totalAmount,
        currency: Value(invoice.currency),
        invoiceNumber: invoice.invoiceNumber,
        createdAt: Value(invoice.createdAt),
        pdfPath: Value(invoice.pdfPath),
        smsProof: Value(invoice.smsProof),
      ));

  @override
  Future<void> updatePdfPath(int id, String pdfPath) async {
    final existing = await _invoicesDao.getById(id);
    if (existing != null) {
      await _invoicesDao.updateInvoice(InvoicesTableCompanion(
        id: Value(id),
        orderId: Value(existing.orderId),
        totalAmount: Value(existing.totalAmount),
        currency: Value(existing.currency),
        invoiceNumber: Value(existing.invoiceNumber),
        createdAt: Value(existing.createdAt),
        pdfPath: Value(pdfPath),
        smsProof: Value(existing.smsProof),
      ));
    }
  }

  @override
  Future<int> deleteInvoice(int id) => _invoicesDao.deleteById(id);

  @override
  Future<int> countByMonth(int year, int month) =>
      _invoicesDao.countByMonth(year, month);

  InvoiceEntity _fromRow(InvoiceRow row) => InvoiceEntity(
        id: row.id,
        orderId: row.orderId,
        invoiceNumber: row.invoiceNumber,
        totalAmount: row.totalAmount,
        currency: row.currency,
        createdAt: row.createdAt,
        pdfPath: row.pdfPath,
        smsProof: row.smsProof,
      );
}
