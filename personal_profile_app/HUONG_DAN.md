# 🚀 Hướng Dẫn Nhanh - Personal Profile App

## ✅ Đã Hoàn Thành

Project đã được tạo thành công với đầy đủ các tính năng:

### 📁 Cấu Trúc Project
```
personal_profile_app/
├── lib/
│   ├── main.dart                 ✅ Entry point với theme toggle
│   ├── models/                   ✅ Data models
│   │   ├── user_profile.dart
│   │   ├── skill.dart
│   │   └── social_link.dart
│   ├── screens/                  ✅ Main screen
│   │   └── profile_screen.dart
│   ├── widgets/                  ✅ UI Components
│   │   ├── profile_header.dart
│   │   ├── info_section.dart
│   │   ├── skills_section.dart
│   │   └── social_links_section.dart
│   └── theme/                    ✅ Theme configuration
│       └── app_theme.dart
└── assets/images/                ✅ Nơi đặt ảnh profile
```

---

## 🎯 Cách Chạy App

### Option 1: Chạy trên Windows Desktop (Khuyến nghị)
```powershell
flutter run -d windows
```

### Option 2: Chạy trên Web Browser (Edge)
```powershell
flutter run -d edge
```

### Option 3: Chạy trên Android Emulator
```powershell
# Mở emulator trước, sau đó:
flutter run
```

---

## 🎨 Cách Tùy Chỉnh Thông Tin Của Bạn

### 1️⃣ Thay Đổi Thông Tin Cá Nhân

Mở file: `lib/models/user_profile.dart`

```dart
static UserProfile getSampleProfile() {
  return UserProfile(
    name: 'Nguyễn Văn A',           // ← Tên của bạn
    title: 'Flutter Developer',     // ← Chức danh
    bio: 'Mô tả về bạn...',         // ← Giới thiệu
    email: 'email@example.com',     // ← Email
    phone: '+84 123 456 789',       // ← Số điện thoại
    location: 'TP.HCM, Việt Nam',   // ← Địa chỉ
    birthday: '01/01/2000',         // ← Ngày sinh
    profileImage: 'assets/images/profile.jpg',
  );
}
```

### 2️⃣ Thay Đổi Kỹ Năng (Skills)

Mở file: `lib/models/skill.dart`

```dart
static List<Skill> getSampleSkills() {
  return [
    Skill(name: 'Flutter', level: 0.9),      // level từ 0.0 đến 1.0
    Skill(name: 'Dart', level: 0.85),
    Skill(name: 'Firebase', level: 0.75),
    // Thêm kỹ năng của bạn ở đây
  ];
}
```

### 3️⃣ Thay Đổi Liên Kết Mạng Xã Hội

Mở file: `lib/models/social_link.dart`

```dart
SocialLink(
  name: 'GitHub',
  url: 'https://github.com/username',  // ← URL của bạn
  icon: FontAwesomeIcons.github,
  color: const Color(0xFF181717),
),
```

### 4️⃣ Thêm Ảnh Profile

1. Tìm một ảnh đẹp của bạn (500x500 pixels tốt nhất)
2. Đổi tên thành `profile.jpg`
3. Đặt vào thư mục: `assets/images/profile.jpg`
4. Chạy lại app: `flutter run`

---

## 🎭 Tính Năng Đã Implement

### ✅ UI Components
- [x] Profile Header với ảnh đại diện tròn
- [x] Personal Information Section
- [x] Skills Section với progress bar
- [x] Social Links Section
- [x] Responsive layout

### ✅ Theme System
- [x] Light Mode (chế độ sáng)
- [x] Dark Mode (chế độ tối)
- [x] Toggle button để chuyển đổi
- [x] Animation khi chuyển đổi

### ✅ Widgets Sử Dụng
- [x] Column, Row, Card
- [x] ListTile
- [x] CircleAvatar
- [x] LinearProgressIndicator
- [x] InkWell (cho social links)

### ✅ Packages Đã Tích Hợp
- [x] google_fonts - Font chữ đẹp
- [x] font_awesome_flutter - Icon đa dạng
- [x] url_launcher - Mở links

---

## 🧪 Kiểm Tra & Test

### Kiểm tra lỗi code:
```powershell
flutter analyze
```

### Kiểm tra các thiết bị có sẵn:
```powershell
flutter devices
```

### Clean project (nếu gặp lỗi):
```powershell
flutter clean
flutter pub get
```

---

## 🎯 Những Gì Đã Học

### 1. Flutter Basics
- ✅ Project structure
- ✅ Widget tree
- ✅ StatefulWidget vs StatelessWidget
- ✅ Hot Reload/Restart

### 2. UI/UX
- ✅ Material Design 3
- ✅ Responsive layout
- ✅ Color schemes
- ✅ Typography

### 3. State Management
- ✅ setState() để cập nhật UI
- ✅ Passing data giữa widgets
- ✅ Theme switching

### 4. Code Organization
- ✅ Models
- ✅ Screens
- ✅ Widgets
- ✅ Theme configuration

---

## 📸 Screenshots

### Light Mode
- Background: Trắng sáng
- Primary color: Xanh dương
- Cards: Trắng với shadow nhẹ

### Dark Mode  
- Background: Xám đen
- Primary color: Xanh nhạt
- Cards: Xám đen với elevation cao hơn

---

## 🚀 Next Steps (Tuần 2)

Sau khi hoàn thành project này, bạn có thể:

1. ✨ Thêm animations (Hero, Fade, Slide)
2. 💾 Lưu theme preference với SharedPreferences
3. ✏️ Thêm chức năng edit profile
4. 📱 Test trên nhiều kích thước màn hình
5. 🎨 Customize theme colors theo ý thích

---

## 💡 Tips & Tricks

### Hot Reload (r)
- Nhấn `r` trong terminal khi app đang chạy
- Cập nhật UI ngay lập tức
- Không mất state

### Hot Restart (R)
- Nhấn `R` (chữ hoa) trong terminal
- Reset app hoàn toàn
- Dùng khi thay đổi logic lớn

### Debug Mode
- Press `p` - Toggle debug paint
- Press `o` - Toggle platform
- Press `z` - Toggle elevation

---

## ❓ Troubleshooting

### Lỗi: "Waiting for another flutter command to release the startup lock"
```powershell
# Xóa lock file:
taskkill /F /IM dart.exe
```

### Lỗi: Package not found
```powershell
flutter clean
flutter pub get
```

### Lỗi: Profile image không hiển thị
- Kiểm tra đường dẫn: `assets/images/profile.jpg`
- Kiểm tra pubspec.yaml có khai báo assets
- Chạy lại: `flutter clean` và `flutter run`

---

## 📞 Hỗ Trợ

Nếu gặp vấn đề:
1. Đọc error message trong terminal
2. Google error message đó
3. Xem Flutter documentation
4. Hỏi thầy/cô hoặc bạn bè

---

## 🎉 Chúc Mừng!

Bạn đã hoàn thành **Project 1: Personal Profile App**!

### Những gì bạn đã làm được:
✅ Tạo app Flutter hoàn chỉnh  
✅ Implement Dark/Light mode  
✅ Tạo responsive UI  
✅ Sử dụng nhiều widgets khác nhau  
✅ Tích hợp packages bên ngoài  
✅ Tổ chức code clean và professional  

### Tiếp theo:
📚 Project 2 của tuần 1 sẽ focus vào State Management sâu hơn!

---

**Good luck! 🚀**
