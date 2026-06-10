import 'package:geolocator/geolocator.dart';

class Location {
  final double latitude;
  final double longitude;

  Location({required this.latitude, required this.longitude});

  Future<void> getLocationData() async {
    // check if location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error(
        'Location services are disabled. please enable the location services',
      );
    }
    // check the current permission status
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }
    // If they clicked "Deny & Don't ask again" in the past
    if (permission == LocationPermission.deniedForever) {
      print('Permissions are denied forever. Go to settings to enable.');
      return;
    }

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
      );
      print('✅ SUCCESS! Lat: ${position.latitude}, Lng: ${position.longitude}');
    } catch (e) {
      return Future.error('Error getting location: $e');
    }
  }
}
