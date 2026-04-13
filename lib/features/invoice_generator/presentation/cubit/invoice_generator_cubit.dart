import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/invoices/data/services/invoice_pdf_service.dart';

part 'invoice_generator_state.dart';

class InvoiceGeneratorCubit extends Cubit<InvoiceGeneratorState> {
  final InvoicePdfService _pdfService;

  InvoiceGeneratorCubit(this._pdfService)
      : super(const InvoiceGeneratorState());

  void clearMessage() {
    emit(state.copyWith(successMessage: null, error: null));
  }

  void setSuccess(String message) {
    emit(state.copyWith(successMessage: message));
  }

  void setError(String error) {
    emit(state.copyWith(error: error));
  }
}
