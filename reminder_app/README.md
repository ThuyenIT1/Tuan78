# Reminder App 🔔

Ứng dụng nhắc nhở thông minh với local notifications và lập lịch tự động.

## 🎯 Tính năng

- ✅ **Tạo nhắc nhở**: Thêm nhắc nhở với tiêu đề, mô tả, ngày giờ
- ✅ **DateTimePicker**: Chọn ngày giờ với date picker và time picker
- ✅ **Local Notifications**: Thông báo đúng giờ với `flutter_local_notifications`
- ✅ **Lặp lại**: Hỗ trợ lặp lại hàng ngày, tuần, tháng, năm
- ✅ **Quản lý nhắc nhở**: Sửa, xóa, đánh dấu hoàn thành
- ✅ **Phân loại**: Tab Tất cả, Đang chờ, Hoàn thành, Hôm nay
- ✅ **Badge count**: Hiển thị số lượng nhắc nhở ở mỗi tab
- ✅ **Tình trạng nhắc nhở**: 
  - 🔵 Sắp tới (màu xanh)
  - 🟠 Hôm nay (màu cam)
  - 🔴 Quá hạn (màu đỏ)
  - ⚪ Đã hoàn thành (màu xám)
- ✅ **Dark Mode**: Hỗ trợ chế độ sáng/tối tự động
- ✅ **Persistence**: Lưu trữ với SharedPreferences

## 🛠 Công nghệ sử dụng

- **Flutter 3.35.7** / **Dart 3.9.2**
- **flutter_local_notifications ^19.5.0**: Local notifications với timezone
- **timezone ^0.10.1**: Xử lý timezone cho scheduled notifications
- **shared_preferences ^2.5.3**: Lưu trữ reminders local
- **intl ^0.20.2**: Format ngày giờ tiếng Việt

## 📁 Cấu trúc dự án

```
lib/
├── models/
│   └── reminder.dart              # Model Reminder với RepeatInterval enum
├── services/
│   ├── notification_service.dart  # Quản lý notifications và scheduling
│   └── reminder_service.dart      # CRUD operations cho reminders
├── screens/
│   ├── home_screen.dart           # Màn hình chính với tabs
│   └── add_edit_reminder_screen.dart # Màn hình thêm/sửa reminder
├── widgets/
│   └── reminder_card.dart         # Card hiển thị reminder
└── main.dart                       # Entry point
```

## 🚀 Cài đặt

1. **Clone repository**:
```bash
git clone [repository-url]
cd reminder_app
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
- `RECEIVE_BOOT_COMPLETED`: Khôi phục notifications sau reboot
- `SCHEDULE_EXACT_ALARM`: Schedule chính xác (Android 12+)
- `USE_EXACT_ALARM`: Sử dụng exact alarm
- `POST_NOTIFICATIONS`: Hiển thị notifications (Android 13+)
- `VIBRATE`: Rung khi có notification
- `WAKE_LOCK`: Đánh thức thiết bị

### iOS (ios/Runner/Info.plist)

iOS tự động yêu cầu quyền notification khi app khởi động.

## 📱 Hướng dẫn sử dụng

### 1. Thêm nhắc nhở mới
- Nhấn nút **+** (FAB) ở góc dưới
- Nhập **tiêu đề** (bắt buộc)
- Nhập **mô tả** (tùy chọn)
- Chọn **ngày** bằng cách nhấn vào card "Ngày"
- Chọn **giờ** bằng cách nhấn vào card "Giờ"
- Bật **Lặp lại** nếu muốn (Hàng ngày/tuần/tháng/năm)
- Nhấn **Tạo nhắc nhở**

### 2. Sửa nhắc nhở
- Nhấn vào nhắc nhở cần sửa
- Thay đổi thông tin
- Nhấn **Cập nhật**

### 3. Đánh dấu hoàn thành
- Nhấn vào **checkbox** bên trái reminder card
- Nhắc nhở sẽ chuyển sang màu xám và gạch ngang
- Notification sẽ bị hủy

### 4. Xóa nhắc nhở
- **Xóa một**: Nhấn icon **thùng rác** ở góc phải reminder card
- **Xóa tất cả đã hoàn thành**: Vào tab "Hoàn thành" → nhấn icon **delete_sweep**

### 5. Phân loại nhắc nhở
- **Tất cả**: Hiển thị tất cả reminders
- **Đang chờ**: Chỉ reminders chưa hoàn thành
- **Hoàn thành**: Chỉ reminders đã hoàn thành
- **Hôm nay**: Chỉ reminders của hôm nay

### 6. Test notification
- Nhấn menu **⋮** trên AppBar
- Chọn **Test Notification**
- Notification sẽ hiển thị ngay lập tức

## 🔔 Notification Features

### Scheduled Notifications
- Notifications được schedule chính xác theo thời gian đặt
- Hỗ trợ **exact alarm** trên Android 12+
- Tự động khởi động lại sau reboot

### Repeating Notifications
- **Hàng ngày**: Lặp lại cùng giờ mỗi ngày
- **Hàng tuần**: Lặp lại cùng thứ và giờ mỗi tuần
- **Hàng tháng**: Lặp lại cùng ngày và giờ mỗi tháng
- **Hàng năm**: Lặp lại cùng ngày tháng mỗi năm

### Notification Channels (Android)
- **Channel ID**: `reminder_channel`
- **Channel Name**: `Reminders`
- **Importance**: High
- **Priority**: High
- **Sound**: Enabled
- **Vibration**: Enabled

## 🎨 Tính năng UI/UX

- **Material Design 3**: Giao diện hiện đại
- **Color Coding**: Màu sắc theo trạng thái
  - Xanh: Sắp tới
  - Cam: Hôm nay
  - Đỏ: Quá hạn
  - Xám: Hoàn thành
- **Badge Count**: Số lượng ở mỗi tab
- **Checkbox**: Đánh dấu hoàn thành nhanh
- **Swipe Refresh**: Kéo xuống để refresh
- **Empty States**: Hiển thị gợi ý khi trống
- **Confirmation Dialogs**: Xác nhận trước khi xóa
- **Dark Mode**: Tự động theo system theme

## 📝 Technical Details

### Timezone Handling
```dart
// Initialize timezone database
tz.initializeTimeZones();
// Set local timezone for Vietnam
tz.setLocalLocation(tz.getLocation('Asia/Ho_Chi_Minh'));
```

### Scheduling Algorithm
```dart
// One-time notification
await _notifications.zonedSchedule(
  id, title, body, scheduledDate, details,
  androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
  uiLocalNotificationDateInterpretation: 
    UILocalNotificationDateInterpretation.absoluteTime,
);

// Repeating notification
await _notifications.zonedSchedule(
  id, title, body, scheduledDate, details,
  androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
  matchDateTimeComponents: DateTimeComponents.time, // for daily
);
```

### Data Persistence
- Reminders lưu dạng JSON trong SharedPreferences
- Tự động sort theo scheduled time
- Validate scheduled time phải là tương lai

## 🧪 Testing

### Test Notifications
1. Nhấn menu **⋮** → **Test Notification**
2. Notification hiển thị ngay lập tức
3. Kiểm tra sound, vibration, appearance

### Test Scheduled Reminders
1. Tạo reminder 1-2 phút sau
2. Minimize app
3. Đợi notification xuất hiện
4. Kiểm tra title, body, actions

### Test Repeating
1. Tạo reminder lặp hàng ngày
2. Kiểm tra trong **Pending Notifications**
3. Xác nhận schedule đúng interval

## 🔧 Xử lý lỗi

- **Past time**: Không cho phép tạo reminder quá khứ
- **Permission denied**: iOS tự động xử lý, Android request runtime
- **Notification not showing**: Check permissions và exact alarm settings
- **Persistence fail**: Fallback gracefully, không crash app

## 👨‍🎓 Thông tin sinh viên

- **Họ và tên**: Huỳnh Ngọc An Thuyên
- **Email**: thuyenhna.22it@vku.udn.vn
- **Trường**: Đại học Công nghệ Thông tin - VKU
- **Lớp**: 22IT
- **Môn học**: Phát triển ứng dụng di động nền tảng (PTUDDNT)
- **Thời gian**: Năm 4 HK1 - Tuần 7-8
- **Project**: 9/10 - Reminder App (Notifications)

## 📄 License

This project is for educational purposes.

---

**Made with ❤️ using Flutter & flutter_local_notifications**
