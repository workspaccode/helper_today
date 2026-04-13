import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:drift/drift.dart';
import 'package:helper_today/database/daos/family_transfers_dao.dart';
import 'package:helper_today/database/app_database.dart';

part 'family_transfers_state.dart';

class FamilyTransfersCubit extends Cubit<FamilyTransfersState> {
  final FamilyTransfersDao _dao;

  FamilyTransfersCubit(this._dao) : super(const FamilyTransfersState());

  Future<void> loadTransfers() async {
    emit(state.copyWith(isLoading: true));

    try {
      final transfers = await _dao.getAll();
      final totalSar = await _dao.getTotalAllTime(currency: 'SAR');
      final totalEgp = await _dao.getTotalAllTime(currency: 'EGP');
      final totalUsd = await _dao.getTotalAllTime(currency: 'USD');

      emit(state.copyWith(
        isLoading: false,
        transfers: transfers,
        totalSar: totalSar,
        totalEgp: totalEgp,
        totalUsd: totalUsd,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> loadByYear(int year) async {
    emit(state.copyWith(isLoading: true, selectedYear: year));

    try {
      final transfers = await _dao.getByYear(year);
      final total = await _dao.getTotalByYear(year, currency: 'SAR');

      emit(state.copyWith(
        isLoading: false,
        transfers: transfers,
        yearlyTotal: total,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> addTransfer({
    required String recipientName,
    required String relationship,
    required double amount,
    required String currency,
    required DateTime transferDate,
    String? notes,
  }) async {
    emit(state.copyWith(isLoading: true));

    try {
      await _dao.insert(FamilyTransfersTableCompanion(
        recipientName: Value(recipientName),
        relationship: Value(relationship),
        amount: Value(amount),
        currency: Value(currency),
        transferDate: Value(transferDate),
        notes: Value(notes),
      ));

      await loadTransfers();
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> deleteTransfer(int id) async {
    emit(state.copyWith(isLoading: true));

    try {
      await _dao.deleteEntry(id);
      await loadTransfers();
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
