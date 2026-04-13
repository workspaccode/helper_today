part of 'invoice_generator_cubit.dart';

class InvoiceGeneratorState {
  final bool isLoading;
  final String? successMessage;
  final String? error;

  const InvoiceGeneratorState({
    this.isLoading = false,
    this.successMessage,
    this.error,
  });

  InvoiceGeneratorState copyWith({
    bool? isLoading,
    String? successMessage,
    String? error,
  }) {
    return InvoiceGeneratorState(
      isLoading: isLoading ?? this.isLoading,
      successMessage: successMessage,
      error: error,
    );
  }
}
