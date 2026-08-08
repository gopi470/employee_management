import '../models/attendance_model.dart';
import '../../shared/dummy_data/mock_data.dart';

/// Contract for all attendance operations.
abstract class AttendanceRepository {
  Future<AttendanceStatus> getStatus(String employeeId);
  Future<AttendanceStatus> checkIn(String employeeId, {String? location});
  Future<AttendanceStatus> checkOut(String employeeId, {String? location});
  Future<List<AttendanceRecord>> getHistory(String employeeId, {int page = 1});
}

/// Mock implementation — simulates network latency using [MockData].
/// Phase 4: replace with [ApiAttendanceRepository].
class MockAttendanceRepository implements AttendanceRepository {
  @override
  Future<AttendanceStatus> getStatus(String employeeId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final history = MockData.attendanceHistory
        .map((e) => AttendanceRecord.fromJson(e))
        .toList();
    return AttendanceStatus(
      isCheckedIn: false,
      checkInTime: '--:--',
      checkOutTime: '--:--',
      workingHours: '0h 0m',
      history: history,
    );
  }

  @override
  Future<AttendanceStatus> checkIn(String employeeId, {String? location}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final now = _currentTime();
    final history = MockData.attendanceHistory
        .map((e) => AttendanceRecord.fromJson(e))
        .toList();
    return AttendanceStatus(
      isCheckedIn: true,
      checkInTime: now,
      checkOutTime: '--:--',
      workingHours: '0h 0m',
      history: history,
    );
  }

  @override
  Future<AttendanceStatus> checkOut(String employeeId, {String? location}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final now = _currentTime();
    final history = MockData.attendanceHistory
        .map((e) => AttendanceRecord.fromJson(e))
        .toList();
    return AttendanceStatus(
      isCheckedIn: false,
      checkInTime: '08:30 AM',
      checkOutTime: now,
      workingHours: '8h 45m',
      history: history,
    );
  }

  @override
  Future<List<AttendanceRecord>> getHistory(String employeeId, {int page = 1}) async {
    await Future.delayed(const Duration(milliseconds: 350));
    return MockData.attendanceHistory
        .map((e) => AttendanceRecord.fromJson(e))
        .toList();
  }

  String _currentTime() {
    final now = DateTime.now();
    final h = now.hour > 12 ? now.hour - 12 : (now.hour == 0 ? 12 : now.hour);
    final m = now.minute.toString().padLeft(2, '0');
    final ampm = now.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $ampm';
  }
}
