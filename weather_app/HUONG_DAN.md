# HƯỚNG DẪN SỬ DỤNG WEATHER APP

## 📱 Giới thiệu

Weather App là ứng dụng xem thông tin thời tiết theo thời gian thực, sử dụng API từ OpenWeatherMap. Ứng dụng tự động lấy vị trí hiện tại của bạn thông qua GPS hoặc cho phép tìm kiếm thành phố bất kỳ.

## ✨ Các tính năng chính

### 1. Thời tiết hiện tại
- 🌡️ **Nhiệt độ:** Hiển thị nhiệt độ hiện tại, cảm giác như, min/max
- 💧 **Độ ẩm:** Phần trăm độ ẩm không khí
- 💨 **Tốc độ gió:** m/s (mét/giây)
- 🔍 **Tầm nhìn xa:** Khoảng cách tầm nhìn (km)
- 🌤️ **Mô tả:** Mô tả chi tiết thời tiết bằng tiếng Việt
- 🖼️ **Icon động:** Icon minh họa thời tiết từ OpenWeatherMap

### 2. Dự báo 5 ngày
- 📅 Hiển thị dự báo thời tiết cho 5 ngày tới
- 🌡️ Nhiệt độ cao nhất và thấp nhất mỗi ngày
- 🌤️ Icon và mô tả thời tiết cho từng ngày

### 3. Tìm kiếm thành phố
- 🔍 Tìm kiếm bất kỳ thành phố nào trên thế giới
- 🌍 Hỗ trợ tên thành phố tiếng Anh và tiếng Việt
- ⚡ Kết quả hiển thị ngay lập tức

### 4. Định vị GPS
- 📍 Tự động lấy thời tiết tại vị trí hiện tại
- 🔄 Cập nhật vị trí bất cứ lúc nào
- 🔒 Yêu cầu quyền truy cập vị trí an toàn

## 🚀 Cài đặt và chạy ứng dụng

### Bước 1: Cài đặt dependencies

Mở Terminal/Command Prompt tại thư mục project và chạy:

```bash
flutter pub get
```

### Bước 2: Cấu hình API Key (Quan trọng!)

1. Mở file `lib/utils/constants.dart`
2. Thay thế API key hiện tại bằng key của bạn:

```dart
class Constants {
  static const String apiKey = 'YOUR_API_KEY_HERE'; // Thay đổi ở đây
  // ...
}
```

**Cách lấy API Key miễn phí:**

1. Truy cập: https://openweathermap.org/
2. Click "Sign In" → "Create an Account"
3. Điền thông tin đăng ký (email, mật khẩu)
4. Xác nhận email
5. Vào trang "API Keys": https://home.openweathermap.org/api_keys
6. Copy API key (có dạng: `894488bf783f2047e06bb13c33159856`)
7. Dán vào file `constants.dart`
8. **Lưu ý:** API key mới cần 10-15 phút để kích hoạt

### Bước 3: Chạy ứng dụng

#### Trên Windows Desktop:
```bash
flutter run -d windows
```

#### Trên Web Browser:
```bash
flutter run -d chrome
# hoặc
flutter run -d edge
```

#### Trên Android (cần kết nối thiết bị hoặc emulator):
```bash
flutter run -d android
```

#### Trên iOS (cần Mac và Xcode):
```bash
flutter run -d ios
```

## 📖 Hướng dẫn sử dụng

### 1. Lần đầu mở ứng dụng

1. Ứng dụng sẽ yêu cầu quyền truy cập vị trí
2. Chọn "Allow" hoặc "Cho phép" để ứng dụng lấy vị trí hiện tại
3. Ứng dụng sẽ tự động tải thời tiết tại vị trí của bạn

**Nếu từ chối quyền:**
- Ứng dụng sẽ hiển thị thông báo lỗi
- Bạn có thể tìm kiếm thành phố thủ công bằng icon 🔍

### 2. Xem thời tiết vị trí hiện tại

1. Click icon **📍 My Location** trên AppBar (góc trên bên phải)
2. Ứng dụng sẽ tự động:
   - Lấy tọa độ GPS
   - Gọi API OpenWeatherMap
   - Hiển thị thời tiết hiện tại và dự báo 5 ngày

### 3. Tìm kiếm thành phố

1. Click icon **🔍 Search** trên AppBar
2. Nhập tên thành phố vào ô tìm kiếm
   - Tiếng Anh: "Hanoi", "Tokyo", "London", "New York"
   - Tiếng Việt: "Ha Noi", "Ho Chi Minh"
3. Click "Tìm kiếm" hoặc nhấn Enter
4. Kết quả sẽ hiển thị ngay lập tức

**Mẹo tìm kiếm:**
- Tên thành phố chính xác cho kết quả tốt nhất
- Không cần dấu trong tiếng Việt (vd: "Ha Noi" thay vì "Hà Nội")
- Có thể thêm quốc gia: "Paris,FR" hoặc "London,UK"

### 4. Làm mới dữ liệu

1. **Cách 1:** Kéo màn hình xuống (Pull to refresh)
2. **Cách 2:** Click lại icon 📍 hoặc 🔍

### 5. Chuyển đổi Light/Dark Mode

- Ứng dụng tự động theo chế độ sáng/tối của hệ thống
- **Windows:** Settings → Personalization → Colors → Choose your mode
- **Android:** Settings → Display → Dark theme
- **iOS:** Settings → Display & Brightness

## 🔧 Xử lý sự cố

### Lỗi: "Dịch vụ định vị đang bị tắt"

**Nguyên nhân:** GPS/Location services bị tắt

**Giải pháp:**
- **Windows:** Settings → Privacy → Location → On
- **Android:** Settings → Location → On
- **iOS:** Settings → Privacy → Location Services → On

### Lỗi: "Quyền truy cập vị trí bị từ chối"

**Nguyên nhân:** Người dùng từ chối quyền truy cập vị trí

**Giải pháp:**
1. **Cách 1:** Cấp quyền lại trong cài đặt:
   - **Windows:** Settings → Privacy → Location → Allow apps to access location
   - **Android:** Settings → Apps → Weather App → Permissions → Location
   - **iOS:** Settings → Privacy → Location Services → Weather App

2. **Cách 2:** Sử dụng tìm kiếm thành phố (icon 🔍)

### Lỗi: "Không thể tải dữ liệu thời tiết"

**Nguyên nhân có thể:**
1. API key chưa được kích hoạt (cần chờ 10-15 phút)
2. API key không hợp lệ
3. Không có kết nối Internet
4. Vượt quá giới hạn API (1000 calls/day với Free plan)

**Giải pháp:**
1. Kiểm tra kết nối Internet
2. Kiểm tra lại API key trong `lib/utils/constants.dart`
3. Chờ vài phút nếu API key mới tạo
4. Đăng ký API key mới nếu vượt giới hạn

### Lỗi: "Không tìm thấy thành phố"

**Nguyên nhân:** Tên thành phố không chính xác hoặc không tồn tại

**Giải pháp:**
- Kiểm tra lại chính tả
- Thử tên tiếng Anh: "Hanoi" thay vì "Hà Nội"
- Thêm mã quốc gia: "Hanoi,VN"

### Icon thời tiết không hiển thị

**Nguyên nhân:** Không có kết nối Internet để tải icon

**Giải pháp:**
- Kiểm tra kết nối Internet
- Icon mặc định (☀️) sẽ hiển thị nếu không tải được

## 📊 Giải thích các thông số thời tiết

### Nhiệt độ (Temperature)
- **°C (Celsius):** Độ C, đơn vị đo nhiệt độ
- **Cảm giác như (Feels like):** Nhiệt độ cảm nhận thực tế (tính cả độ ẩm và gió)
- **Min/Max:** Nhiệt độ thấp nhất/cao nhất trong ngày

### Độ ẩm (Humidity)
- **Đơn vị:** % (phần trăm)
- **Ý nghĩa:**
  - 30-50%: Khô
  - 50-70%: Thoải mái
  - 70-100%: Ẩm ướt

### Tốc độ gió (Wind Speed)
- **Đơn vị:** m/s (mét/giây)
- **Ý nghĩa:**
  - 0-5 m/s: Gió nhẹ
  - 5-10 m/s: Gió vừa
  - 10-20 m/s: Gió mạnh
  - >20 m/s: Gió rất mạnh

### Áp suất khí quyển (Pressure)
- **Đơn vị:** hPa (hectopascal)
- **Ý nghĩa:**
  - <1013 hPa: Áp suất thấp (có thể mưa)
  - 1013 hPa: Áp suất tiêu chuẩn
  - >1013 hPa: Áp suất cao (trời đẹp)

### Tầm nhìn xa (Visibility)
- **Đơn vị:** km (kilômét)
- **Ý nghĩa:**
  - <1 km: Sương mù dày đặc
  - 1-5 km: Sương mù
  - 5-10 km: Tốt
  - >10 km: Rất tốt

## 🎨 Giao diện

### Màn hình chính (Weather Screen)

1. **AppBar:**
   - Title: "Weather App"
   - Icon 🔍: Tìm kiếm thành phố
   - Icon 📍: Vị trí hiện tại

2. **Current Weather Card:**
   - Tên thành phố, quốc gia
   - Ngày giờ hiện tại
   - Icon thời tiết động
   - Nhiệt độ lớn
   - Min/Max nhiệt độ
   - Mô tả thời tiết
   - Cảm giác như

3. **Weather Details Card:**
   - Độ ẩm với icon 💧
   - Tốc độ gió với icon 💨
   - Áp suất với icon 🔍
   - Tầm nhìn xa với icon 👁️

4. **Forecast Card:**
   - Dự báo 5 ngày
   - Mỗi ngày: Thứ, Ngày/Tháng, Icon, Mô tả, Max/Min

## 🌍 Hỗ trợ đa nền tảng

### Windows Desktop ✅
- Chạy tốt trên Windows 10/11
- Không cần cấu hình thêm
- GPS sử dụng Windows Location API

### Web Browser ✅
- Chrome, Edge, Firefox, Safari
- Yêu cầu HTTPS để truy cập GPS
- Trình duyệt sẽ tự động yêu cầu quyền

### Android ✅
- Android 6.0 (API 23) trở lên
- Cần cấu hình permissions trong AndroidManifest.xml
- Hỗ trợ GPS và Network location

### iOS ✅
- iOS 11 trở lên
- Cần cấu hình permissions trong Info.plist
- Hỗ trợ GPS

## 💡 Mẹo sử dụng

1. **Tiết kiệm API calls:**
   - Không làm mới quá nhiều lần (giới hạn 1000 calls/day)
   - Sử dụng Pull to refresh khi cần

2. **Độ chính xác vị trí:**
   - Bật GPS để có vị trí chính xác nhất
   - Ngoài trời cho GPS chính xác hơn

3. **Tìm kiếm thông minh:**
   - Lưu lại các thành phố yêu thích
   - Tìm kiếm bằng tên tiếng Anh cho nhanh

4. **Xem dự báo:**
   - Cuộn xuống để xem dự báo 5 ngày
   - Lên kế hoạch dựa trên dự báo

## 📞 Liên hệ và hỗ trợ

**Sinh viên thực hiện:**
- Họ tên: Huỳnh Ngọc An Thuyên
- Lớp: 22IT
- Email: thuyenhna.22it@vku.udn.vn
- Trường: Đại học Công nghệ Thông tin và Truyền thông Việt - Hàn (VKU)

**Môn học:**
- Tên môn: Phát triển ứng dụng di động đa nền tảng (PTUDDNT)
- Năm học: 2024-2025 (Năm 4 - Học kỳ 1)
- Tuần: 7-8
- Bài tập: Project 6 - Weather App

## 📚 Tài liệu tham khảo

- **Flutter Documentation:** https://docs.flutter.dev/
- **OpenWeatherMap API:** https://openweathermap.org/api
- **Geolocator Package:** https://pub.dev/packages/geolocator
- **HTTP Package:** https://pub.dev/packages/http
- **Intl Package:** https://pub.dev/packages/intl

## 🔐 Bảo mật và Quyền riêng tư

- API Key được lưu trong source code (chỉ dùng cho học tập)
- Không lưu trữ vị trí người dùng
- Không thu thập dữ liệu cá nhân
- Quyền truy cập vị trí chỉ dùng khi cần thiết

## ⚖️ Giấy phép

Project này được phát triển cho mục đích học tập tại VKU.
Sử dụng OpenWeatherMap Free API (có giới hạn).

---

**Cập nhật lần cuối:** 2024-2025 (Tuần 7-8, HK1, Năm 4)

**Phiên bản:** 1.0.0

**Flutter:** 3.35.7 | **Dart:** 3.9.2
