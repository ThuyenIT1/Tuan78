# 📱 Hướng Dẫn Sử Dụng Chat UI Clone

Tài liệu hướng dẫn đầy đủ cho Project 4 - Chat UI Clone bằng tiếng Việt.

## 📋 Mục Lục
1. [Giới Thiệu](#giới-thiệu)
2. [Cài Đặt](#cài-đặt)
3. [Chạy Ứng Dụng](#chạy-ứng-dụng)
4. [Hướng Dẫn Sử Dụng](#hướng-dẫn-sử-dụng)
5. [Tính Năng Chi Tiết](#tính-năng-chi-tiết)
6. [Tùy Chỉnh](#tùy-chỉnh)
7. [Xử Lý Lỗi](#xử-lý-lỗi)

## 🎯 Giới Thiệu

**Chat UI Clone** là ứng dụng chat giống Messenger/WhatsApp được xây dựng bằng Flutter. Dự án này tập trung vào:

- **Layout phức tạp**: Kết hợp Row, Column, Container
- **Scrolling**: ListView với tự động cuộn xuống tin nhắn mới
- **Dynamic UI**: Bubble chat thay đổi dựa theo người gửi
- **Theme**: Chế độ sáng/tối

### Thông Tin Dự Án
- **Môn học**: PTUDDNT - Phát triển ứng dụng di động
- **Trường**: VKU (Đại học CNTT&TT Việt - Hàn)
- **Sinh viên**: Huỳnh Ngọc An Thuyên
- **Email**: thuyenhna.22it@vku.udn.vn
- **Tuần**: 7-8

## 💻 Cài Đặt

### Yêu Cầu Hệ Thống
- Flutter SDK 3.35.7 trở lên
- Dart 3.9.2 trở lên
- Windows 10/11, macOS, hoặc Linux
- Visual Studio Code hoặc Android Studio

### Các Bước Cài Đặt

#### Bước 1: Kiểm tra Flutter
```bash
flutter --version
```

Kết quả mong đợi:
```
Flutter 3.35.7 • channel stable
Dart 3.9.2
```

#### Bước 2: Di chuyển vào thư mục dự án
```bash
cd "d:\VKU\Nam 4 HK 1\PTUDDNT\Tuan78\chat_ui_app"
```

#### Bước 3: Cài đặt dependencies
```bash
flutter pub get
```

Các package được cài đặt:
- `intl: ^0.20.2` - Định dạng ngày giờ

#### Bước 4: Kiểm tra thiết bị khả dụng
```bash
flutter devices
```

## 🚀 Chạy Ứng Dụng

### Chạy Trên Web (Khuyến nghị cho demo nhanh)

#### Microsoft Edge:
```bash
flutter run -d edge
```

#### Google Chrome:
```bash
flutter run -d chrome
```

### Chạy Trên Windows Desktop
```bash
flutter run -d windows
```

### Chạy Trên Android
```bash
# Khởi động emulator trước, sau đó:
flutter run
```

### Hot Reload (Trong khi app đang chạy)
- Nhấn `r` trong terminal để reload
- Nhấn `R` để restart
- Nhấn `q` để thoát

## 📖 Hướng Dẫn Sử Dụng

### Giao Diện Chính

#### 1. App Bar (Thanh tiêu đề)
- **Avatar & Tên**: Hiển thị người đang chat
- **Trạng thái**: "Đang hoạt động" (xanh lá) hoặc "Offline" (xám)
- **Nút gọi điện** 📞: Tính năng đang phát triển
- **Nút video call** 📹: Tính năng đang phát triển
- **Nút thông tin** ℹ️: Tính năng đang phát triển

#### 2. Khu Vực Tin Nhắn
- **Tin nhắn đã gửi**: Màu xanh dương, hiển thị bên phải
- **Tin nhắn nhận được**: Màu xám (sáng) / xám đậm (tối), hiển thị bên trái
- **Avatar**: Hiển thị ở cạnh mỗi tin nhắn
- **Thời gian**: Format HH:mm (ví dụ: 14:30)

#### 3. Thanh Nhập Liệu (Phía dưới)
- **Nút (+)**: Đính kèm file (đang phát triển)
- **Ô nhập văn bản**: Gõ tin nhắn, hỗ trợ nhiều dòng
- **Nút emoji** 😊: Chọn emoji (đang phát triển)
- **Nút gửi** ➤: Hiển thị khi có text
- **Nút like** 👍: Hiển thị khi ô input trống

#### 4. Nút Chuyển Theme (FAB nhỏ)
- Vị trí: Góc phải dưới (phía trên thanh input)
- Nhấn để chuyển giữa Light ☀️ và Dark 🌙

### Cách Gửi Tin Nhắn

#### Phương pháp 1: Nhấn nút Send
1. Gõ tin nhắn vào ô input
2. Nhấn nút **Send** (mũi tên)
3. Tin nhắn xuất hiện bên phải với màu xanh
4. Sau 1 giây, nhận được tin trả lời tự động

#### Phương pháp 2: Nhấn Enter
1. Gõ tin nhắn
2. Nhấn **Enter** trên bàn phím
3. Tin nhắn được gửi tự động

#### Phương pháp 3: Gửi Like nhanh
1. Để trống ô input
2. Nhấn nút **👍** (thumbs up)
3. Emoji 👍 được gửi ngay lập tức

### Tin Nhắn Tự Động Trả Lời

Hệ thống sẽ tự động trả lời dựa trên nội dung:

| Bạn gửi | Bot trả lời |
|---------|------------|
| "chào", "hello", "hi" | "Chào bạn! 😊" |
| "khỏe" | "Mình khỏe, cảm ơn bạn!" |
| "cảm ơn", "thanks" | "Không có gì! 😊" |
| "👍" | "👍" |
| Tin khác | Random: "Thật sao? 😮", "Mình hiểu rồi!", v.v. |

## ✨ Tính Năng Chi Tiết

### 1. Message Bubbles (Bong bóng chat)

#### Sent Messages (Tin đã gửi)
- **Vị trí**: Bên phải màn hình
- **Màu nền**: Xanh Messenger (#0084FF)
- **Màu chữ**: Trắng
- **Avatar**: Bên phải bubble, chữ "Me"
- **Bo góc**: 
  - Top-left: 18px
  - Top-right: 18px
  - Bottom-left: 18px
  - Bottom-right: 4px (gọn)

#### Received Messages (Tin nhận được)
- **Vị trí**: Bên trái màn hình
- **Màu nền**: 
  - Light: Xám nhạt (#E4E6EB)
  - Dark: Xám đậm (#3A3B3C)
- **Màu chữ**: Đen (light) / Trắng (dark)
- **Avatar**: Bên trái bubble, chữ "U"
- **Bo góc**:
  - Top-left: 18px
  - Top-right: 18px
  - Bottom-left: 4px (gọn)
  - Bottom-right: 18px

### 2. Scrolling Behavior

#### Auto-Scroll
- Tự động cuộn xuống dưới cùng khi:
  - Mở app lần đầu
  - Gửi tin nhắn mới
  - Nhận tin nhắn mới
- Animation: 300ms, Curve.easeOut

#### Manual Scroll
- Vuốt lên/xuống để xem tin cũ
- Tự động snap về dưới khi có tin mới

### 3. Theme System

#### Light Theme (Sáng)
```
Background: Trắng (#FFFFFF)
App Bar: Trắng với chữ đen
Sent Bubble: Xanh (#0084FF)
Received Bubble: Xám nhạt (#E4E6EB)
Input Field: Xám nhạt (#F0F2F5)
```

#### Dark Theme (Tối)
```
Background: Đen (#18191A)
App Bar: Xám đậm (#242526) với chữ trắng
Sent Bubble: Xanh (#0084FF)
Received Bubble: Xám đậm (#3A3B3C)
Input Field: Xám đậm (#3A3B3C)
```

### 4. Input Field States

#### Empty State (Trống)
- Hiển thị nút **👍 Like**
- Placeholder: "Aa"
- Tất cả nút phụ đều hiện

#### Has Text State (Có text)
- Nút Like → Nút Send
- Màu nút Send: Primary blue
- Có thể gửi bằng Enter

#### Multi-line Support
- Tự động mở rộng khi gõ nhiều dòng
- Không giới hạn số dòng
- Giao diện responsive

## 🔧 Tùy Chỉnh

### 1. Thay Đổi Màu Sắc Bubble

File: `lib/theme/app_theme.dart`

```dart
// Màu bubble đã gửi (luôn xanh)
static const Color sentBubbleColor = Color(0xFF0084FF);

// Màu bubble nhận - Light theme
static const Color receivedBubbleColor = Color(0xFFE4E6EB);

// Màu bubble nhận - Dark theme
static const Color darkReceivedBubbleColor = Color(0xFF3A3B3C);
```

**Ví dụ thay đổi:**
```dart
// Đổi sang màu xanh lá WhatsApp
static const Color sentBubbleColor = Color(0xFF25D366);
```

### 2. Chỉnh Sửa Tin Nhắn Mẫu

File: `lib/screens/chat_screen.dart`

Tìm hàm `_loadMockMessages()`:

```dart
void _loadMockMessages() {
  final now = DateTime.now();
  setState(() {
    _messages.addAll([
      Message(
        id: '1',
        text: 'Tin nhắn của bạn ở đây',
        timestamp: now.subtract(const Duration(minutes: 30)),
        isSentByMe: false,  // false = nhận, true = gửi
      ),
      // Thêm tin nhắn khác...
    ]);
  });
}
```

### 3. Thay Đổi Thông Tin User

File: `lib/screens/chat_screen.dart`

Tìm biến `_otherUser`:

```dart
final ChatUser _otherUser = ChatUser(
  id: '1',
  name: 'Tên Người Dùng',  // Thay tên ở đây
  avatarUrl: 'https://i.pravatar.cc/150?img=1',
  isOnline: true,  // true = online, false = offline
);
```

### 4. Tùy Chỉnh Auto-Reply

File: `lib/screens/chat_screen.dart`

Tìm hàm `_generateAutoReply()`:

```dart
String _generateAutoReply(String message) {
  final lowerCase = message.toLowerCase();
  
  // Thêm logic tùy chỉnh
  if (lowerCase.contains('từ khóa của bạn')) {
    return 'Câu trả lời của bạn';
  }
  
  // Thêm các điều kiện khác...
}
```

### 5. Thay Đổi Thời Gian Trả Lời

File: `lib/screens/chat_screen.dart`

Tìm `Future.delayed`:

```dart
// Thay đổi từ 1 giây sang 2 giây
Future.delayed(const Duration(seconds: 2), () {
  // ...
});
```

### 6. Tùy Chỉnh Kích Thước Avatar

File: `lib/widgets/message_bubble.dart`

```dart
CircleAvatar(
  radius: 16,  // Thay đổi kích thước (mặc định: 16)
  // ...
)
```

## ❗ Xử Lý Lỗi

### Lỗi 1: `flutter: command not found`
**Nguyên nhân**: Flutter chưa được thêm vào PATH

**Giải pháp**:
```bash
# Kiểm tra Flutter path
where flutter

# Thêm Flutter vào PATH (Windows)
setx PATH "%PATH%;C:\path\to\flutter\bin"
```

### Lỗi 2: `pub get failed`
**Nguyên nhân**: Kết nối mạng hoặc cache bị lỗi

**Giải pháp**:
```bash
# Xóa cache
flutter pub cache repair

# Thử lại
flutter pub get
```

### Lỗi 3: Không thấy thiết bị
**Nguyên nhân**: Thiết bị chưa được kích hoạt

**Giải pháp**:
```bash
# Kiểm tra thiết bị
flutter devices

# Kích hoạt web
flutter config --enable-web

# Kích hoạt Windows desktop
flutter config --enable-windows-desktop
```

### Lỗi 4: Hot reload không hoạt động
**Nguyên nhân**: Lỗi syntax hoặc state không đồng bộ

**Giải pháp**:
```bash
# Restart app (trong terminal đang chạy)
# Nhấn R (viết hoa)

# Hoặc dừng và chạy lại
flutter run -d edge
```

### Lỗi 5: Theme không thay đổi
**Nguyên nhân**: State không được rebuild

**Giải pháp**:
- Đảm bảo `_toggleTheme()` gọi `setState()`
- Kiểm tra `themeMode` được truyền đúng

### Lỗi 6: Tin nhắn không hiển thị
**Nguyên nhân**: ListView chưa rebuild hoặc lỗi data

**Giải pháp**:
```dart
// Đảm bảo setState() được gọi khi thêm message
setState(() {
  _messages.add(newMessage);
});

// Kiểm tra ListView.builder itemCount
itemCount: _messages.length,  // Phải có
```

### Lỗi 7: ScrollController error
**Nguyên nhân**: Controller chưa attached hoặc bị dispose

**Giải pháp**:
```dart
void _scrollToBottom() {
  if (_scrollController.hasClients) {  // Kiểm tra trước
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}
```

## 🧪 Kiểm Tra Chức Năng

### Checklist Kiểm Tra

#### UI/Layout
- [ ] App bar hiển thị đúng với avatar, tên, status
- [ ] Bubble chat căn phải (sent) và trái (received)
- [ ] Avatar hiển thị ở vị trí đúng
- [ ] Thời gian format HH:mm chính xác
- [ ] Input field ở vị trí cố định phía dưới

#### Tính Năng
- [ ] Gõ và gửi tin nhắn thành công
- [ ] Nhấn Enter để gửi hoạt động
- [ ] Nút Like xuất hiện khi input trống
- [ ] Nhấn Like gửi emoji 👍
- [ ] Nhận tin trả lời sau 1 giây
- [ ] Auto-scroll xuống tin mới nhất

#### Theme
- [ ] Nhấn FAB chuyển theme thành công
- [ ] Màu sắc thay đổi đúng (bubble, background, text)
- [ ] Icon theme button thay đổi (sun/moon)
- [ ] Theme lưu trong phiên làm việc

#### Scrolling
- [ ] Tự động scroll down khi mở app
- [ ] Tự động scroll down khi gửi tin
- [ ] Có thể scroll up xem tin cũ
- [ ] Animation smooth (300ms)

#### Edge Cases
- [ ] Gửi tin nhắn rất dài (multi-line)
- [ ] Gửi nhiều tin liên tiếp
- [ ] Input field resize đúng với nội dung
- [ ] Không crash khi gửi emoji

## 📊 Cấu Trúc Code

### Models

#### `message.dart`
```dart
class Message {
  final String id;           // UUID hoặc timestamp
  final String text;         // Nội dung tin nhắn
  final DateTime timestamp;  // Thời gian gửi
  final bool isSentByMe;    // Phân biệt gửi/nhận
  final String? imageUrl;   // URL ảnh (optional)
}
```

#### `chat_user.dart`
```dart
class ChatUser {
  final String id;          // Unique user ID
  final String name;        // Tên hiển thị
  final String avatarUrl;   // URL avatar
  final bool isOnline;      // Trạng thái online
  final String? lastSeen;   // Thời gian online cuối
}
```

### Widgets

#### `message_bubble.dart`
- Nhận `Message` object
- Render bubble dựa theo `isSentByMe`
- Hiển thị avatar, text, timestamp
- Tự động điều chỉnh màu theo theme

#### `message_input.dart`
- Quản lý `TextEditingController`
- State: `_hasText` để đổi button
- Emit event `onSendMessage` khi gửi
- Support enter key và multi-line

### Screens

#### `chat_screen.dart`
- Quản lý danh sách `_messages`
- `ScrollController` cho auto-scroll
- Load mock data trong `initState`
- Xử lý gửi tin và auto-reply
- Render AppBar với user info

### Theme

#### `app_theme.dart`
- Định nghĩa `lightTheme` và `darkTheme`
- Helper methods cho bubble colors
- Material 3 design
- Consistent color scheme

## 📚 Tài Liệu Tham Khảo

### Flutter Official Docs
- [ListView Widget](https://api.flutter.dev/flutter/widgets/ListView-class.html)
- [Row & Column](https://docs.flutter.dev/ui/layout)
- [Container](https://api.flutter.dev/flutter/widgets/Container-class.html)
- [Theme Data](https://api.flutter.dev/flutter/material/ThemeData-class.html)

### Packages
- [intl Package](https://pub.dev/packages/intl) - Date formatting

### Design References
- [Material Design](https://material.io/design)
- [Messenger Design System](https://www.facebook.com/brand/resources/messenger/)
- [WhatsApp UI Patterns](https://www.whatsapp.com/)

## 💡 Tips & Tricks

### Performance
1. Sử dụng `ListView.builder` thay vì `ListView` với children
2. Giới hạn số tin nhắn hiển thị (pagination)
3. Optimize image loading với `CachedNetworkImage`

### UX Best Practices
1. Luôn có visual feedback khi user action
2. Smooth animation cho scroll
3. Clear state differentiation (sent vs received)
4. Accessible color contrast

### Code Organization
1. Tách widget nhỏ (SRP - Single Responsibility)
2. Constants vào file riêng
3. Models có JSON serialization
4. Theme centralized

## 🎓 Mục Tiêu Học Tập

Sau khi hoàn thành project, bạn sẽ:

✅ Hiểu cách xây dựng layout phức tạp với Row, Column, Container  
✅ Thành thạo ListView.builder và ScrollController  
✅ Quản lý state với StatefulWidget và setState  
✅ Implement theme system với Material 3  
✅ Xử lý user input và keyboard events  
✅ Format date/time với intl package  
✅ Tạo responsive UI cho nhiều màn hình  
✅ Debug và fix common Flutter issues  

## 🆘 Hỗ Trợ

Nếu gặp vấn đề:
1. Đọc phần [Xử Lý Lỗi](#xử-lý-lỗi)
2. Kiểm tra [Testing Checklist](#kiểm-tra-chức-năng)
3. Xem Flutter logs: `flutter logs`
4. Stack trace: Terminal sẽ hiển thị chi tiết lỗi

## 📝 Ghi Chú Bổ Sung

- Project này dùng mock data, không connect backend thật
- Auto-reply là logic đơn giản, không dùng AI
- Emoji picker và file attachment là tính năng tương lai
- Performance tốt với ~100 tin nhắn, nên pagination nếu nhiều hơn

---

**Chúc bạn thành công với Chat UI Clone! 🚀**

**Sinh viên**: Huỳnh Ngọc An Thuyên  
**Email**: thuyenhna.22it@vku.udn.vn  
**Trường**: VKU - ĐHCNTT&TT Việt - Hàn  
**Môn**: PTUDDNT - Phát triển ứng dụng di động
