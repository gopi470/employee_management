import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/dummy_data/mock_data.dart';

class DriverState {
  final List<Map<String, dynamic>> assignedTrips;
  final List<Map<String, dynamic>> fuelRequests;
  final Map<String, bool> inspectionChecklist;

  const DriverState({
    this.assignedTrips = MockData.assignedTrips,
    this.fuelRequests = MockData.fuelRequests,
    this.inspectionChecklist = const {
      'Tire Pressure & Tread Condition': true,
      'Brake Response & Fluid Level': true,
      'Engine Oil & Coolant Levels': true,
      'Headlights, Indicators & Tail Lights': true,
      'Windshield Wipers & Washer Fluid': true,
      'Emergency First Aid & Fire Extinguisher': true,
      'Cleanliness & Body Condition': true,
    },
  });

  DriverState copyWith({
    List<Map<String, dynamic>>? assignedTrips,
    List<Map<String, dynamic>>? fuelRequests,
    Map<String, bool>? inspectionChecklist,
  }) {
    return DriverState(
      assignedTrips: assignedTrips ?? this.assignedTrips,
      fuelRequests: fuelRequests ?? this.fuelRequests,
      inspectionChecklist: inspectionChecklist ?? this.inspectionChecklist,
    );
  }
}

class DriverNotifier extends StateNotifier<DriverState> {
  DriverNotifier() : super(const DriverState());

  void toggleInspectionItem(String item, bool passed) {
    final updated = Map<String, bool>.from(state.inspectionChecklist);
    updated[item] = passed;
    state = state.copyWith(inspectionChecklist: updated);
  }

  void submitFuelClaim({
    required String vehicle,
    required String amount,
    required String liters,
    required String station,
  }) {
    final newClaim = {
      'id': 'FL-${state.fuelRequests.length + 8846}',
      'vehicle': vehicle,
      'amount': '$amount QAR',
      'liters': '$liters L',
      'station': station,
      'date': '2026-08-08',
      'status': 'Pending',
    };
    state = state.copyWith(fuelRequests: [newClaim, ...state.fuelRequests]);
  }

  void updateTripStatus(String tripId, String status) {
    final updated = state.assignedTrips.map((trip) {
      if (trip['id'] == tripId) {
        return {...trip, 'status': status};
      }
      return trip;
    }).toList();
    state = state.copyWith(assignedTrips: updated);
  }
}

final driverProvider = StateNotifierProvider<DriverNotifier, DriverState>((ref) {
  return DriverNotifier();
});
