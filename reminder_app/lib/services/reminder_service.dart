import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/reminder.dart';
import 'notification_service.dart';

class ReminderService {
  static const String _remindersKey = 'reminders_list';
  final NotificationService _notificationService = NotificationService();

  List<Reminder> _reminders = [];

  /// Load reminders from SharedPreferences
  Future<void> loadReminders() async {
    final prefs = await SharedPreferences.getInstance();
    final remindersJson = prefs.getString(_remindersKey);

    if (remindersJson != null) {
      final List<dynamic> remindersList = json.decode(remindersJson);
      _reminders = remindersList.map((json) => Reminder.fromJson(json)).toList();
      
      // Sort by scheduled time
      _reminders.sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));
    }
  }

  /// Save reminders to SharedPreferences
  Future<void> _saveReminders() async {
    final prefs = await SharedPreferences.getInstance();
    final remindersJson =
        json.encode(_reminders.map((r) => r.toJson()).toList());
    await prefs.setString(_remindersKey, remindersJson);
  }

  /// Get all reminders
  List<Reminder> getAllReminders() {
    return List.from(_reminders);
  }

  /// Get active (not completed) reminders
  List<Reminder> getActiveReminders() {
    return _reminders.where((r) => !r.isCompleted).toList();
  }

  /// Get completed reminders
  List<Reminder> getCompletedReminders() {
    return _reminders.where((r) => r.isCompleted).toList();
  }

  /// Get upcoming reminders (not completed and in the future)
  List<Reminder> getUpcomingReminders() {
    return _reminders
        .where((r) => !r.isCompleted && r.scheduledTime.isAfter(DateTime.now()))
        .toList();
  }

  /// Get overdue reminders (not completed and in the past)
  List<Reminder> getOverdueReminders() {
    return _reminders
        .where((r) => !r.isCompleted && r.scheduledTime.isBefore(DateTime.now()))
        .toList();
  }

  /// Get today's reminders
  List<Reminder> getTodayReminders() {
    final now = DateTime.now();
    return _reminders.where((r) {
      final scheduledDate = r.scheduledTime;
      return scheduledDate.year == now.year &&
          scheduledDate.month == now.month &&
          scheduledDate.day == now.day;
    }).toList();
  }

  /// Add a new reminder
  Future<Reminder> addReminder(Reminder reminder) async {
    _reminders.add(reminder);
    _reminders.sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));
    await _saveReminders();

    // Schedule notification
    if (!reminder.isCompleted && reminder.scheduledTime.isAfter(DateTime.now())) {
      await _notificationService.scheduleNotification(reminder);
    }

    return reminder;
  }

  /// Update a reminder
  Future<void> updateReminder(Reminder updatedReminder) async {
    final index = _reminders.indexWhere((r) => r.id == updatedReminder.id);
    if (index != -1) {
      _reminders[index] = updatedReminder;
      _reminders.sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));
      await _saveReminders();

      // Cancel old notification
      await _notificationService.cancelNotification(int.parse(updatedReminder.id));

      // Schedule new notification if not completed
      if (!updatedReminder.isCompleted &&
          updatedReminder.scheduledTime.isAfter(DateTime.now())) {
        await _notificationService.scheduleNotification(updatedReminder);
      }
    }
  }

  /// Delete a reminder
  Future<void> deleteReminder(String id) async {
    _reminders.removeWhere((r) => r.id == id);
    await _saveReminders();

    // Cancel notification
    await _notificationService.cancelNotification(int.parse(id));
  }

  /// Toggle reminder completion
  Future<void> toggleCompletion(String id) async {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index != -1) {
      final reminder = _reminders[index];
      _reminders[index] = reminder.copyWith(isCompleted: !reminder.isCompleted);
      await _saveReminders();

      // Cancel notification if completed
      if (_reminders[index].isCompleted) {
        await _notificationService.cancelNotification(int.parse(id));
      } else if (_reminders[index].scheduledTime.isAfter(DateTime.now())) {
        // Reschedule if uncompleted and in future
        await _notificationService.scheduleNotification(_reminders[index]);
      }
    }
  }

  /// Delete all completed reminders
  Future<void> deleteCompletedReminders() async {
    final completedIds = _reminders
        .where((r) => r.isCompleted)
        .map((r) => r.id)
        .toList();

    _reminders.removeWhere((r) => r.isCompleted);
    await _saveReminders();

    // Cancel notifications
    for (final id in completedIds) {
      await _notificationService.cancelNotification(int.parse(id));
    }
  }

  /// Get reminder by id
  Reminder? getReminderById(String id) {
    try {
      return _reminders.firstWhere((r) => r.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get reminders count
  int getRemindersCount() {
    return _reminders.length;
  }

  /// Get active reminders count
  int getActiveRemindersCount() {
    return _reminders.where((r) => !r.isCompleted).length;
  }

  /// Get completed reminders count
  int getCompletedRemindersCount() {
    return _reminders.where((r) => r.isCompleted).length;
  }
}
