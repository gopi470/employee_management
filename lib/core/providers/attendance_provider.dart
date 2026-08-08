import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/attendance_model.dart';
import '../repositories/attendance_repository.dart';
import 'repository_providers.dart';
import 'auth_provider.dart';

class AttendanceProviderState {
  final bool isCheckedIn;
  final String checkInTime;
  final String checkOutTime;
  final String workingHours;
  final List<AttendanceRecord> history;
  final bool isLoading;
  final String? error;

  const AttendanceProviderState({
    this.isCheckedIn = false,
    this.checkInTime = '--:--',
    this.checkOutTime = '--:--',
    this.workingHours = '0h 0m',
    this.history = const [],
    this.isLoading = false,
    this.error,
  });

  AttendanceProviderState copyWith({
    bool? isCheckedIn,
    String? checkInTime,
    String? checkOutTime,
    String? workingHours,
    List<AttendanceRecord>? history,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return AttendanceProviderState(
      isCheckedIn: isCheckedIn ?? this.isCheckedIn,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      workingHours: workingHours ?? this.workingHours,
      history: history ?? this.history,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class AttendanceNotifier extends StateNotifier<AttendanceProviderState> {
  final AttendanceRepository _repo;
  final String _employeeId;

  AttendanceNotifier(this._repo, this._employeeId)
      : super(const AttendanceProviderState()) {
    _loadStatus();
  }

  Future<void> _loadStatus() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final status = await _repo.getStatus(_employeeId);
      state = state.copyWith(
        isCheckedIn: status.isCheckedIn,
        checkInTime: status.checkInTime,
        checkOutTime: status.checkOutTime,
        workingHours: status.workingHours,
        history: status.history,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleCheckIn({String? location}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final AttendanceStatus status;
      if (state.isCheckedIn) {
        status = await _repo.checkOut(_employeeId, location: location);
      } else {
        status = await _repo.checkIn(_employeeId, location: location);
      }
      state = state.copyWith(
        isCheckedIn: status.isCheckedIn,
        checkInTime: status.checkInTime,
        checkOutTime: status.checkOutTime,
        workingHours: status.workingHours,
        history: status.history,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> refresh() => _loadStatus();

  void clearError() => state = state.copyWith(clearError: true);
}

final attendanceProvider =
    StateNotifierProvider<AttendanceNotifier, AttendanceProviderState>((ref) {
  final repo = ref.watch(attendanceRepositoryProvider);
  final authState = ref.watch(authProvider);
  final employeeId = authState.currentUser?.id ?? 'EMP001';
  return AttendanceNotifier(repo, employeeId);
});
