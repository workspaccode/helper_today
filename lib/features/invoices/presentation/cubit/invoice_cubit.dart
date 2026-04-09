import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/invoices/data/services/invoice_pdf_service.dart';
import 'package:helper_today/features/invoices/domain/entities/invoice_entity.dart';
import 'package:helper_today/features/invoices/domain/repositories/invoice_repository.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

sealed class InvoiceState {}
class InvoiceInitial extends InvoiceState {}
class InvoiceLoading extends InvoiceState {}
class InvoiceLoaded extends InvoiceState {
  InvoiceLoaded(this.invoices);
  final List<InvoiceEntity> invoices;
}
class InvoiceError extends InvoiceState {
  InvoiceError(this.message);
  final String message;
}
class InvoiceCreated extends InvoiceState {
  InvoiceCreated(this.invoice);
  final InvoiceEntity invoice;
}
class InvoiceGeneratingPdf extends InvoiceState {}
class InvoicePdfReady extends InvoiceState {
  InvoicePdfReady(this.pdfPath);
  final String pdfPath;
}

@injectable
class InvoiceCubit extends Cubit<InvoiceState> {
  InvoiceCubit(this._repository, this._orderRepository, this._pdfService)
      : super(InvoiceInitial());
  final InvoiceRepository _repository;
  final OrderRepository _orderRepository;
  final InvoicePdfService _pdfService;

  void watchAll() {
    emit(InvoiceLoading());
    _repository.watchAll().listen(
      (invoices) => emit(InvoiceLoaded(invoices)),
      onError: (e) => emit(InvoiceError(e.toString())),
    );
  }

  void watchByMonth(int year, int month) {
    emit(InvoiceLoading());
    _repository.watchByMonth(year, month).listen(
      (invoices) => emit(InvoiceLoaded(invoices)),
      onError: (e) => emit(InvoiceError(e.toString())),
    );
  }

  Future<void> createFromOrder(OrderEntity order, {String? smsProof}) async {
    try {
      emit(InvoiceLoading());
      final invoiceNumber = _generateInvoiceNumber();
      final invoice = InvoiceEntity(
        id: 0,
        orderId: order.id,
        invoiceNumber: invoiceNumber,
        totalAmount: order.amount,
        currency: order.currency,
        createdAt: DateTime.now(),
        order: order,
        smsProof: smsProof,
      );
      final id = await _repository.createInvoice(invoice);
      final created = invoice.copyWith(id: id);
      emit(InvoiceCreated(created));
    } catch (e) {
      emit(InvoiceError(e.toString()));
    }
  }

  Future<void> generatePdf(int invoiceId) async {
    try {
      emit(InvoiceGeneratingPdf());
      final invoice = await _repository.getById(invoiceId);
      if (invoice == null) {
        emit(InvoiceError('Invoice not found'));
        return;
      }
      final order = await _orderRepository.getById(invoice.orderId);
      final pdfPath = await _pdfService.generatePdf(invoice, order);
      await _repository.updatePdfPath(invoiceId, pdfPath);
      emit(InvoicePdfReady(pdfPath));
    } catch (e) {
      emit(InvoiceError(e.toString()));
    }
  }

  Future<void> shareInvoice(int invoiceId) async {
    try {
      final invoice = await _repository.getById(invoiceId);
      if (invoice == null) {
        emit(InvoiceError('Invoice not found'));
        return;
      }
      final order = await _orderRepository.getById(invoice.orderId);
      await _pdfService.sharePdf(invoice, order);
    } catch (e) {
      emit(InvoiceError(e.toString()));
    }
  }

  Future<void> printInvoice(int invoiceId) async {
    try {
      final invoice = await _repository.getById(invoiceId);
      if (invoice == null) {
        emit(InvoiceError('Invoice not found'));
        return;
      }
      final order = await _orderRepository.getById(invoice.orderId);
      await _pdfService.printPdf(invoice, order);
    } catch (e) {
      emit(InvoiceError(e.toString()));
    }
  }

  Future<void> deleteInvoice(int id) async {
    try {
      await _repository.deleteInvoice(id);
    } catch (e) {
      emit(InvoiceError(e.toString()));
    }
  }

  String _generateInvoiceNumber() {
    final now = DateTime.now();
    final format = DateFormat('yyyyMMddHHmmss');
    return 'INV-${format.format(now)}';
  }
}
