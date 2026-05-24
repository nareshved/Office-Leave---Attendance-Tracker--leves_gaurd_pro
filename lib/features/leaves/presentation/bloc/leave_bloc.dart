import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/apply_leave.dart';
import '../../domain/usecases/get_leaves.dart';
import '../../domain/usecases/get_leave_balance.dart';
import '../../domain/usecases/cancel_leave.dart';
import 'leave_event.dart';
import 'leave_state.dart';

class LeaveBloc extends Bloc<LeaveEvent, LeaveState> {
  final ApplyLeave _applyLeave;
  final GetLeaves _getLeaves;
  final GetLeaveBalance _getLeaveBalance;
  final CancelLeave _cancelLeave;

  LeaveBloc({
    required ApplyLeave applyLeave,
    required GetLeaves getLeaves,
    required GetLeaveBalance getLeaveBalance,
    required CancelLeave cancelLeave,
  })  : _applyLeave = applyLeave,
        _getLeaves = getLeaves,
        _getLeaveBalance = getLeaveBalance,
        _cancelLeave = cancelLeave,
        super(LeaveInitial()) {
    on<LoadLeaves>(_onLoadLeaves);
    on<ApplyLeaveEvent>(_onApplyLeave);
    on<LoadLeaveBalance>(_onLoadLeaveBalance);
    on<CancelLeaveEvent>(_onCancelLeave);
  }

  Future<void> _onLoadLeaves(
    LoadLeaves event,
    Emitter<LeaveState> emit,
  ) async {
    emit(LeaveLoading());
    try {
      final leaves = await _getLeaves.call(
        month: event.month,
        year: event.year,
      );
      emit(LeavesLoaded(leaves));
    } catch (e) {
      emit(LeaveError('Failed to load leaves'));
    }
  }

  Future<void> _onApplyLeave(
    ApplyLeaveEvent event,
    Emitter<LeaveState> emit,
  ) async {
    try {
      await _applyLeave.call(event.leave);
      emit(LeaveActionSuccess('Leave applied successfully'));
      add(LoadLeaves());
    } catch (e) {
      emit(LeaveError('Failed to apply leave'));
    }
  }

  Future<void> _onLoadLeaveBalance(
    LoadLeaveBalance event,
    Emitter<LeaveState> emit,
  ) async {
    try {
      final balance = await _getLeaveBalance.call();
      emit(LeaveBalanceLoaded(balance));
    } catch (e) {
      emit(LeaveError('Failed to load leave balance'));
    }
  }

  Future<void> _onCancelLeave(
    CancelLeaveEvent event,
    Emitter<LeaveState> emit,
  ) async {
    try {
      await _cancelLeave.call(event.leaveId);
      emit(LeaveActionSuccess('Leave cancelled successfully'));
      add(LoadLeaves());
    } catch (e) {
      emit(LeaveError('Failed to cancel leave'));
    }
  }
}
