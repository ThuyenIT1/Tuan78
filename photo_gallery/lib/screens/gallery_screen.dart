import 'package:flutter/material.dart';
import '../models/photo.dart';
import '../services/photo_service.dart';
import '../services/permission_service.dart';
import '../widgets/image_source_dialog.dart';
import '../widgets/photo_grid_item.dart';
import 'photo_detail_screen.dart';

class GalleryScreen extends StatefulWidget {
  final PhotoService photoService;
  final PermissionService permissionService;

  const GalleryScreen({
    super.key,
    required this.photoService,
    required this.permissionService,
  });

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  List<Photo> _photos = [];
  bool _isLoading = true;
  bool _isSelectionMode = false;
  final Set<String> _selectedIds = {};

  @override
  void initState() {
    super.initState();
    _loadPhotos();
  }

  Future<void> _loadPhotos() async {
    setState(() => _isLoading = true);
    final photos = await widget.photoService.getAllPhotos();
    setState(() {
      _photos = photos;
      _isLoading = false;
    });
  }

  Future<void> _addPhoto() async {
    final source = await showDialog<String>(
      context: context,
      builder: (context) => const ImageSourceDialog(),
    );

    if (source == null || !mounted) return;

    try {
      if (source == 'camera') {
        final hasPermission =
            await widget.permissionService.handleCameraPermission();
        if (!hasPermission && mounted) {
          _showPermissionDeniedDialog();
          return;
        }

        final photo = await widget.photoService.addPhotoFromCamera();
        if (photo != null && mounted) {
          await _loadPhotos();
          _showSnackBar('Đã thêm ảnh từ camera');
        }
      } else if (source == 'gallery') {
        final hasPermission =
            await widget.permissionService.handleGalleryPermission();
        if (!hasPermission && mounted) {
          _showPermissionDeniedDialog();
          return;
        }

        // Show dialog to choose single or multiple
        final multiple = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Chọn ảnh'),
            content: const Text('Bạn muốn chọn một hay nhiều ảnh?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Một ảnh'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Nhiều ảnh'),
              ),
            ],
          ),
        );

        if (multiple == null || !mounted) return;

        final photos = await widget.photoService.addPhotosFromGallery(
          multiple: multiple,
        );
        if (photos.isNotEmpty && mounted) {
          await _loadPhotos();
          _showSnackBar('Đã thêm ${photos.length} ảnh');
        }
      }
    } catch (e) {
      if (mounted) {
        _showSnackBar('Lỗi: ${e.toString()}');
      }
    }
  }

  void _showPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cần cấp quyền'),
        content: const Text(
          'Ứng dụng cần quyền truy cập camera/thư viện ảnh để thêm ảnh. '
          'Vui lòng cấp quyền trong cài đặt.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              widget.permissionService.openAppSettings();
            },
            child: const Text('Mở cài đặt'),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _toggleSelectionMode() {
    setState(() {
      _isSelectionMode = !_isSelectionMode;
      if (!_isSelectionMode) {
        _selectedIds.clear();
      }
    });
  }

  void _togglePhotoSelection(String photoId) {
    setState(() {
      if (_selectedIds.contains(photoId)) {
        _selectedIds.remove(photoId);
      } else {
        _selectedIds.add(photoId);
      }
    });
  }

  Future<void> _deleteSelectedPhotos() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: Text('Bạn có chắc muốn xóa ${_selectedIds.length} ảnh?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      await widget.photoService.deleteMultiplePhotos(_selectedIds.toList());
      _toggleSelectionMode();
      await _loadPhotos();
      _showSnackBar('Đã xóa ${_selectedIds.length} ảnh');
    }
  }

  Future<void> _openPhotoDetail(int index) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => PhotoDetailScreen(
          photos: _photos,
          initialIndex: index,
          photoService: widget.photoService,
        ),
      ),
    );

    // Refresh if photo was deleted
    if (result == true && mounted) {
      await _loadPhotos();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSelectionMode
            ? Text('Đã chọn ${_selectedIds.length}')
            : const Text('Photo Gallery'),
        leading: _isSelectionMode
            ? IconButton(
                icon: const Icon(Icons.close),
                onPressed: _toggleSelectionMode,
              )
            : null,
        actions: [
          if (_isSelectionMode && _selectedIds.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: _deleteSelectedPhotos,
            ),
          if (!_isSelectionMode && _photos.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.select_all),
              onPressed: _toggleSelectionMode,
              tooltip: 'Chế độ chọn',
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _photos.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.photo_library_outlined,
                        size: 100,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Chưa có ảnh nào',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Nhấn nút + để thêm ảnh',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(4),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 4,
                    crossAxisSpacing: 4,
                  ),
                  itemCount: _photos.length,
                  itemBuilder: (context, index) {
                    final photo = _photos[index];
                    return PhotoGridItem(
                      photo: photo,
                      isSelected: _selectedIds.contains(photo.id),
                      isSelectionMode: _isSelectionMode,
                      onTap: () {
                        if (_isSelectionMode) {
                          _togglePhotoSelection(photo.id);
                        } else {
                          _openPhotoDetail(index);
                        }
                      },
                      onLongPress: () {
                        if (!_isSelectionMode) {
                          _toggleSelectionMode();
                          _togglePhotoSelection(photo.id);
                        }
                      },
                    );
                  },
                ),
      floatingActionButton: _isSelectionMode
          ? null
          : FloatingActionButton(
              onPressed: _addPhoto,
              tooltip: 'Thêm ảnh',
              child: const Icon(Icons.add_a_photo),
            ),
    );
  }
}
