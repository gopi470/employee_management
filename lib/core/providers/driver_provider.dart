import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/driver_model.dart';
import '../repositories/driver_repository.dart';
import 'repository_providers.dart';
import 'auth_provider.dart';

class DriverState {
  final List<DriverTrip> assignedTrips;
  final List<FuelClaim> fuelRequests;
  final Map<String, bool> inspectionChecklist;
  final bool isLoading;
  final String? error;
  final String? successMessage;

  const DriverState({
    this.assignedTrips = const [],
    this.fuelRequests = const [],
    this.inspectionChecklist = const {},
    this.isLoading = false,
    this.error,
    this.successMessage,
  });

  DriverState copyWith({
    List<DriverTrip>? assignedTrips,
    List<FuelClaim>? fuelRequests,
    Map<String, bool>? inspectionChecklist,
    bool? isLoading,
    String? error,
    String? successMessage,
    bool clearError = false,
    bool clearSuccess = false,
  }) {
    return DriverState(
      assignedTrips: assignedTrips ?? this.assignedTrips,
      fuelRequests: fuelRequests ?? this.fuelRequests,
      inspectionChecklist: inspectionChecklist ?? this.inspectionChecklist,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      successMessage: clearSuccess ? null : (successMessage ?? this.successMessage),
    );
  }
}

class DriverNotifier extends StateNotifier<DriverState> {
  final DriverRepository _repo;
  final String _driverId;

  DriverNotifier(this._repo, this._driverId) : super(const DriverState()) {
    _init();
  }

  Future<void> _init() async {
    state = state.copyWith(isLoading: true);
    try {
      final trips = await _repo.getAssignedTrips(_driverId);
      final fuel = await _repo.getFuelClaims(_driverId);
      final checklist = await _repo.getInspectionChecklist();
      state = state.copyWith(
        assignedTrips: trips,
        fuelRequests: fuel,
        inspectionChecklist: checklist,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateTripStatus(String tripId, String status) async {
    try {
      await _repo.updateTripStatus(tripId, status);
      state = state.copyWith(
        assignedTrips: state.assignedTrips
            .map((t) => t.id == tripId ? t.copyWith(status: status) : t)
            .toList(),
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void toggleInspectionItem(String item, bool passed) {
    final updated = Map<String, bool>.from(state.inspectionChecklist);
    updated[item] = passed;
    state = state.copyWith(inspectionChecklist: updated);
  }

  Future<void> submitInspection() async {
    state = state.copyWith(isLoading: true, clearError: true, clearSuccess: true);
    try {
      await _repo.submitInspection(state.inspectionChecklist);
      state = state.copyWith(
        isLoading: false,
        successMessage: 'Vehicle inspection logged successfully.',
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> submitFuelClaim({
    required String vehicle,
    required String amount,
    required String liters,
    required String station,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true, clearSuccess: true);
    try {
      final claim = await _repo.submitFuelClaim(
        driverId: _driverId,
        vehicle: vehicle,
        amount: amount,
        liters: liters,
        station: station,
      );
      state = state.copyWith(
        fuelRequests: [claim, ...state.fuelRequests],
        isLoading: false,
        successMessage: 'Fuel claim ${claim.id} submitted.',
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void clearError() => state = state.copyWith(clearError: true);
  void clearSuccess() => state = state.copyWith(clearSuccess: true);
}

final driverProvider =
    StateNotifierProvider<DriverNotifier, DriverState>((ref) {
  final repo = ref.watch(driverRepositoryProvider);
  final authState = ref.watch(authProvider);
  final driverId = authState.currentUser?.id ?? 'EMP001';
  return DriverNotifier(repo, driverId);
});
