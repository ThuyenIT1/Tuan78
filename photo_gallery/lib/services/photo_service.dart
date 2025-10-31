import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/photo.dart';

class PhotoService {
  final ImagePicker _picker = ImagePicker();
  List<Photo> _photos = [];
  static const String _photosKey = 'photos_list';
  static const String _photosDirName = 'photos';

  /// Lấy thư mục lưu ảnh (chỉ cho mobile/desktop)
  Future<Directory> get _photosDirectory async {
    if (kIsWeb) {
      throw UnsupportedError('Directory not supported on web');
    }
    final appDir = await getApplicationDocumentsDirectory();
    final photosDir = Directory(path.join(appDir.path, _photosDirName));
    
    if (!await photosDir.exists()) {
      await photosDir.create(recursive: true);
    }
    
    return photosDir;
  }

  /// Load danh sách ảnh từ SharedPreferences
  Future<void> loadPhotos() async {
    final prefs = await SharedPreferences.getInstance();
    final photosJson = prefs.getString(_photosKey);
    
    if (photosJson != null) {
      final List<dynamic> photosList = json.decode(photosJson);
      _photos = photosList.map((json) => Photo.fromJson(json)).toList();
      
      // Trên non-web: Xóa các photo có file không tồn tại
      if (!kIsWeb) {
        _photos = _photos.where((photo) => File(photo.path).existsSync()).toList();
        await _savePhotos();
      }
    }
  }

  /// Lưu danh sách ảnh vào SharedPreferences
  Future<void> _savePhotos() async {
    final prefs = await SharedPreferences.getInstance();
    final photosJson = json.encode(_photos.map((p) => p.toJson()).toList());
    await prefs.setString(_photosKey, photosJson);
  }

  /// Lấy danh sách tất cả ảnh
  List<Photo> getAllPhotos() {
    return List.from(_photos)..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  /// Chụp ảnh từ camera
  Future<Photo?> addPhotoFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 90,
      );

      if (image == null) return null;

      return await _savePhoto(image);
    } catch (e) {
      print('Error taking photo: $e');
      return null;
    }
  }

  /// Chọn ảnh từ thư viện
  Future<List<Photo>> addPhotosFromGallery({bool multiple = true}) async {
    try {
      if (multiple) {
        final List<XFile> images = await _picker.pickMultiImage(
          imageQuality: 90,
        );

        if (images.isEmpty) return [];

        final List<Photo> addedPhotos = [];
        for (final image in images) {
          final photo = await _savePhoto(image);
          if (photo != null) {
            addedPhotos.add(photo);
          }
        }
        return addedPhotos;
      } else {
        final XFile? image = await _picker.pickImage(
          source: ImageSource.gallery,
          imageQuality: 90,
        );

        if (image == null) return [];

        final photo = await _savePhoto(image);
        return photo != null ? [photo] : [];
      }
    } catch (e) {
      print('Error picking images: $e');
      return [];
    }
  }

  /// Lưu ảnh vào thư mục app (mobile/desktop) hoặc base64 (web)
  Future<Photo?> _savePhoto(XFile xFile) async {
    try {
      String filePath;
      int fileSize;

      if (kIsWeb) {
        // Trên web: lưu path là tên file gốc (không cần copy file)
        filePath = xFile.name;
        final bytes = await xFile.readAsBytes();
        fileSize = bytes.length;
      } else {
        // Trên mobile/desktop: copy file vào thư mục app
        final photosDir = await _photosDirectory;
        final fileName = 'photo_${DateTime.now().millisecondsSinceEpoch}${path.extension(xFile.path)}';
        filePath = path.join(photosDir.path, fileName);

        // Copy file vào thư mục app
        await File(xFile.path).copy(filePath);

        // Lấy kích thước file
        final file = File(filePath);
        fileSize = await file.length();
      }

      // Tạo Photo object
      final photo = Photo.create(
        path: filePath,
        fileSize: fileSize,
      );

      _photos.add(photo);
      await _savePhotos();

      return photo;
    } catch (e) {
      print('Error saving photo: $e');
      return null;
    }
  }

  /// Xóa một ảnh
  Future<bool> deletePhoto(String id) async {
    try {
      final photo = _photos.firstWhere((p) => p.id == id);
      
      // Xóa file (chỉ trên non-web)
      if (!kIsWeb) {
        final file = File(photo.path);
        if (await file.exists()) {
          await file.delete();
        }
      }

      // Xóa khỏi danh sách
      _photos.removeWhere((p) => p.id == id);
      await _savePhotos();

      return true;
    } catch (e) {
      print('Error deleting photo: $e');
      return false;
    }
  }

  /// Xóa nhiều ảnh
  Future<int> deleteMultiplePhotos(List<String> ids) async {
    int deletedCount = 0;

    for (final id in ids) {
      final success = await deletePhoto(id);
      if (success) deletedCount++;
    }

    return deletedCount;
  }

  /// Xóa tất cả ảnh
  Future<void> deleteAllPhotos() async {
    final ids = _photos.map((p) => p.id).toList();
    await deleteMultiplePhotos(ids);
  }

  /// Lấy số lượng ảnh
  int getPhotosCount() {
    return _photos.length;
  }
}
