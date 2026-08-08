class AttendanceRecord {
  final String date;
  final String checkIn;
  final String checkOut;
  final String status;
  final String hours;

  const AttendanceRecord({
    required this.date,
    required this.checkIn,
    required this.checkOut,
    required this.status,
    required this.hours,
  });

  factory AttendanceRecord.fromJson(Map<String, dynamic> json) {
    return AttendanceRecord(
      date: json['date'] as String,
      checkIn: json['checkIn'] as String,
      checkOut: json['checkOut'] as String,
      status: json['status'] as String,
      hours: json['hours'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'date': date,
    'checkIn': checkIn,
    'checkOut': checkOut,
    'status': status,
    'hours': hours,
  };

  AttendanceRecord copyWith({
    String? date,
    String? checkIn,
    String? checkOut,
    String? status,
    String? hours,
  }) {
    return AttendanceRecord(
      date: date ?? this.date,
      checkIn: checkIn ?? this.checkIn,
      checkOut: checkOut ?? this.checkOut,
      status: status ?? this.status,
      hours: hours ?? this.hours,
    );
  }
}

class AttendanceStatus {
  final bool isCheckedIn;
  final String checkInTime;
  final String checkOutTime;
  final String workingHours;
  final List<AttendanceRecord> history;

  const AttendanceStatus({
    this.isCheckedIn = false,
    this.checkInTime = '--:--',
    this.checkOutTime = '--:--',
    this.workingHours = '0h 0m',
    this.history = const [],
  });

  factory AttendanceStatus.fromJson(Map<String, dynamic> json) {
    return AttendanceStatus(
      isCheckedIn: json['isCheckedIn'] as bool? ?? false,
      checkInTime: json['checkInTime'] as String? ?? '--:--',
      checkOutTime: json['checkOutTime'] as String? ?? '--:--',
      workingHours: json['workingHours'] as String? ?? '0h 0m',
      history: (json['history'] as List<dynamic>?)
              ?.map((e) => AttendanceRecord.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  AttendanceStatus copyWith({
    bool? isCheckedIn,
    String? checkInTime,
    String? checkOutTime,
    String? workingHours,
    List<AttendanceRecord>? history,
  }) {
    return AttendanceStatus(
      isCheckedIn: isCheckedIn ?? this.isCheckedIn,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      workingHours: workingHours ?? this.workingHours,
      history: history ?? this.history,
    );
  }
}
