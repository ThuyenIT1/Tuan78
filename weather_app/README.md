# Weather App

Ứng dụng xem thời tiết theo thời gian thực sử dụng Flutter với tích hợp OpenWeatherMap API và định vị GPS.

## Tính năng

- ✅ Lấy thời tiết theo vị trí hiện tại (GPS/Geolocation)
- ✅ Tìm kiếm thời tiết theo tên thành phố
- ✅ Hiển thị thông tin thời tiết chi tiết:
  - Nhiệt độ hiện tại, cảm giác như, min/max
  - Độ ẩm, áp suất khí quyển
  - Tốc độ gió, tầm nhìn xa
  - Mô tả thời tiết với icon
- ✅ Dự báo thời tiết 5 ngày
- ✅ Pull to refresh
- ✅ Giao diện Material Design 3
- ✅ Hỗ trợ Dark Mode
- ✅ Ngôn ngữ tiếng Việt

## Công nghệ sử dụng

- **Flutter 3.35.7** / **Dart 3.9.2**
- **Packages:**
  - `geolocator` ^14.0.2 - Định vị GPS
  - `http` ^1.5.0 - HTTP requests
  - `intl` ^0.20.2 - Định dạng ngày tháng

## API

Sử dụng **OpenWeatherMap API** (Free tier):
- Current Weather Data API
- 5 Day / 3 Hour Forecast API
- Weather Icons

## Cấu trúc thư mục

```
lib/
├── models/
│   ├── weather.dart          # Model thời tiết hiện tại
│   └── forecast.dart         # Model dự báo thời tiết
├── services/
│   ├── location_service.dart # Service định vị GPS
│   └── weather_service.dart  # Service gọi API thời tiết
├── screens/
│   └── weather_screen.dart   # Màn hình chính
├── widgets/
│   ├── current_weather_card.dart  # Card thời tiết hiện tại
│   ├── weather_details_card.dart  # Card chi tiết thời tiết
│   └── forecast_card.dart         # Card dự báo 5 ngày
├── utils/
│   └── constants.dart        # API key và cấu hình
└── main.dart                 # Entry point
```

## Cài đặt

### 1. Clone hoặc tải project

### 2. Cài đặt dependencies

```bash
flutter pub get
```

### 3. Cấu hình API Key

Mở file `lib/utils/constants.dart` và thay thế API key của bạn:

```dart
class Constants {
  static const String apiKey = 'YOUR_API_KEY_HERE';
  // ...
}
```

**Lấy API Key miễn phí:**
1. Truy cập: https://openweathermap.org/
2. Đăng ký tài khoản
3. Vào phần "API Keys" để lấy key
4. Chờ vài phút để key được kích hoạt

### 4. Cấu hình quyền truy cập vị trí

#### Windows Desktop
Không cần cấu hình thêm.

#### Web
Trình duyệt sẽ tự động yêu cầu quyền truy cập vị trí.

#### Android
Thêm vào `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.INTERNET" />
```

#### iOS
Thêm vào `ios/Runner/Info.plist`:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>App cần truy cập vị trí để lấy thông tin thời tiết.</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>App cần truy cập vị trí để lấy thông tin thời tiết.</string>
```

## Chạy ứng dụng

### Windows Desktop
```bash
flutter run -d windows
```

### Web
```bash
flutter run -d chrome
# hoặc
flutter run -d edge
```

### Android
```bash
flutter run -d android
```

### iOS
```bash
flutter run -d ios
```

## Sử dụng

1. **Xem thời tiết vị trí hiện tại:**
   - Mở app, cho phép truy cập vị trí
   - App sẽ tự động hiển thị thời tiết tại vị trí của bạn
   - Bấm icon 📍 trên AppBar để cập nhật vị trí

2. **Tìm kiếm thành phố:**
   - Bấm icon 🔍 trên AppBar
   - Nhập tên thành phố (tiếng Anh hoặc tiếng Việt)
   - Ví dụ: "Hanoi", "Tokyo", "London"

3. **Làm mới dữ liệu:**
   - Kéo xuống (Pull to refresh) để cập nhật

## Screenshots

### Light Mode
- Thời tiết hiện tại với icon động
- Chi tiết thời tiết đầy đủ
- Dự báo 5 ngày

### Dark Mode
- Giao diện tự động chuyển theo hệ thống
- Màu sắc tương phản cao

## Xử lý lỗi

Ứng dụng xử lý các trường hợp lỗi:
- ❌ Dịch vụ GPS bị tắt
- ❌ Quyền truy cập vị trí bị từ chối
- ❌ Không có kết nối Internet
- ❌ API key không hợp lệ
- ❌ Thành phố không tồn tại
- ❌ Lỗi kết nối API

## Tác giả

**Huỳnh Ngọc An Thuyên**
- Email: thuyenhna.22it@vku.udn.vn
- Trường: Đại học Công nghệ Thông tin và Truyền thông Việt - Hàn (VKU)
- Lớp: 22IT
- Môn: Phát triển ứng dụng di động đa nền tảng (PTUDDNT)
- Năm học: 2024-2025 (Năm 4 - HK 1)
- Tuần: 7-8

## License

MIT License - Project for educational purposes.

## Ghi chú

- Project này được phát triển cho mục đích học tập
- Sử dụng OpenWeatherMap Free API (giới hạn 1000 calls/day)
- Hỗ trợ đa nền tảng: Windows, Web, Android, iOS
