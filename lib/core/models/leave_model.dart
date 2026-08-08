class LeaveRequest {
  final String id;
  final String type;
  final String fromDate;
  final String toDate;
  final int days;
  final String reason;
  final String status;
  final String appliedDate;

  const LeaveRequest({
    required this.id,
    required this.type,
    required this.fromDate,
    required this.toDate,
    required this.days,
    required this.reason,
    required this.status,
    required this.appliedDate,
  });

  factory LeaveRequest.fromJson(Map<String, dynamic> json) {
    return LeaveRequest(
      id: json['id'] as String,
      type: json['type'] as String,
      fromDate: json['fromDate'] as String,
      toDate: json['toDate'] as String,
      days: json['days'] as int,
      reason: json['reason'] as String,
      status: json['status'] as String,
      appliedDate: json['appliedDate'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'fromDate': fromDate,
    'toDate': toDate,
    'days': days,
    'reason': reason,
    'status': status,
    'appliedDate': appliedDate,
  };

  LeaveRequest copyWith({
    String? id,
    String? type,
    String? fromDate,
    String? toDate,
    int? days,
    String? reason,
    String? status,
    String? appliedDate,
  }) {
    return LeaveRequest(
      id: id ?? this.id,
      type: type ?? this.type,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      days: days ?? this.days,
      reason: reason ?? this.reason,
      status: status ?? this.status,
      appliedDate: appliedDate ?? this.appliedDate,
    );
  }
}

class LeaveApplyRequest {
  final String employeeId;
  final String type;
  final String fromDate;
  final String toDate;
  final int days;
  final String reason;

  const LeaveApplyRequest({
    required this.employeeId,
    required this.type,
    required this.fromDate,
    required this.toDate,
    required this.days,
    required this.reason,
  });

  Map<String, dynamic> toJson() => {
    'employeeId': employeeId,
    'type': type,
    'fromDate': fromDate,
    'toDate': toDate,
    'days': days,
    'reason': reason,
  };
}
