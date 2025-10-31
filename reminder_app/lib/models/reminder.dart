class Reminder {
  final String id;
  final String title;
  final String? description;
  final DateTime scheduledTime;
  final bool isCompleted;
  final bool isRepeating;
  final ReminderRepeatInterval? repeatInterval;
  final DateTime createdAt;

  Reminder({
    required this.id,
    required this.title,
    this.description,
    required this.scheduledTime,
    this.isCompleted = false,
    this.isRepeating = false,
    this.repeatInterval,
    required this.createdAt,
  });

  // Factory constructor để tạo reminder mới
  factory Reminder.create({
    required String title,
    String? description,
    required DateTime scheduledTime,
    bool isRepeating = false,
    ReminderRepeatInterval? repeatInterval,
  }) {
    return Reminder(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      scheduledTime: scheduledTime,
      isCompleted: false,
      isRepeating: isRepeating,
      repeatInterval: repeatInterval,
      createdAt: DateTime.now(),
    );
  }

  // Copy with
  Reminder copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? scheduledTime,
    bool? isCompleted,
    bool? isRepeating,
    ReminderRepeatInterval? repeatInterval,
    DateTime? createdAt,
  }) {
    return Reminder(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      isCompleted: isCompleted ?? this.isCompleted,
      isRepeating: isRepeating ?? this.isRepeating,
      repeatInterval: repeatInterval ?? this.repeatInterval,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // JSON serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'scheduledTime': scheduledTime.toIso8601String(),
      'isCompleted': isCompleted,
      'isRepeating': isRepeating,
      'repeatInterval': repeatInterval?.toString(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Reminder.fromJson(Map<String, dynamic> json) {
    return Reminder(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      scheduledTime: DateTime.parse(json['scheduledTime'] as String),
      isCompleted: json['isCompleted'] as bool? ?? false,
      isRepeating: json['isRepeating'] as bool? ?? false,
      repeatInterval: json['repeatInterval'] != null
          ? ReminderRepeatInterval.values.firstWhere(
              (e) => e.toString() == json['repeatInterval'],
              orElse: () => ReminderRepeatInterval.none,
            )
          : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  // Check if reminder is overdue
  bool get isOverdue {
    return !isCompleted && scheduledTime.isBefore(DateTime.now());
  }

  // Check if reminder is today
  bool get isToday {
    final now = DateTime.now();
    return scheduledTime.year == now.year &&
        scheduledTime.month == now.month &&
        scheduledTime.day == now.day;
  }

  // Check if reminder is upcoming
  bool get isUpcoming {
    return !isCompleted && scheduledTime.isAfter(DateTime.now());
  }
}

// Repeat interval enum
enum ReminderRepeatInterval {
  none,
  daily,
  weekly,
  monthly,
  yearly,
}

// Extension for ReminderRepeatInterval
extension RepeatIntervalExtension on ReminderRepeatInterval {
  String get displayName {
    switch (this) {
      case ReminderRepeatInterval.none:
        return 'Không lặp lại';
      case ReminderRepeatInterval.daily:
        return 'Hàng ngày';
      case ReminderRepeatInterval.weekly:
        return 'Hàng tuần';
      case ReminderRepeatInterval.monthly:
        return 'Hàng tháng';
      case ReminderRepeatInterval.yearly:
        return 'Hàng năm';
    }
  }

  String get shortName {
    switch (this) {
      case ReminderRepeatInterval.none:
        return 'Không';
      case ReminderRepeatInterval.daily:
        return 'Ngày';
      case ReminderRepeatInterval.weekly:
        return 'Tuần';
      case ReminderRepeatInterval.monthly:
        return 'Tháng';
      case ReminderRepeatInterval.yearly:
        return 'Năm';
    }
  }
}
