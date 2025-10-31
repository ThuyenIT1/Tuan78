import 'package:hive/hive.dart';
import '../models/expense.dart';
import '../utils/constants.dart';

class ExpenseService {
  late Box<Expense> _expenseBox;

  // Khởi tạo Hive box
  Future<void> init() async {
    _expenseBox = await Hive.openBox<Expense>(AppConstants.expenseBoxName);
  }

  // Thêm chi tiêu mới
  Future<void> addExpense(Expense expense) async {
    await _expenseBox.put(expense.id, expense);
  }

  // Cập nhật chi tiêu
  Future<void> updateExpense(Expense expense) async {
    await _expenseBox.put(expense.id, expense);
  }

  // Xóa chi tiêu
  Future<void> deleteExpense(String id) async {
    await _expenseBox.delete(id);
  }

  // Lấy tất cả chi tiêu
  List<Expense> getAllExpenses() {
    return _expenseBox.values.toList()
      ..sort((a, b) => b.date.compareTo(a.date)); // Sắp xếp theo ngày mới nhất
  }

  // Lấy chi tiêu theo tháng
  List<Expense> getExpensesByMonth(DateTime month) {
    return _expenseBox.values.where((expense) {
      return expense.date.year == month.year &&
          expense.date.month == month.month;
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  // Lấy chi tiêu theo danh mục
  List<Expense> getExpensesByCategory(String category) {
    return _expenseBox.values
        .where((expense) => expense.category == category)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  // Tính tổng chi tiêu
  double getTotalExpenses() {
    return _expenseBox.values.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  // Tính tổng chi tiêu theo tháng
  double getTotalExpensesByMonth(DateTime month) {
    return getExpensesByMonth(month)
        .fold(0.0, (sum, expense) => sum + expense.amount);
  }

  // Tính tổng chi tiêu theo danh mục
  double getTotalExpensesByCategory(String category) {
    return getExpensesByCategory(category)
        .fold(0.0, (sum, expense) => sum + expense.amount);
  }

  // Lấy thống kê theo danh mục trong tháng
  Map<String, double> getCategoryStatsByMonth(DateTime month) {
    final expenses = getExpensesByMonth(month);
    final Map<String, double> stats = {};

    for (var expense in expenses) {
      stats[expense.category] =
          (stats[expense.category] ?? 0) + expense.amount;
    }

    return stats;
  }

  // Lấy chi tiêu theo khoảng ngày
  List<Expense> getExpensesByDateRange(DateTime start, DateTime end) {
    return _expenseBox.values.where((expense) {
      return expense.date.isAfter(start.subtract(const Duration(days: 1))) &&
          expense.date.isBefore(end.add(const Duration(days: 1)));
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  // Đóng box
  Future<void> close() async {
    await _expenseBox.close();
  }
}
