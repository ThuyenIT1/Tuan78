# ✅ CHECKLIST: TÙY CHỈNH APP CỦA BẠN

## 🎯 Làm Theo Từng Bước

### Bước 1: Thông Tin Cá Nhân ⏱️ 5 phút

**File:** `lib/models/user_profile.dart`

- [ ] Đổi `name` thành tên của bạn
- [ ] Đổi `title` thành chức danh của bạn (VD: "Flutter Developer", "Mobile Dev Student")
- [ ] Viết `bio` giới thiệu về bản thân (2-3 câu)
- [ ] Cập nhật `email` của bạn
- [ ] Cập nhật số `phone` của bạn
- [ ] Cập nhật `location` (thành phố, quốc gia)
- [ ] Cập nhật `birthday` của bạn

```dart
// VÍ DỤ:
name: 'Nguyễn Văn A',
title: 'Flutter Developer',
bio: 'Sinh viên năm 4 chuyên ngành CNTT, đam mê phát triển ứng dụng di động',
email: 'nguyenvana@gmail.com',
phone: '+84 901 234 567',
location: 'Nha Trang, Việt Nam',
birthday: '15/05/2003',
```

---

### Bước 2: Kỹ Năng (Skills) ⏱️ 5 phút

**File:** `lib/models/skill.dart`

- [ ] Xem danh sách skills mặc định
- [ ] Xóa skills không phù hợp
- [ ] Thêm skills của bạn
- [ ] Điều chỉnh level (0.0 = 0%, 1.0 = 100%)

```dart
// VÍ DỤ:
Skill(name: 'Flutter', level: 0.8),      // 80%
Skill(name: 'Java', level: 0.9),         // 90%
Skill(name: 'Python', level: 0.7),       // 70%
Skill(name: 'UI/UX Design', level: 0.6), // 60%
```

**Tips:**
- 0.9-1.0: Expert/Advanced
- 0.7-0.8: Intermediate
- 0.5-0.6: Beginner
- 0.3-0.4: Basic knowledge

---

### Bước 3: Social Links ⏱️ 5 phút

**File:** `lib/models/social_link.dart`

- [ ] Cập nhật URL GitHub của bạn
- [ ] Cập nhật URL LinkedIn của bạn
- [ ] Cập nhật URL Twitter của bạn (hoặc xóa nếu không có)
- [ ] Cập nhật URL Facebook của bạn
- [ ] Cập nhật URL Instagram của bạn

```dart
// VÍ DỤ:
SocialLink(
  name: 'GitHub',
  url: 'https://github.com/yourusername',  // ← Đổi đây
  icon: FontAwesomeIcons.github,
  color: const Color(0xFF181717),
),
```

**Không có account nào đó?**
- Xóa hoặc comment out SocialLink đó
- Hoặc để URL mẫu, sửa sau

---

### Bước 4: Ảnh Profile ⏱️ 5 phút

**Nơi đặt:** `assets/images/profile.jpg`

#### Option A: Có ảnh sẵn
- [ ] Chọn ảnh đẹp của bạn
- [ ] Crop thành hình vuông (500x500 tốt nhất)
- [ ] Đổi tên thành `profile.jpg`
- [ ] Copy vào `assets/images/`
- [ ] Chạy lại app: `flutter run`

#### Option B: Chưa có ảnh
- [ ] Tạm thời bỏ qua (app sẽ hiển thị icon mặc định)
- [ ] Thêm ảnh sau khi có
- [ ] Hoặc dùng ảnh từ internet tạm

**Tips:**
- Format: JPG hoặc PNG
- Size: 500x500 đến 1000x1000 pixels
- Nền đơn giản, rõ mặt

---

### Bước 5: Màu Sắc (Optional) ⏱️ 10 phút

**File:** `lib/theme/app_theme.dart`

#### Thay đổi màu chủ đạo:

```dart
// Light Mode
primary: Colors.blue.shade700,      // ← Đổi màu này
secondary: Colors.blue.shade400,    // ← Đổi màu này

// Các màu có thể dùng:
Colors.blue
Colors.green
Colors.purple
Colors.orange
Colors.red
Colors.teal
Colors.indigo
Colors.pink
```

- [ ] Chọn màu yêu thích
- [ ] Test Light mode
- [ ] Test Dark mode
- [ ] Điều chỉnh nếu cần

---

### Bước 6: Chạy App ⏱️ 2 phút

#### Chạy lần đầu:
```powershell
flutter run -d windows
```

- [ ] App chạy thành công
- [ ] Kiểm tra thông tin hiển thị đúng
- [ ] Test Dark/Light mode toggle
- [ ] Click vào social links (phải mở browser)

#### Nếu có lỗi:
```powershell
flutter clean
flutter pub get
flutter run -d windows
```

---

### Bước 7: Test Chức Năng ⏱️ 5 phút

- [ ] **Profile Header**
  - Ảnh hiển thị đúng (hoặc icon mặc định)
  - Tên hiển thị đúng
  - Title hiển thị đúng
  - Bio đọc được rõ

- [ ] **Personal Info**
  - Email đúng
  - Phone đúng
  - Location đúng
  - Birthday đúng

- [ ] **Skills**
  - Danh sách đầy đủ
  - Progress bars chính xác
  - Phần trăm hiển thị đúng

- [ ] **Social Links**
  - Tất cả links click được
  - Mở đúng website
  - Màu sắc phù hợp

- [ ] **Theme Toggle**
  - Button ở app bar hoạt động
  - Chuyển đổi smooth
  - Light mode đẹp
  - Dark mode đẹp

---

## 📱 Test Trên Nhiều Màn Hình

### Windows Desktop
- [ ] Resize window - check responsive
- [ ] Maximize - check layout
- [ ] Scroll - check all sections

### Web Browser (Optional)
```powershell
flutter run -d edge
```
- [ ] Desktop view (1920x1080)
- [ ] Tablet view (768x1024)
- [ ] Mobile view (375x667)

---

## 🎨 Tùy Chỉnh Nâng Cao (Optional)

### Thêm Skills Mới
```dart
Skill(name: 'Tên Skill', level: 0.75),
```

### Thêm Social Platform Mới
```dart
SocialLink(
  name: 'TikTok',
  url: 'https://tiktok.com/@yourusername',
  icon: FontAwesomeIcons.tiktok,
  color: const Color(0xFF000000),
),
```

### Đổi Font Chữ
```dart
// Trong app_theme.dart
textTheme: GoogleFonts.robotoTextTheme(...)  // Đổi 'poppins' → 'roboto'
```

**Fonts phổ biến:**
- poppins (hiện tại)
- roboto
- openSans
- lato
- montserrat
- inter

---

## ✅ Final Checklist

### Trước Khi Nộp/Demo
- [ ] Tất cả thông tin đã được cập nhật
- [ ] Ảnh profile đã thêm (hoặc để icon mặc định)
- [ ] App chạy không lỗi
- [ ] Light mode đẹp
- [ ] Dark mode đẹp
- [ ] Social links hoạt động
- [ ] Code đã format đẹp
- [ ] Đã test responsive

### Documentation
- [ ] Đọc README.md
- [ ] Đọc HUONG_DAN.md
- [ ] Hiểu cấu trúc project
- [ ] Biết cách customize

### Backup
- [ ] Commit code lên Git (nếu dùng)
- [ ] Backup folder project
- [ ] Screenshot app (Light + Dark mode)

---

## 🎯 Đánh Giá Bản Thân

### Beginner Level ⭐
- [ ] App chạy được
- [ ] Đổi được thông tin cơ bản
- [ ] Hiểu được cấu trúc project

### Intermediate Level ⭐⭐
- [ ] Thêm/xóa được skills
- [ ] Thêm/xóa được social links
- [ ] Đổi được màu theme
- [ ] Thêm được ảnh profile

### Advanced Level ⭐⭐⭐
- [ ] Tạo skills mới với data thật
- [ ] Customize UI theo ý thích
- [ ] Thêm được platforms mới
- [ ] Hiểu được theme system
- [ ] Có thể giải thích code

---

## 📸 Screenshots (Khuyến nghị)

Chụp screenshots để nộp/báo cáo:

- [ ] Light mode - Full screen
- [ ] Dark mode - Full screen
- [ ] Profile header close-up
- [ ] Skills section
- [ ] Social links section

**Cách chụp:**
- Windows: `Win + Shift + S`
- Lưu vào folder `screenshots/`

---

## 🎉 Hoàn Thành!

Khi đã tick ✅ tất cả các mục quan trọng, bạn đã:

✅ Hoàn thành Project 1  
✅ Học được Flutter cơ bản  
✅ Tạo được app riêng  
✅ Sẵn sàng cho Project 2  

**Good job! Keep learning! 🚀**

---

## 💡 Next Steps

1. Show app cho bạn bè/gia đình
2. Post lên mạng xã hội (nếu muốn)
3. Học tiếp Project 2
4. Improve app này trong tương lai

---

*Checklist created: 29/10/2025*  
*For: Personal Profile App*  
*Difficulty: ⭐ Beginner Friendly*
