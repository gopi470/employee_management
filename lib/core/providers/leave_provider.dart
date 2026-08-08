import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/dummy_data/mock_data.dart';

class LeaveState {
  final List<Map<String, dynamic>> leaveRequests;
  final bool isSubmitting;

  const LeaveState({
    this.leaveRequests = MockData.leaveRequests,
    this.isSubmitting = false,
  });

  LeaveState copyWith({
    List<Map<String, dynamic>>? leaveRequests,
    bool? isSubmitting,
  }) {
    return LeaveState(
      leaveRequests: leaveRequests ?? this.leaveRequests,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

class LeaveNotifier extends StateNotifier<LeaveState> {
  LeaveNotifier() : super(const LeaveState());

  void applyLeave({
    required String type,
    required String fromDate,
    required String toDate,
    required String reason,
    required int days,
  }) {
    state = state.copyWith(isSubmitting: true);
    Future.delayed(const Duration(milliseconds: 500), () {
      final newRequest = {
        'id': 'LV-2026-0${state.leaveRequests.length + 42}',
        'type': type,
        'fromDate': fromDate,
        'toDate': toDate,
        'days': days,
        'reason': reason,
        'status': 'Pending',
        'appliedDate': '2026-08-08',
      };
      state = state.copyWith(
        leaveRequests: [newRequest, ...state.leaveRequests],
        isSubmitting: false,
      );
    });
  }

  void updateLeaveStatus(String id, String status) {
    final updated = state.leaveRequests.map((req) {
      if (req['id'] == id) {
        return {...req, 'status': status};
      }
      return req;
    }).toList();
    state = state.copyWith(leaveRequests: updated);
  }
}

final leaveProvider = StateNotifierProvider<LeaveNotifier, LeaveState>((ref) {
  return LeaveNotifier();
});
