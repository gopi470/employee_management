class MockData {
  MockData._();

  static const List<Map<String, dynamic>> mockUsers = [
    {
      'id': 'EMP001',
      'name': 'Ahmed Al-Mansoori',
      'role': 'driver',
      'roleLabel': 'Lead Driver',
      'email': 'ahmed@lusailgss.qa',
      'phone': '+974 5512 3456',
      'department': 'Logistics',
      'avatar': 'https://i.pravatar.cc/150?img=11',
    },
    {
      'id': 'HR002',
      'name': 'Fatima Al-Kuwari',
      'role': 'hr',
      'roleLabel': 'HR Manager',
      'email': 'fatima@lusailgss.qa',
      'phone': '+974 6623 4567',
      'department': 'Human Resources',
      'avatar': 'https://i.pravatar.cc/150?img=5',
    },
    {
      'id': 'ACC003',
      'name': 'Tariq Hassan',
      'role': 'accounts',
      'roleLabel': 'Finance Officer',
      'email': 'tariq@lusailgss.qa',
      'phone': '+974 7734 5678',
      'department': 'Accounts & Finance',
      'avatar': 'https://i.pravatar.cc/150?img=60',
    },
    {
      'id': 'ADM001',
      'name': 'Khalid Al-Thani',
      'role': 'admin',
      'roleLabel': 'Operations Director',
      'email': 'khalid@lusailgss.qa',
      'phone': '+974 3345 6789',
      'department': 'Executive Management',
      'avatar': 'https://i.pravatar.cc/150?img=68',
    },
    {
      'id': 'EMP005',
      'name': 'Mohammed Salem',
      'role': 'employee',
      'roleLabel': 'Office Specialist',
      'email': 'mohammed@lusailgss.qa',
      'phone': '+974 5098 7654',
      'department': 'Administration',
      'avatar': 'https://i.pravatar.cc/150?img=12',
    },
  ];

  static const List<Map<String, dynamic>> attendanceHistory = [
    {'date': '2026-08-07', 'checkIn': '07:45 AM', 'checkOut': '04:30 PM', 'status': 'Present', 'hours': '8h 45m'},
    {'date': '2026-08-06', 'checkIn': '08:02 AM', 'checkOut': '04:35 PM', 'status': 'Present', 'hours': '8h 33m'},
    {'date': '2026-08-05', 'checkIn': '08:15 AM', 'checkOut': '04:30 PM', 'status': 'Late', 'hours': '8h 15m'},
    {'date': '2026-08-04', 'checkIn': '07:50 AM', 'checkOut': '04:40 PM', 'status': 'Present', 'hours': '8h 50m'},
    {'date': '2026-08-03', 'checkIn': '-', 'checkOut': '-', 'status': 'Leave', 'hours': '0h'},
  ];

  static const List<Map<String, dynamic>> leaveRequests = [
    {
      'id': 'LV-2026-041',
      'type': 'Annual Leave',
      'fromDate': '2026-08-15',
      'toDate': '2026-08-22',
      'days': 7,
      'reason': 'Family Vacation & Annual Break',
      'status': 'Pending',
      'appliedDate': '2026-08-01',
    },
    {
      'id': 'LV-2026-028',
      'type': 'Sick Leave',
      'fromDate': '2026-07-10',
      'toDate': '2026-07-11',
      'days': 2,
      'reason': 'Medical Checkup & Recovery',
      'status': 'Approved',
      'appliedDate': '2026-07-09',
    },
  ];

  static const List<Map<String, dynamic>> assignedTrips = [
    {
      'id': 'TRIP-9081',
      'vehicleNo': 'QATAR-44912',
      'vehicleModel': 'Toyota Land Cruiser',
      'pickup': 'Lusail GSS Head Office',
      'drop': 'Doha Port Terminal 2',
      'status': 'In Progress',
      'time': '09:30 AM',
      'distance': '24.5 km',
    },
    {
      'id': 'TRIP-9082',
      'vehicleNo': 'QATAR-18239',
      'vehicleModel': 'Nissan Urvan Van',
      'pickup': 'West Bay Towers',
      'drop': 'Hamad International Airport',
      'status': 'Assigned',
      'time': '02:00 PM',
      'distance': '18.2 km',
    },
  ];

  static const List<Map<String, dynamic>> fuelRequests = [
    {
      'id': 'FL-8812',
      'vehicle': 'QATAR-44912',
      'amount': '185.00 QAR',
      'liters': '85 L',
      'station': 'Woqod Lusail',
      'date': '2026-08-06',
      'status': 'Approved',
    },
    {
      'id': 'FL-8845',
      'vehicle': 'QATAR-44912',
      'amount': '150.00 QAR',
      'liters': '68 L',
      'station': 'Woqod West Bay',
      'date': '2026-08-07',
      'status': 'Pending',
    },
  ];
}
