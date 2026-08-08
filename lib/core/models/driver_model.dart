class DriverTrip {
  final String id;
  final String vehicleNo;
  final String vehicleModel;
  final String pickup;
  final String drop;
  final String status;
  final String time;
  final String distance;

  const DriverTrip({
    required this.id,
    required this.vehicleNo,
    required this.vehicleModel,
    required this.pickup,
    required this.drop,
    required this.status,
    required this.time,
    required this.distance,
  });

  factory DriverTrip.fromJson(Map<String, dynamic> json) {
    return DriverTrip(
      id: json['id'] as String,
      vehicleNo: json['vehicleNo'] as String,
      vehicleModel: json['vehicleModel'] as String,
      pickup: json['pickup'] as String,
      drop: json['drop'] as String,
      status: json['status'] as String,
      time: json['time'] as String,
      distance: json['distance'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'vehicleNo': vehicleNo,
    'vehicleModel': vehicleModel,
    'pickup': pickup,
    'drop': drop,
    'status': status,
    'time': time,
    'distance': distance,
  };

  DriverTrip copyWith({
    String? id,
    String? vehicleNo,
    String? vehicleModel,
    String? pickup,
    String? drop,
    String? status,
    String? time,
    String? distance,
  }) {
    return DriverTrip(
      id: id ?? this.id,
      vehicleNo: vehicleNo ?? this.vehicleNo,
      vehicleModel: vehicleModel ?? this.vehicleModel,
      pickup: pickup ?? this.pickup,
      drop: drop ?? this.drop,
      status: status ?? this.status,
      time: time ?? this.time,
      distance: distance ?? this.distance,
    );
  }
}

class FuelClaim {
  final String id;
  final String vehicle;
  final String amount;
  final String liters;
  final String station;
  final String date;
  final String status;

  const FuelClaim({
    required this.id,
    required this.vehicle,
    required this.amount,
    required this.liters,
    required this.station,
    required this.date,
    required this.status,
  });

  factory FuelClaim.fromJson(Map<String, dynamic> json) {
    return FuelClaim(
      id: json['id'] as String,
      vehicle: json['vehicle'] as String,
      amount: json['amount'] as String,
      liters: json['liters'] as String,
      station: json['station'] as String,
      date: json['date'] as String,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'vehicle': vehicle,
    'amount': amount,
    'liters': liters,
    'station': station,
    'date': date,
    'status': status,
  };

  FuelClaim copyWith({
    String? id,
    String? vehicle,
    String? amount,
    String? liters,
    String? station,
    String? date,
    String? status,
  }) {
    return FuelClaim(
      id: id ?? this.id,
      vehicle: vehicle ?? this.vehicle,
      amount: amount ?? this.amount,
      liters: liters ?? this.liters,
      station: station ?? this.station,
      date: date ?? this.date,
      status: status ?? this.status,
    );
  }
}
