import 'package:flutter/material.dart';

class AppConstants {
  // Danh mục chi tiêu
  static const List<String> categories = [
    'Ăn uống',
    'Đi lại',
    'Mua sắm',
    'Giải trí',
    'Học tập',
    'Y tế',
    'Hóa đơn',
    'Khác',
  ];

  // Màu sắc cho từng danh mục
  static const Map<String, Color> categoryColors = {
    'Ăn uống': Colors.orange,
    'Đi lại': Colors.blue,
    'Mua sắm': Colors.pink,
    'Giải trí': Colors.purple,
    'Học tập': Colors.green,
    'Y tế': Colors.red,
    'Hóa đơn': Colors.brown,
    'Khác': Colors.grey,
  };

  // Icon cho từng danh mục
  static const Map<String, IconData> categoryIcons = {
    'Ăn uống': Icons.restaurant,
    'Đi lại': Icons.directions_car,
    'Mua sắm': Icons.shopping_bag,
    'Giải trí': Icons.movie,
    'Học tập': Icons.school,
    'Y tế': Icons.local_hospital,
    'Hóa đơn': Icons.receipt,
    'Khác': Icons.more_horiz,
  };

  // Tên box Hive
  static const String expenseBoxName = 'expenses';
}
