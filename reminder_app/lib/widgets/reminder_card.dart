import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/reminder.dart';

class ReminderCard extends StatelessWidget {
  final Reminder reminder;
  final VoidCallback onTap;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const ReminderCard({
    super.key,
    required this.reminder,
    required this.onTap,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateFormat = DateFormat('dd/MM/yyyy', 'vi_VN');
    final timeFormat = DateFormat('HH:mm', 'vi_VN');

    // Determine card color based on status
    Color cardColor;
    Color textColor;
    IconData statusIcon;

    if (reminder.isCompleted) {
      cardColor = Colors.grey.shade100;
      textColor = Colors.grey.shade600;
      statusIcon = Icons.check_circle;
    } else if (reminder.isOverdue) {
      cardColor = Colors.red.shade50;
      textColor = Colors.red.shade900;
      statusIcon = Icons.error_outline;
    } else if (reminder.isToday) {
      cardColor = Colors.orange.shade50;
      textColor = Colors.orange.shade900;
      statusIcon = Icons.today;
    } else {
      cardColor = Colors.blue.shade50;
      textColor = Colors.blue.shade900;
      statusIcon = Icons.schedule;
    }

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: cardColor,
      elevation: reminder.isCompleted ? 1 : 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and checkbox
              Row(
                children: [
                  // Checkbox
                  Checkbox(
                    value: reminder.isCompleted,
                    onChanged: (_) => onToggle(),
                    shape: const CircleBorder(),
                  ),
                  const SizedBox(width: 8),

                  // Title
                  Expanded(
                    child: Text(
                      reminder.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                        decoration: reminder.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                  ),

                  // Delete button
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    color: Colors.red,
                    onPressed: onDelete,
                  ),
                ],
              ),

              // Description
              if (reminder.description != null &&
                  reminder.description!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 56, bottom: 8),
                  child: Text(
                    reminder.description!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: textColor.withOpacity(0.8),
                      decoration: reminder.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

              const SizedBox(height: 8),

              // Time and status
              Padding(
                padding: const EdgeInsets.only(left: 56),
                child: Row(
                  children: [
                    // Status icon
                    Icon(
                      statusIcon,
                      size: 16,
                      color: textColor,
                    ),
                    const SizedBox(width: 4),

                    // Date and time
                    Text(
                      '${dateFormat.format(reminder.scheduledTime)} • ${timeFormat.format(reminder.scheduledTime)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    // Repeat indicator
                    if (reminder.isRepeating)
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: textColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.repeat,
                                size: 12,
                                color: textColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                reminder.repeatInterval?.shortName ?? '',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: textColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
