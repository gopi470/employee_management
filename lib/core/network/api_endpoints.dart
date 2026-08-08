/// All REST API endpoint paths used across the LusailGSS application.
/// Phase 4: Replace [_mockBase] / [_prodBase] with real server URLs.
class ApiEndpoints {
  ApiEndpoints._();

  // ── Base URLs ──────────────────────────────────────────────────────────────
  static const String mockBase = 'https://mock.lusailgss.qa/api/v1';
  static const String prodBase = 'https://api.lusailgss.qa/api/v1';

  // ── Auth ───────────────────────────────────────────────────────────────────
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String me = '/auth/me';
  static const String refreshToken = '/auth/refresh';

  // ── Attendance ─────────────────────────────────────────────────────────────
  static const String checkIn = '/attendance/check-in';
  static const String checkOut = '/attendance/check-out';
  static const String attendanceHistory = '/attendance/history';
  static const String attendanceSummary = '/attendance/summary';

  // ── Leave ──────────────────────────────────────────────────────────────────
  static const String leaveRequests = '/leave/requests';
  static const String leaveApply = '/leave/apply';
  static String leaveById(String id) => '/leave/$id';
  static String leaveApprove(String id) => '/leave/$id/approve';
  static String leaveReject(String id) => '/leave/$id/reject';

  // ── Driver ─────────────────────────────────────────────────────────────────
  static const String assignedTrips = '/driver/trips';
  static String tripById(String id) => '/driver/trips/$id';
  static String tripUpdateStatus(String id) => '/driver/trips/$id/status';
  static const String fuelClaims = '/driver/fuel-claims';
  static const String fuelClaimSubmit = '/driver/fuel-claims/submit';
  static const String vehicleInspection = '/driver/inspection';
  static const String vehicleInspectionSubmit = '/driver/inspection/submit';

  // ── Accounts ───────────────────────────────────────────────────────────────
  static const String payroll = '/accounts/payroll';
  static const String payrollProcess = '/accounts/payroll/process';
  static const String expenses = '/accounts/expenses';
  static String expenseApprove(String id) => '/accounts/expenses/$id/approve';

  // ── HR ─────────────────────────────────────────────────────────────────────
  static const String employees = '/hr/employees';
  static String employeeById(String id) => '/hr/employees/$id';
  static const String hrLeaveQueue = '/hr/leave/pending';

  // ── Notifications ──────────────────────────────────────────────────────────
  static const String notifications = '/notifications';
  static String markRead(String id) => '/notifications/$id/read';

  // ── Profile ────────────────────────────────────────────────────────────────
  static const String profile = '/profile';
  static const String updateProfile = '/profile/update';
  static const String changePassword = '/profile/change-password';
}
