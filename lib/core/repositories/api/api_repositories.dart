import '../../models/user_model.dart';
import '../../models/attendance_model.dart';
import '../../models/leave_model.dart';
import '../../models/driver_model.dart';
import '../../models/payroll_model.dart';
import '../../network/api_client.dart';
import '../../network/api_endpoints.dart';
import '../auth_repository.dart';
import '../attendance_repository.dart';
import '../leave_repository.dart';
import '../driver_repository.dart';
import '../accounts_repository.dart';

class ApiAuthRepository implements AuthRepository {
  final ApiClient _client = ApiClient.instance;

  @override
  Future<UserModel> login(String employeeId, String password, String role) async {
    final response = await _client.post(ApiEndpoints.login, data: {
      'employeeId': employeeId,
      'password': password,
      'role': role,
    });
    return UserModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> logout() async {
    await _client.post(ApiEndpoints.logout);
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final response = await _client.get(ApiEndpoints.me);
    if (response.data == null) return null;
    return UserModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<bool> isAuthenticated() async {
    try {
      final user = await getCurrentUser();
      return user != null;
    } catch (_) {
      return false;
    }
  }
}

class ApiAttendanceRepository implements AttendanceRepository {
  final ApiClient _client = ApiClient.instance;

  @override
  Future<AttendanceStatus> getStatus(String employeeId) async {
    final response = await _client.get(ApiEndpoints.attendanceSummary, queryParameters: {'employeeId': employeeId});
    return AttendanceStatus.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<AttendanceStatus> checkIn(String employeeId, {String? location}) async {
    final response = await _client.post(ApiEndpoints.checkIn, data: {'employeeId': employeeId, 'location': location});
    return AttendanceStatus.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<AttendanceStatus> checkOut(String employeeId, {String? location}) async {
    final response = await _client.post(ApiEndpoints.checkOut, data: {'employeeId': employeeId, 'location': location});
    return AttendanceStatus.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<List<AttendanceRecord>> getHistory(String employeeId, {int page = 1}) async {
    final response = await _client.get(ApiEndpoints.attendanceHistory, queryParameters: {'employeeId': employeeId, 'page': page});
    final list = response.data as List<dynamic>;
    return list.map((e) => AttendanceRecord.fromJson(e as Map<String, dynamic>)).toList();
  }
}

class ApiLeaveRepository implements LeaveRepository {
  final ApiClient _client = ApiClient.instance;

  @override
  Future<List<LeaveRequest>> getLeaveRequests(String employeeId) async {
    final response = await _client.get(ApiEndpoints.leaveRequests, queryParameters: {'employeeId': employeeId});
    final list = response.data as List<dynamic>;
    return list.map((e) => LeaveRequest.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<LeaveRequest> applyLeave(LeaveApplyRequest request) async {
    final response = await _client.post(ApiEndpoints.leaveApply, data: request.toJson());
    return LeaveRequest.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> updateLeaveStatus(String id, String status) async {
    await _client.put(ApiEndpoints.leaveById(id), data: {'status': status});
  }
}

class ApiDriverRepository implements DriverRepository {
  final ApiClient _client = ApiClient.instance;

  @override
  Future<List<DriverTrip>> getAssignedTrips(String driverId) async {
    final response = await _client.get(ApiEndpoints.assignedTrips, queryParameters: {'driverId': driverId});
    final list = response.data as List<dynamic>;
    return list.map((e) => DriverTrip.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<void> updateTripStatus(String tripId, String status) async {
    await _client.put(ApiEndpoints.tripUpdateStatus(tripId), data: {'status': status});
  }

  @override
  Future<List<FuelClaim>> getFuelClaims(String driverId) async {
    final response = await _client.get(ApiEndpoints.fuelClaims, queryParameters: {'driverId': driverId});
    final list = response.data as List<dynamic>;
    return list.map((e) => FuelClaim.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<FuelClaim> submitFuelClaim({
    required String driverId,
    required String vehicle,
    required String amount,
    required String liters,
    required String station,
  }) async {
    final response = await _client.post(ApiEndpoints.fuelClaimSubmit, data: {
      'driverId': driverId,
      'vehicle': vehicle,
      'amount': amount,
      'liters': liters,
      'station': station,
    });
    return FuelClaim.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<Map<String, bool>> getInspectionChecklist() async {
    final response = await _client.get(ApiEndpoints.vehicleInspection);
    final map = response.data as Map<String, dynamic>;
    return map.map((k, v) => MapEntry(k, v as bool));
  }

  @override
  Future<void> submitInspection(Map<String, bool> checklist) async {
    await _client.post(ApiEndpoints.vehicleInspectionSubmit, data: checklist);
  }
}

class ApiAccountsRepository implements AccountsRepository {
  final ApiClient _client = ApiClient.instance;

  @override
  Future<List<PayrollEntry>> getPayrollList() async {
    final response = await _client.get(ApiEndpoints.payroll);
    final list = response.data as List<dynamic>;
    return list.map((e) => PayrollEntry.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<List<PayrollEntry>> processPayroll() async {
    final response = await _client.post(ApiEndpoints.payrollProcess);
    final list = response.data as List<dynamic>;
    return list.map((e) => PayrollEntry.fromJson(e as Map<String, dynamic>)).toList();
  }
}
