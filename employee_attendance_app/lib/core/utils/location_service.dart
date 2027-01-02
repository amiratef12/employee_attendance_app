import 'package:location/location.dart';

class LocationService{
  Location location = Location() ;
  late LocationData _locData ;
  Future<bool> initialize({bool requestIfNeeded = false}) async {
  bool serviceEnabled = await location.serviceEnabled();

  if (!serviceEnabled && requestIfNeeded) {
    serviceEnabled = await location.requestService();
  }

  if (!serviceEnabled) return false;

  PermissionStatus permission = await location.hasPermission();

  if (permission == PermissionStatus.denied && requestIfNeeded) {
    permission = await location.requestPermission();
  }

  return permission == PermissionStatus.granted;
}
  Future<double?> getLatitude() async {
  try {
    _locData = await location.getLocation();
    return _locData.latitude;
  } catch (e) {
    return null;
  }
}
  Future<double?> getLongitude() async {
  try {
    _locData = await location.getLocation();
    return _locData.longitude;
  } catch (e) {
    return null;
  }
}

}