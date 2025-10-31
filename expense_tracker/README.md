# Expense Tracker

Ứng dụng quản lý chi tiêu cá nhân với lưu trữ offline (Hive) và biểu đồ thống kê (fl_chart).

## Tính năng

- ✅ Thêm, sửa, xóa chi tiêu
- ✅ Phân loại theo 8 danh mục: Ăn uống, Đi lại, Mua sắm, Giải trí, Học tập, Y tế, Hóa đơn, Khác
- ✅ Lưu trữ offline với Hive (NoSQL local database)
- ✅ Xem chi tiêu theo tháng
- ✅ Biểu đồ tròn thống kê chi tiêu theo danh mục
- ✅ Tính tổng chi tiêu và số giao dịch
- ✅ Ghi chú cho từng khoản chi
- ✅ Giao diện Material Design 3
- ✅ Hỗ trợ Dark Mode
- ✅ Định dạng tiền tệ và ngày tháng tiếng Việt

## Công nghệ sử dụng

- **Flutter 3.35.7** / **Dart 3.9.2**
- **Packages:**
  - `hive` ^2.2.3 - NoSQL database offline
  - `hive_flutter` ^1.1.0 - Hive cho Flutter
  - `fl_chart` ^1.1.1 - Biểu đồ thống kê
  - `intl` ^0.20.2 - Định dạng ngày tháng và tiền tệ
  - `build_runner` & `hive_generator` - Code generation

## Cấu trúc thư mục

```
lib/
├── models/
│   ├── expense.dart          # Model chi tiêu (Hive)
│   └── expense.g.dart        # Generated Hive adapter
├── services/
│   └── expense_service.dart  # Service quản lý CRUD
├── screens/
│   ├── home_screen.dart      # Màn hình chính (TabBar)
│   └── add_expense_screen.dart  # Thêm/Sửa chi tiêu
├── widgets/
│   ├── expense_card.dart     # Card hiển thị chi tiêu
│   └── category_pie_chart.dart  # Biểu đồ tròn thống kê
├── utils/
│   └── constants.dart        # Danh mục, màu sắc, icons
└── main.dart                 # Entry point
```

## Cài đặt và chạy

### 1. Clone project

### 2. Cài đặt dependencies

```bash
flutter pub get
```

### 3. Generate Hive adapter (Nếu cần)

```bash
flutter pub run build_runner build
```

### 4. Chạy ứng dụng

#### Windows Desktop
```bash
flutter run -d windows
```

#### Web Browser
```bash
flutter run -d chrome
# hoặc
flutter run -d edge
```

#### Android
```bash
flutter run -d android
```

#### iOS
```bash
flutter run -d ios
```

## Hướng dẫn sử dụng

### 1. Thêm chi tiêu mới

1. Click nút **"Thêm chi tiêu"** (FAB ở góc dưới phải)
2. Điền thông tin:
   - **Tiêu đề:** Tên khoản chi (bắt buộc)
   - **Số tiền:** Số tiền chi (bắt buộc, chỉ số)
   - **Danh mục:** Chọn từ 8 danh mục
   - **Ngày:** Chọn ngày chi tiêu
   - **Ghi chú:** Mô tả thêm (tùy chọn)
3. Click **"Thêm chi tiêu"**

### 2. Xem danh sách chi tiêu

- **Tab "Danh sách":** Hiển thị tất cả chi tiêu trong tháng
- Sắp xếp theo ngày mới nhất
- Hiển thị: Icon danh mục, tiêu đề, danh mục, ngày, ghi chú, số tiền
- Click vào card để chỉnh sửa
- Click nút xóa (🗑️) để xóa

### 3. Xem thống kê

- **Tab "Thống kê":** Biểu đồ tròn chi tiêu theo danh mục
- Hiển thị phần trăm và số tiền cho mỗi danh mục
- Màu sắc khác nhau cho từng danh mục
- Tổng chi tiêu và số giao dịch ở header

### 4. Chuyển tháng

- Click **◀️** để xem tháng trước
- Click **▶️** để xem tháng sau (không được vượt tháng hiện tại)
- Tháng hiện tại hiển thị ở header

### 5. Chỉnh sửa chi tiêu

1. Click vào card chi tiêu trong danh sách
2. Sửa thông tin cần thay đổi
3. Click **"Cập nhật"**

### 6. Xóa chi tiêu

1. Click nút xóa (🗑️) trên card
2. Xác nhận xóa trong dialog
3. Chi tiêu sẽ bị xóa vĩnh viễn

## 8 Danh mục chi tiêu

| Danh mục | Icon | Màu sắc | Ví dụ |
|----------|------|---------|-------|
| 🍽️ Ăn uống | Restaurant | Cam | Ăn sáng, cà phê, nhà hàng |
| 🚗 Đi lại | Car | Xanh dương | Xăng xe, taxi, grab |
| 🛍️ Mua sắm | Shopping Bag | Hồng | Quần áo, giày dép, mỹ phẩm |
| 🎬 Giải trí | Movie | Tím | Xem phim, cafe, du lịch |
| 📚 Học tập | School | Xanh lá | Sách, khóa học, học phí |
| 🏥 Y tế | Hospital | Đỏ | Thuốc, khám bệnh, bảo hiểm |
| 📄 Hóa đơn | Receipt | Nâu | Điện, nước, internet, điện thoại |
| ⚙️ Khác | More | Xám | Chi tiêu khác |

## Tính năng kỹ thuật

### Hive Database
- **NoSQL local database** không cần backend
- **Type-safe** với code generation
- **Nhanh** và hiệu quả
- **Zero config** - không cần setup server
- Dữ liệu lưu ở: `<app_dir>/hive/expenses.hive`

### fl_chart
- **PieChart:** Biểu đồ tròn với màu sắc tùy chỉnh
- **Tương tác:** Hiển thị phần trăm khi hover
- **Legend:** Chú thích với icon và số tiền

### Features
- **CRUD đầy đủ:** Create, Read, Update, Delete
- **Filter theo tháng:** Xem chi tiêu từng tháng
- **Thống kê:** Tổng chi tiêu, số giao dịch, chi tiêu theo danh mục
- **Validation:** Kiểm tra input trước khi lưu
- **Confirmation dialog:** Xác nhận trước khi xóa

## Screenshots

### Light Mode
- **Danh sách:** Card chi tiêu với icon màu sắc
- **Thống kê:** Biểu đồ tròn đầy màu sắc
- **Thêm chi tiêu:** Form nhập liệu đầy đủ

### Dark Mode
- Tự động chuyển theo hệ thống
- Màu sắc tối cho mắt

## Xử lý lỗi

- ✅ Validation form đầy đủ
- ✅ Xử lý lỗi khi lưu/xóa dữ liệu
- ✅ Thông báo SnackBar cho người dùng
- ✅ Confirmation dialog trước khi xóa
- ✅ Safe navigation với null check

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
- Dữ liệu lưu trữ local, không đồng bộ giữa các thiết bị
- Hỗ trợ đa nền tảng: Windows, Web, Android, iOS
- Không cần Internet để sử dụng

## Tính năng mở rộng (Future)

- [ ] Export dữ liệu ra Excel/PDF
- [ ] Biểu đồ đường theo thời gian
- [ ] Budget planning (ngân sách tháng)
- [ ] Nhắc nhở chi tiêu
- [ ] Đồng bộ Cloud (Firebase)
- [ ] Thống kê nhiều tháng/năm
- [ ] Filter và search nâng cao
- [ ] Thu nhập và balance
