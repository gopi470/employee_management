import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/auth_repository.dart';
import '../repositories/attendance_repository.dart';
import '../repositories/leave_repository.dart';
import '../repositories/driver_repository.dart';
import '../repositories/accounts_repository.dart';

/// Phase 4: swap Mock → Api implementations here.
/// No provider, UI, or business logic code needs to change.

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return MockAuthRepository();
});

final attendanceRepositoryProvider = Provider<AttendanceRepository>((ref) {
  return MockAttendanceRepository();
});

final leaveRepositoryProvider = Provider<LeaveRepository>((ref) {
  return MockLeaveRepository();
});

final driverRepositoryProvider = Provider<DriverRepository>((ref) {
  return MockDriverRepository();
});

final accountsRepositoryProvider = Provider<AccountsRepository>((ref) {
  return MockAccountsRepository();
});
