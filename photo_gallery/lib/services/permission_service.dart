import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class PermissionService {
  /// Kiểm tra quyền camera
  Future<bool> checkCameraPermission() async {
    if (kIsWeb) return true; // Web không cần check permission
    final status = await Permission.camera.status;
    return status.isGranted;
  }

  /// Yêu cầu quyền camera
  Future<bool> requestCameraPermission() async {
    if (kIsWeb) return true; // Web không cần request permission
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  /// Kiểm tra quyền truy cập ảnh
  Future<bool> checkPhotosPermission() async {
    if (kIsWeb) return true; // Web không cần check permission
    final status = await Permission.photos.status;
    return status.isGranted;
  }

  /// Yêu cầu quyền truy cập ảnh
  Future<bool> requestPhotosPermission() async {
    if (kIsWeb) return true; // Web không cần request permission
    final status = await Permission.photos.request();
    return status.isGranted;
  }

  /// Kiểm tra quyền storage (Android < 13)
  Future<bool> checkStoragePermission() async {
    if (kIsWeb) return true; // Web không cần check permission
    final status = await Permission.storage.status;
    return status.isGranted;
  }

  /// Yêu cầu quyền storage (Android < 13)
  Future<bool> requestStoragePermission() async {
    if (kIsWeb) return true; // Web không cần request permission
    final status = await Permission.storage.request();
    return status.isGranted;
  }

  /// Mở cài đặt app để user cấp quyền
  Future<void> openAppSettings() async {
    if (kIsWeb) return; // Web không có app settings
    await openAppSettings();
  }

  /// Kiểm tra và yêu cầu tất cả quyền cần thiết cho camera
  Future<bool> handleCameraPermission() async {
    if (kIsWeb) return true; // Web tự động xử lý permission
    
    if (await checkCameraPermission()) {
      return true;
    }

    final granted = await requestCameraPermission();
    return granted;
  }

  /// Kiểm tra và yêu cầu tất cả quyền cần thiết cho gallery
  Future<bool> handleGalleryPermission() async {
    if (kIsWeb) return true; // Web tự động xử lý permission
    
    // Thử quyền photos trước (iOS và Android 13+)
    if (await checkPhotosPermission()) {
      return true;
    }

    bool granted = await requestPhotosPermission();
    if (granted) return true;

    // Fallback cho Android < 13
    if (await checkStoragePermission()) {
      return true;
    }

    granted = await requestStoragePermission();
    return granted;
  }
}
