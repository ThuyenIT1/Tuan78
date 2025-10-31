# Photo Gallery App

Ứng dụng quản lý ảnh với khả năng chụp ảnh từ camera và chọn ảnh từ thư viện.

## 🎯 Tính năng

- ✅ **Chụp ảnh từ camera**: Sử dụng camera của thiết bị để chụp ảnh mới
- ✅ **Chọn ảnh từ thư viện**: Chọn một hoặc nhiều ảnh từ thư viện thiết bị
- ✅ **Xem ảnh chi tiết**: Xem ảnh toàn màn hình với khả năng zoom và pan
- ✅ **Quản lý ảnh**: Xóa ảnh đơn lẻ hoặc nhiều ảnh cùng lúc
- ✅ **Hiển thị lưới**: Hiển thị ảnh dạng lưới 3 cột
- ✅ **Lưu trữ cục bộ**: Ảnh được lưu trong thư mục riêng của ứng dụng
- ✅ **Hero Animation**: Hiệu ứng chuyển tiếp mượt mà giữa các màn hình
- ✅ **Dark Mode**: Hỗ trợ chế độ sáng/tối theo hệ thống
- ✅ **Hiển thị metadata**: Xem ngày giờ và kích thước file của ảnh

## 🛠 Công nghệ sử dụng

- **Flutter 3.35.7** / **Dart 3.9.2**
- **image_picker ^1.2.0**: Chụp ảnh và chọn ảnh từ thư viện
- **permission_handler ^12.0.1**: Quản lý quyền camera và storage
- **path_provider ^2.1.5**: Lấy đường dẫn thư mục lưu trữ
- **photo_view ^0.15.0**: Xem ảnh với zoom và pan
- **shared_preferences ^2.5.3**: Lưu trữ metadata ảnh
- **intl ^0.20.2**: Format ngày giờ theo tiếng Việt

## 📁 Cấu trúc dự án

```
lib/
├── models/
│   └── photo.dart              # Model Photo với JSON serialization
├── services/
│   ├── permission_service.dart # Xử lý quyền camera/storage
│   └── photo_service.dart      # CRUD operations cho ảnh
├── screens/
│   ├── gallery_screen.dart     # Màn hình chính - lưới ảnh
│   └── photo_detail_screen.dart # Màn hình xem ảnh chi tiết
├── widgets/
│   ├── image_source_dialog.dart # Dialog chọn nguồn ảnh
│   └── photo_grid_item.dart     # Widget item trong lưới
└── main.dart                    # Entry point
```

## 🚀 Cài đặt

1. **Clone repository**:
```bash
git clone [repository-url]
cd photo_gallery
```

2. **Cài đặt dependencies**:
```bash
flutter pub get
```

3. **Chạy ứng dụng**:

- **Windows**:
```bash
flutter run -d windows
```

- **Android**:
```bash
flutter run -d <device-id>
```

- **iOS** (macOS only):
```bash
flutter run -d <device-id>
```

## ⚙️ Cấu hình Permissions

### Android (android/app/src/main/AndroidManifest.xml)

Đã được cấu hình sẵn:
- `CAMERA`: Quyền sử dụng camera
- `READ_EXTERNAL_STORAGE`: Đọc ảnh (Android ≤ 12)
- `WRITE_EXTERNAL_STORAGE`: Ghi ảnh (Android ≤ 12)
- `READ_MEDIA_IMAGES`: Đọc ảnh (Android ≥ 13)

### iOS (ios/Runner/Info.plist)

Đã được cấu hình sẵn:
- `NSCameraUsageDescription`: Mô tả quyền camera
- `NSPhotoLibraryUsageDescription`: Mô tả quyền thư viện ảnh
- `NSPhotoLibraryAddUsageDescription`: Mô tả quyền lưu ảnh

## 📱 Hướng dẫn sử dụng

### 1. Thêm ảnh mới
- Nhấn nút **+** (FAB) ở góc dưới bên phải
- Chọn **Camera** để chụp ảnh mới hoặc **Thư viện** để chọn ảnh có sẵn
- Nếu chọn thư viện, chọn **Một ảnh** hoặc **Nhiều ảnh**
- Cấp quyền nếu được yêu cầu

### 2. Xem ảnh chi tiết
- Nhấn vào ảnh trong lưới
- Vuốt trái/phải để xem ảnh khác
- Pinch to zoom hoặc double tap để phóng to/thu nhỏ
- Nhấn màn hình để ẩn/hiện AppBar
- Xem metadata (ngày giờ, kích thước) ở phía dưới

### 3. Xóa ảnh

**Xóa một ảnh**:
- Mở ảnh chi tiết
- Nhấn nút **Xóa** trên AppBar
- Xác nhận xóa

**Xóa nhiều ảnh**:
- Nhấn nút **Select** trên AppBar (màn hình chính)
- Nhấn vào các ảnh cần xóa (hiện checkbox)
- Nhấn nút **Xóa** trên AppBar
- Xác nhận xóa

### 4. Thoát chế độ chọn
- Nhấn nút **X** trên AppBar

## 🎨 Tính năng UI/UX

- **Material Design 3**: Giao diện hiện đại theo Material You
- **Responsive Grid**: Lưới 3 cột tự động điều chỉnh
- **Hero Animation**: Chuyển tiếp mượt mà giữa grid và detail
- **Selection Mode**: Chế độ chọn nhiều với checkbox overlay
- **Empty State**: Hiển thị gợi ý khi chưa có ảnh
- **Loading State**: Indicator khi đang tải ảnh
- **Confirmation Dialogs**: Xác nhận trước khi xóa
- **Snackbar Notifications**: Thông báo thành công/lỗi
- **Dark Mode Support**: Tự động theo theme hệ thống

## 📸 Screenshots

*(Thêm screenshots của ứng dụng tại đây)*

1. **Màn hình chính** - Lưới ảnh 3 cột
2. **Empty State** - Khi chưa có ảnh
3. **Dialog chọn nguồn** - Camera hoặc Thư viện
4. **Chế độ chọn** - Multi-select với checkbox
5. **Xem chi tiết** - Full screen với zoom
6. **Dark Mode** - Giao diện tối

## 🔧 Xử lý lỗi

- **Permission Denied**: Hiển thị dialog với nút mở Settings
- **No Image Selected**: Không làm gì và quay về màn hình chính
- **File Not Found**: Tự động loại bỏ khỏi danh sách khi load
- **Save Failed**: Hiển thị thông báo lỗi qua SnackBar

## 💾 Lưu trữ dữ liệu

- **Ảnh gốc**: Lưu trong `<app_documents>/photos/`
- **Metadata**: Lưu trong SharedPreferences dạng JSON array
- **File naming**: `photo_<timestamp>.jpg`
- **Persistence**: Dữ liệu được giữ nguyên khi tắt/mở lại app

## 🧪 Testing

*(Thêm hướng dẫn test nếu có)*

```bash
# Run unit tests
flutter test

# Run integration tests
flutter drive --target=test_driver/app.dart
```

## 📝 Ghi chú

- Ảnh được lưu trong thư mục riêng của app, không lưu vào thư viện thiết bị
- Khi gỡ cài đặt app, tất cả ảnh sẽ bị xóa
- Photo_view hỗ trợ các gesture: pinch zoom, double tap, pan
- Metadata bao gồm: id, path, createdAt, fileSize

## 👨‍🎓 Thông tin sinh viên

- **Họ và tên**: Huỳnh Ngọc An Thuyên
- **Email**: thuyenhna.22it@vku.udn.vn
- **Trường**: Đại học Công nghệ Thông tin - VKU
- **Lớp**: 22IT
- **Môn học**: Phát triển ứng dụng di động nền tảng (PTUDDNT)
- **Thời gian**: Năm 4 HK1 - Tuần 7-8
- **Project**: 8/10 - Photo Gallery App

## 📄 License

This project is for educational purposes.

---

**Made with ❤️ using Flutter**
