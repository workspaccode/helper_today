import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/plans/domain/entities/user_plan_entity.dart';
import 'package:helper_today/features/plans/domain/usecases/get_active_plan.dart';
import 'package:helper_today/features/plans/domain/usecases/switch_plan.dart';
import 'package:injectable/injectable.dart';

sealed class PlanState {}
class PlanInitial extends PlanState {}
class PlanLoading extends PlanState {}
class PlanLoaded extends PlanState {
  PlanLoaded(this.plan);
  final UserPlanEntity? plan;
}
class PlanSwitching extends PlanState {}
class PlanError extends PlanState {
  PlanError(this.message);
  final String message;
}

@injectable
class PlanCubit extends Cubit<PlanState> {
  PlanCubit(this._getActivePlan, this._switchPlan) : super(PlanInitial());

  final GetActivePlan _getActivePlan;
  final SwitchPlan _switchPlan;
  StreamSubscription<UserPlanEntity?>? _subscription;

  void init() {
    _subscription?.cancel();
    _subscription = _getActivePlan.watch().listen(
      (plan) => emit(PlanLoaded(plan)),
      onError: (e) => emit(PlanError(e.toString())),
    );
  }

  Future<void> switchPlan({
    required PlanType planType,
    required double monthlyBudget,
    required String currency,
  }) async {
    emit(PlanSwitching());
    try {
      await _switchPlan(
        SwitchPlanParams(
          planType: planType,
          monthlyBudget: monthlyBudget,
          currency: currency,
        ),
      );
    } catch (e) {
      emit(PlanError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
