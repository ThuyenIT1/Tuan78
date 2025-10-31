import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import '../models/reminder.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  /// Initialize notification service
  Future<void> initialize() async {
    if (_initialized) return;

    // Initialize timezone
    tz.initializeTimeZones();
    // Set local timezone (Asia/Ho_Chi_Minh for Vietnam)
    tz.setLocalLocation(tz.getLocation('Asia/Ho_Chi_Minh'));

    // Android initialization settings
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS initialization settings
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    // Initialization settings
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    // Initialize
    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    _initialized = true;
  }

  /// Handle notification tap
  void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap
    // You can navigate to specific screen or perform action
    print('Notification tapped: ${response.payload}');
  }

  /// Request permissions (iOS)
  Future<bool> requestPermissions() async {
    final result = await _notifications
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
    return result ?? true;
  }

  /// Schedule a notification for a reminder
  Future<void> scheduleNotification(Reminder reminder) async {
    if (!_initialized) await initialize();

    final id = int.parse(reminder.id);
    final scheduledDate = tz.TZDateTime.from(reminder.scheduledTime, tz.local);

    // Android notification details
    const androidDetails = AndroidNotificationDetails(
      'reminder_channel',
      'Reminders',
      channelDescription: 'Notifications for scheduled reminders',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      enableVibration: true,
      playSound: true,
    );

    // iOS notification details
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    if (reminder.isRepeating && reminder.repeatInterval != null) {
      // Schedule repeating notification
      await _scheduleRepeatingNotification(
        id,
        reminder.title,
        reminder.description ?? 'Nhắc nhở đã đến hạn',
        scheduledDate,
        reminder.repeatInterval!,
        details,
      );
    } else {
      // Schedule one-time notification
      await _notifications.zonedSchedule(
        id,
        reminder.title,
        reminder.description ?? 'Nhắc nhở đã đến hạn',
        scheduledDate,
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: reminder.id,
      );
    }
  }

  /// Schedule repeating notification
  Future<void> _scheduleRepeatingNotification(
    int id,
    String title,
    String body,
    tz.TZDateTime scheduledDate,
    ReminderRepeatInterval interval,
    NotificationDetails details,
  ) async {
    switch (interval) {
      case ReminderRepeatInterval.daily:
        await _notifications.zonedSchedule(
          id,
          title,
          body,
          _nextInstanceOfTime(scheduledDate),
          details,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.time,
        );
        break;
      case ReminderRepeatInterval.weekly:
        await _notifications.zonedSchedule(
          id,
          title,
          body,
          _nextInstanceOfWeekday(scheduledDate),
          details,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        );
        break;
      case ReminderRepeatInterval.monthly:
        await _notifications.zonedSchedule(
          id,
          title,
          body,
          _nextInstanceOfMonthDay(scheduledDate),
          details,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.dayOfMonthAndTime,
        );
        break;
      case ReminderRepeatInterval.yearly:
        await _notifications.zonedSchedule(
          id,
          title,
          body,
          scheduledDate,
          details,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        );
        break;
      case ReminderRepeatInterval.none:
        break;
    }
  }

  /// Get next instance of time (for daily repeat)
  tz.TZDateTime _nextInstanceOfTime(tz.TZDateTime scheduledDate) {
    final now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledTime = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      scheduledDate.hour,
      scheduledDate.minute,
      scheduledDate.second,
    );
    if (scheduledTime.isBefore(now)) {
      scheduledTime = scheduledTime.add(const Duration(days: 1));
    }
    return scheduledTime;
  }

  /// Get next instance of weekday (for weekly repeat)
  tz.TZDateTime _nextInstanceOfWeekday(tz.TZDateTime scheduledDate) {
    tz.TZDateTime scheduledTime = _nextInstanceOfTime(scheduledDate);
    while (scheduledTime.weekday != scheduledDate.weekday) {
      scheduledTime = scheduledTime.add(const Duration(days: 1));
    }
    return scheduledTime;
  }

  /// Get next instance of month day (for monthly repeat)
  tz.TZDateTime _nextInstanceOfMonthDay(tz.TZDateTime scheduledDate) {
    final now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledTime = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      scheduledDate.day,
      scheduledDate.hour,
      scheduledDate.minute,
      scheduledDate.second,
    );
    if (scheduledTime.isBefore(now)) {
      scheduledTime = tz.TZDateTime(
        tz.local,
        now.year,
        now.month + 1,
        scheduledDate.day,
        scheduledDate.hour,
        scheduledDate.minute,
        scheduledDate.second,
      );
    }
    return scheduledTime;
  }

  /// Cancel a notification
  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  /// Cancel all notifications
  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  /// Get pending notifications
  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _notifications.pendingNotificationRequests();
  }

  /// Show immediate notification (for testing)
  Future<void> showImmediateNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'reminder_channel',
      'Reminders',
      channelDescription: 'Notifications for scheduled reminders',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails();

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(id, title, body, details);
  }
}
