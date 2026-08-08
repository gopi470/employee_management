import '../models/leave_model.dart';
import '../../shared/dummy_data/mock_data.dart';

/// Contract for all leave management operations.
abstract class LeaveRepository {
  Future<List<LeaveRequest>> getLeaveRequests(String employeeId);
  Future<LeaveRequest> applyLeave(LeaveApplyRequest request);
  Future<void> updateLeaveStatus(String id, String status);
}

/// Mock implementation — simulates network latency using [MockData].
/// Phase 4: replace with [ApiLeaveRepository].
class MockLeaveRepository implements LeaveRepository {
  // In-memory store that simulates server-side mutations
  List<LeaveRequest> _requests = MockData.leaveRequests
      .map((e) => LeaveRequest.fromJson(e))
      .toList();

  @override
  Future<List<LeaveRequest>> getLeaveRequests(String employeeId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_requests);
  }

  @override
  Future<LeaveRequest> applyLeave(LeaveApplyRequest request) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final newLeave = LeaveRequest(
      id: 'LV-2026-0${_requests.length + 42}',
      type: request.type,
      fromDate: request.fromDate,
      toDate: request.toDate,
      days: request.days,
      reason: request.reason,
      status: 'Pending',
      appliedDate: _today(),
    );
    _requests = [newLeave, ..._requests];
    return newLeave;
  }

  @override
  Future<void> updateLeaveStatus(String id, String status) async {
    await Future.delayed(const Duration(milliseconds: 350));
    _requests = _requests.map((req) {
      if (req.id == id) return req.copyWith(status: status);
      return req;
    }).toList();
  }

  String _today() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }
}
