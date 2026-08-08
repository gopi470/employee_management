import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/leave_model.dart';
import '../repositories/leave_repository.dart';
import 'repository_providers.dart';
import 'auth_provider.dart';

class LeaveProviderState {
  final List<LeaveRequest> requests;
  final bool isLoading;
  final String? error;
  final String? successMessage;

  const LeaveProviderState({
    this.requests = const [],
    this.isLoading = false,
    this.error,
    this.successMessage,
  });

  LeaveProviderState copyWith({
    List<LeaveRequest>? requests,
    bool? isLoading,
    String? error,
    String? successMessage,
    bool clearError = false,
    bool clearSuccess = false,
  }) {
    return LeaveProviderState(
      requests: requests ?? this.requests,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      successMessage: clearSuccess ? null : (successMessage ?? this.successMessage),
    );
  }
}

class LeaveNotifier extends StateNotifier<LeaveProviderState> {
  final LeaveRepository _repo;
  final String _employeeId;

  LeaveNotifier(this._repo, this._employeeId)
      : super(const LeaveProviderState()) {
    _loadRequests();
  }

  Future<void> _loadRequests() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final requests = await _repo.getLeaveRequests(_employeeId);
      state = state.copyWith(requests: requests, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> applyLeave({
    required String type,
    required String fromDate,
    required String toDate,
    required int days,
    required String reason,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true, clearSuccess: true);
    try {
      final newLeave = await _repo.applyLeave(
        LeaveApplyRequest(
          employeeId: _employeeId,
          type: type,
          fromDate: fromDate,
          toDate: toDate,
          days: days,
          reason: reason,
        ),
      );
      state = state.copyWith(
        requests: [newLeave, ...state.requests],
        isLoading: false,
        successMessage: 'Leave request ${newLeave.id} submitted successfully.',
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateLeaveStatus(String id, String status) async {
    try {
      await _repo.updateLeaveStatus(id, status);
      state = state.copyWith(
        requests: state.requests
            .map((r) => r.id == id ? r.copyWith(status: status) : r)
            .toList(),
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> refresh() => _loadRequests();

  void clearError() => state = state.copyWith(clearError: true);
  void clearSuccess() => state = state.copyWith(clearSuccess: true);
}

final leaveProvider =
    StateNotifierProvider<LeaveNotifier, LeaveProviderState>((ref) {
  final repo = ref.watch(leaveRepositoryProvider);
  final authState = ref.watch(authProvider);
  final employeeId = authState.currentUser?.id ?? 'EMP001';
  return LeaveNotifier(repo, employeeId);
});
