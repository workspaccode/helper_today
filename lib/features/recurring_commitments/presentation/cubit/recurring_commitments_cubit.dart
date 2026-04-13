import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/daos/recurring_commitments_dao.dart';
import 'package:helper_today/database/tables/recurring_commitments_table.dart';

part 'recurring_commitments_state.dart';

class RecurringCommitmentsCubit extends Cubit<RecurringCommitmentsState> {
  final RecurringCommitmentsDao _dao;

  RecurringCommitmentsCubit(this._dao)
      : super(const RecurringCommitmentsState());

  Future<void> loadCommitments() async {
    emit(state.copyWith(isLoading: true));

    try {
      final all = await _dao.getAll();
      final active = await _dao.getActive();
      final upcoming = await _dao.getUpcoming(days: 7);
      final monthlyTotal = await _dao.getTotalMonthlyAmount();

      emit(state.copyWith(
        isLoading: false,
        allCommitments: all,
        activeCommitments: active,
        upcomingCommitments: upcoming,
        monthlyTotal: monthlyTotal,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> addCommitment({
    required String title,
    required double amount,
    required String currency,
    required RecurrenceType recurrenceType,
    required DateTime startDate,
    String? notes,
    bool notifyBefore = true,
    int notifyDaysBefore = 2,
  }) async {
    emit(state.copyWith(isLoading: true));

    try {
      final nextDue = _dao.calculateNextDueDate(startDate, recurrenceType);

      await _dao.insert(RecurringCommitmentsTableCompanion(
        title: Value(title),
        amount: Value(amount),
        currency: Value(currency),
        recurrenceType: Value(recurrenceType),
        startDate: Value(startDate),
        nextDueDate: Value(nextDue),
        notes: Value(notes),
        notifyBefore: Value(notifyBefore),
        notifyDaysBefore: Value(notifyDaysBefore),
      ));

      await loadCommitments();
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> markAsPaid(int id) async {
    try {
      final commitment = await _dao.getById(id);
      if (commitment != null) {
        final nextDue = _dao.calculateNextDueDate(
          commitment.nextDueDate,
          commitment.recurrenceType,
        );
        await _dao.updateNextDueDate(id, nextDue);
        await loadCommitments();
      }
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> toggleStatus(int id, bool isActive) async {
    try {
      await _dao.updateStatus(id, isActive ? 'active' : 'paused');
      await loadCommitments();
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> deleteCommitment(int id) async {
    emit(state.copyWith(isLoading: true));

    try {
      await _dao.deleteEntry(id);
      await loadCommitments();
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
