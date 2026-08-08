import '../models/driver_model.dart';
import '../../shared/dummy_data/mock_data.dart';

/// Contract for all driver operations.
abstract class DriverRepository {
  Future<List<DriverTrip>> getAssignedTrips(String driverId);
  Future<void> updateTripStatus(String tripId, String status);
  Future<List<FuelClaim>> getFuelClaims(String driverId);
  Future<FuelClaim> submitFuelClaim({
    required String driverId,
    required String vehicle,
    required String amount,
    required String liters,
    required String station,
  });
  Future<Map<String, bool>> getInspectionChecklist();
  Future<void> submitInspection(Map<String, bool> checklist);
}

/// Mock implementation — simulates network latency using [MockData].
/// Phase 4: replace with [ApiDriverRepository].
class MockDriverRepository implements DriverRepository {
  List<DriverTrip> _trips =
      MockData.assignedTrips.map((e) => DriverTrip.fromJson(e)).toList();

  List<FuelClaim> _fuelClaims =
      MockData.fuelRequests.map((e) => FuelClaim.fromJson(e)).toList();

  static const Map<String, bool> _defaultChecklist = {
    'Tire Pressure & Tread Condition': true,
    'Brake Response & Fluid Level': true,
    'Engine Oil & Coolant Levels': true,
    'Headlights, Indicators & Tail Lights': true,
    'Windshield Wipers & Washer Fluid': true,
    'Emergency First Aid & Fire Extinguisher': true,
    'Cleanliness & Body Condition': true,
  };

  Map<String, bool> _checklist = Map.of(_defaultChecklist);

  @override
  Future<List<DriverTrip>> getAssignedTrips(String driverId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_trips);
  }

  @override
  Future<void> updateTripStatus(String tripId, String status) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _trips = _trips.map((t) {
      if (t.id == tripId) return t.copyWith(status: status);
      return t;
    }).toList();
  }

  @override
  Future<List<FuelClaim>> getFuelClaims(String driverId) async {
    await Future.delayed(const Duration(milliseconds: 350));
    return List.unmodifiable(_fuelClaims);
  }

  @override
  Future<FuelClaim> submitFuelClaim({
    required String driverId,
    required String vehicle,
    required String amount,
    required String liters,
    required String station,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final today = _today();
    final claim = FuelClaim(
      id: 'FL-${8845 + _fuelClaims.length}',
      vehicle: vehicle,
      amount: '$amount QAR',
      liters: '$liters L',
      station: station,
      date: today,
      status: 'Pending',
    );
    _fuelClaims = [claim, ..._fuelClaims];
    return claim;
  }

  @override
  Future<Map<String, bool>> getInspectionChecklist() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Map.unmodifiable(_checklist);
  }

  @override
  Future<void> submitInspection(Map<String, bool> checklist) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _checklist = Map.of(checklist);
  }

  String _today() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }
}
