import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/reminder.dart';
import '../services/reminder_service.dart';

class AddEditReminderScreen extends StatefulWidget {
  final Reminder? reminder; // null = add, not null = edit
  final ReminderService reminderService;

  const AddEditReminderScreen({
    super.key,
    this.reminder,
    required this.reminderService,
  });

  @override
  State<AddEditReminderScreen> createState() => _AddEditReminderScreenState();
}

class _AddEditReminderScreenState extends State<AddEditReminderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  bool _isRepeating = false;
  ReminderRepeatInterval _repeatInterval = ReminderRepeatInterval.none;

  @override
  void initState() {
    super.initState();

    if (widget.reminder != null) {
      // Edit mode
      _titleController.text = widget.reminder!.title;
      _descriptionController.text = widget.reminder!.description ?? '';
      _selectedDate = widget.reminder!.scheduledTime;
      _selectedTime = TimeOfDay.fromDateTime(widget.reminder!.scheduledTime);
      _isRepeating = widget.reminder!.isRepeating;
      _repeatInterval = widget.reminder!.repeatInterval ?? ReminderRepeatInterval.none;
    } else {
      // Add mode - default to 1 hour from now
      final now = DateTime.now();
      _selectedDate = now.add(const Duration(hours: 1));
      _selectedTime = TimeOfDay.fromDateTime(_selectedDate);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
      locale: const Locale('vi', 'VN'),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = DateTime(
          picked.year,
          picked.month,
          picked.day,
          _selectedTime.hour,
          _selectedTime.minute,
        );
      });
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );

    if (picked != null) {
      setState(() {
        _selectedTime = picked;
        _selectedDate = DateTime(
          _selectedDate.year,
          _selectedDate.month,
          _selectedDate.day,
          picked.hour,
          picked.minute,
        );
      });
    }
  }

  Future<void> _saveReminder() async {
    if (!_formKey.currentState!.validate()) return;

    // Check if scheduled time is in the past
    if (_selectedDate.isBefore(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Thời gian nhắc nhở phải là trong tương lai'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final reminder = widget.reminder != null
        ? widget.reminder!.copyWith(
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim().isEmpty
                ? null
                : _descriptionController.text.trim(),
            scheduledTime: _selectedDate,
            isRepeating: _isRepeating,
            repeatInterval: _isRepeating ? _repeatInterval : null,
          )
        : Reminder.create(
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim().isEmpty
                ? null
                : _descriptionController.text.trim(),
            scheduledTime: _selectedDate,
            isRepeating: _isRepeating,
            repeatInterval: _isRepeating ? _repeatInterval : null,
          );

    if (widget.reminder != null) {
      await widget.reminderService.updateReminder(reminder);
    } else {
      await widget.reminderService.addReminder(reminder);
    }

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateFormat = DateFormat('EEEE, dd MMMM yyyy', 'vi_VN');
    final timeFormat = DateFormat('HH:mm', 'vi_VN');

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.reminder != null ? 'Sửa nhắc nhở' : 'Thêm nhắc nhở'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _saveReminder,
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Title input
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Tiêu đề *',
                hintText: 'Nhập tiêu đề nhắc nhở',
                prefixIcon: Icon(Icons.title),
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng nhập tiêu đề';
                }
                return null;
              },
              maxLength: 100,
            ),

            const SizedBox(height: 16),

            // Description input
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Mô tả',
                hintText: 'Nhập mô tả (tùy chọn)',
                prefixIcon: Icon(Icons.notes),
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
              maxLines: 3,
              maxLength: 300,
            ),

            const SizedBox(height: 24),

            // Date picker
            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_today),
                title: const Text('Ngày'),
                subtitle: Text(dateFormat.format(_selectedDate)),
                trailing: const Icon(Icons.chevron_right),
                onTap: _selectDate,
              ),
            ),

            const SizedBox(height: 8),

            // Time picker
            Card(
              child: ListTile(
                leading: const Icon(Icons.access_time),
                title: const Text('Giờ'),
                subtitle: Text(timeFormat.format(_selectedDate)),
                trailing: const Icon(Icons.chevron_right),
                onTap: _selectTime,
              ),
            ),

            const SizedBox(height: 24),

            // Repeating toggle
            Card(
              child: SwitchListTile(
                secondary: const Icon(Icons.repeat),
                title: const Text('Lặp lại'),
                subtitle: Text(
                  _isRepeating
                      ? _repeatInterval.displayName
                      : 'Không lặp lại',
                ),
                value: _isRepeating,
                onChanged: (value) {
                  setState(() {
                    _isRepeating = value;
                    if (value && _repeatInterval == ReminderRepeatInterval.none) {
                      _repeatInterval = ReminderRepeatInterval.daily;
                    }
                  });
                },
              ),
            ),

            // Repeat interval selector
            if (_isRepeating) ...[
              const SizedBox(height: 16),
              const Text(
                'Tần suất lặp lại:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              ...ReminderRepeatInterval.values
                  .where((interval) => interval != ReminderRepeatInterval.none)
                  .map(
                    (interval) => RadioListTile<ReminderRepeatInterval>(
                      title: Text(interval.displayName),
                      value: interval,
                      groupValue: _repeatInterval,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _repeatInterval = value;
                          });
                        }
                      },
                    ),
                  ),
            ],

            const SizedBox(height: 32),

            // Save button
            FilledButton.icon(
              onPressed: _saveReminder,
              icon: const Icon(Icons.save),
              label: Text(widget.reminder != null ? 'Cập nhật' : 'Tạo nhắc nhở'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
