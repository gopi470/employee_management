import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

class LocationData {
  final double latitude;
  final double longitude;
  final String locationName;
  final String formattedStamp;

  const LocationData({
    required this.latitude,
    required this.longitude,
    required this.locationName,
    required this.formattedStamp,
  });

  static const LocationData defaultLusailHQ = LocationData(
    latitude: 25.3892,
    longitude: 51.5364,
    locationName: 'Lusail HQ Depot',
    formattedStamp: 'GPS: Lusail HQ Depot (25.3892° N, 51.5364° E)',
  );
}

class LocationService {
  LocationService._();
  static final LocationService instance = LocationService._();

  Future<LocationData> getCurrentLocation() async {
    if (kIsWeb || defaultTargetPlatform == TargetPlatform.windows || defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.linux) {
      return LocationData.defaultLusailHQ;
    }

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return LocationData.defaultLusailHQ;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return LocationData.defaultLusailHQ;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return LocationData.defaultLusailHQ;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 5)),
      );

      final latStr = position.latitude.toStringAsFixed(4);
      final lngStr = position.longitude.toStringAsFixed(4);
      final stamp = 'GPS Stamp: ($latStr° N, $lngStr° E)';

      return LocationData(
        latitude: position.latitude,
        longitude: position.longitude,
        locationName: 'Lusail Field Site',
        formattedStamp: stamp,
      );
    } catch (_) {
      return LocationData.defaultLusailHQ;
    }
  }
}
