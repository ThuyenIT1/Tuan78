import 'package:geolocator/geolocator.dart';

class LocationService {
  /// Kiểm tra và yêu cầu quyền truy cập vị trí
  Future<bool> handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Kiểm tra dịch vụ định vị có được bật không
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Dịch vụ định vị đang bị tắt. Vui lòng bật GPS.');
    }

    // Kiểm tra quyền truy cập vị trí
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Quyền truy cập vị trí bị từ chối.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Quyền truy cập vị trí bị từ chối vĩnh viễn. '
        'Vui lòng cấp quyền trong cài đặt.',
      );
    }

    return true;
  }

  /// Lấy vị trí hiện tại của người dùng
  Future<Position> getCurrentLocation() async {
    await handleLocationPermission();

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  /// Lấy tọa độ (latitude, longitude) dưới dạng Map
  Future<Map<String, double>> getCurrentCoordinates() async {
    final position = await getCurrentLocation();
    return {
      'latitude': position.latitude,
      'longitude': position.longitude,
    };
  }
}
