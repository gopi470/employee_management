import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/dummy_data/mock_data.dart';

class AttendanceState {
  final bool isCheckedIn;
  final String checkInTime;
  final String checkOutTime;
  final String workingHours;
  final List<Map<String, dynamic>> history;

  const AttendanceState({
    this.isCheckedIn = true,
    this.checkInTime = '07:45 AM',
    this.checkOutTime = '--:--',
    this.workingHours = '04h 57m',
    this.history = MockData.attendanceHistory,
  });

  AttendanceState copyWith({
    bool? isCheckedIn,
    String? checkInTime,
    String? checkOutTime,
    String? workingHours,
    List<Map<String, dynamic>>? history,
  }) {
    return AttendanceState(
      isCheckedIn: isCheckedIn ?? this.isCheckedIn,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      workingHours: workingHours ?? this.workingHours,
      history: history ?? this.history,
    );
  }
}

class AttendanceNotifier extends StateNotifier<AttendanceState> {
  AttendanceNotifier() : super(const AttendanceState());

  void toggleCheckIn() {
    if (state.isCheckedIn) {
      // Perform Check-Out
      final updatedHistory = List<Map<String, dynamic>>.from(state.history);
      updatedHistory.insert(0, {
        'date': '2026-08-08',
        'checkIn': state.checkInTime,
        'checkOut': '04:30 PM',
        'status': 'Present',
        'hours': '8h 45m',
      });
      state = state.copyWith(
        isCheckedIn: false,
        checkOutTime: '04:30 PM',
        history: updatedHistory,
      );
    } else {
      // Perform Check-In
      state = state.copyWith(
        isCheckedIn: true,
        checkInTime: '08:00 AM',
        checkOutTime: '--:--',
      );
    }
  }
}

final attendanceProvider = StateNotifierProvider<AttendanceNotifier, AttendanceState>((ref) {
  return AttendanceNotifier();
});
