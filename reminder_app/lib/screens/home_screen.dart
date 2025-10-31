import 'package:flutter/material.dart';
import '../models/reminder.dart';
import '../services/reminder_service.dart';
import '../services/notification_service.dart';
import '../widgets/reminder_card.dart';
import 'add_edit_reminder_screen.dart';

class HomeScreen extends StatefulWidget {
  final ReminderService reminderService;
  final NotificationService notificationService;

  const HomeScreen({
    super.key,
    required this.reminderService,
    required this.notificationService,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Reminder> _reminders = [];
  bool _isLoading = true;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _selectedTabIndex = _tabController.index;
        });
      }
    });
    _loadReminders();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadReminders() async {
    setState(() => _isLoading = true);
    await widget.reminderService.loadReminders();
    setState(() {
      _reminders = widget.reminderService.getAllReminders();
      _isLoading = false;
    });
  }

  List<Reminder> _getFilteredReminders() {
    switch (_selectedTabIndex) {
      case 0: // All
        return _reminders;
      case 1: // Active
        return widget.reminderService.getActiveReminders();
      case 2: // Completed
        return widget.reminderService.getCompletedReminders();
      case 3: // Today
        return widget.reminderService.getTodayReminders();
      default:
        return _reminders;
    }
  }

  Future<void> _addReminder() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditReminderScreen(
          reminderService: widget.reminderService,
        ),
      ),
    );

    if (result == true) {
      await _loadReminders();
    }
  }

  Future<void> _editReminder(Reminder reminder) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditReminderScreen(
          reminder: reminder,
          reminderService: widget.reminderService,
        ),
      ),
    );

    if (result == true) {
      await _loadReminders();
    }
  }

  Future<void> _toggleCompletion(String id) async {
    await widget.reminderService.toggleCompletion(id);
    await _loadReminders();
  }

  Future<void> _deleteReminder(String id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: const Text('Bạn có chắc muốn xóa nhắc nhở này?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await widget.reminderService.deleteReminder(id);
      await _loadReminders();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đã xóa nhắc nhở')),
        );
      }
    }
  }

  Future<void> _deleteCompletedReminders() async {
    final completedCount = widget.reminderService.getCompletedRemindersCount();
    if (completedCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không có nhắc nhở đã hoàn thành')),
      );
      return;
    }

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xóa tất cả đã hoàn thành'),
        content: Text('Bạn có chắc muốn xóa $completedCount nhắc nhở đã hoàn thành?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Xóa tất cả'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await widget.reminderService.deleteCompletedReminders();
      await _loadReminders();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Đã xóa $completedCount nhắc nhở')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filteredReminders = _getFilteredReminders();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminder App'),
        actions: [
          // Delete completed button
          if (_selectedTabIndex == 2 &&
              widget.reminderService.getCompletedRemindersCount() > 0)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'Xóa tất cả đã hoàn thành',
              onPressed: _deleteCompletedReminders,
            ),
          
          // More options
          PopupMenuButton<String>(
            onSelected: (value) async {
              if (value == 'test') {
                await widget.notificationService.showImmediateNotification(
                  id: 0,
                  title: 'Test Notification',
                  body: 'This is a test notification!',
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'test',
                child: Row(
                  children: [
                    Icon(Icons.notifications_active),
                    SizedBox(width: 8),
                    Text('Test Notification'),
                  ],
                ),
              ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              text: 'Tất cả',
              icon: Badge(
                label: Text('${widget.reminderService.getRemindersCount()}'),
                child: const Icon(Icons.list),
              ),
            ),
            Tab(
              text: 'Đang chờ',
              icon: Badge(
                label: Text('${widget.reminderService.getActiveRemindersCount()}'),
                child: const Icon(Icons.pending_actions),
              ),
            ),
            Tab(
              text: 'Hoàn thành',
              icon: Badge(
                label: Text('${widget.reminderService.getCompletedRemindersCount()}'),
                child: const Icon(Icons.check_circle),
              ),
            ),
            Tab(
              text: 'Hôm nay',
              icon: Badge(
                label: Text('${widget.reminderService.getTodayReminders().length}'),
                child: const Icon(Icons.today),
              ),
            ),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : filteredReminders.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _getEmptyIcon(),
                        size: 100,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _getEmptyMessage(),
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      if (_selectedTabIndex == 0)
                        Text(
                          'Nhấn nút + để thêm nhắc nhở',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadReminders,
                  child: ListView.builder(
                    itemCount: filteredReminders.length,
                    itemBuilder: (context, index) {
                      final reminder = filteredReminders[index];
                      return ReminderCard(
                        reminder: reminder,
                        onTap: () => _editReminder(reminder),
                        onToggle: () => _toggleCompletion(reminder.id),
                        onDelete: () => _deleteReminder(reminder.id),
                      );
                    },
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addReminder,
        tooltip: 'Thêm nhắc nhở',
        child: const Icon(Icons.add),
      ),
    );
  }

  IconData _getEmptyIcon() {
    switch (_selectedTabIndex) {
      case 0:
        return Icons.notifications_off_outlined;
      case 1:
        return Icons.pending_actions_outlined;
      case 2:
        return Icons.check_circle_outline;
      case 3:
        return Icons.today_outlined;
      default:
        return Icons.notifications_off_outlined;
    }
  }

  String _getEmptyMessage() {
    switch (_selectedTabIndex) {
      case 0:
        return 'Chưa có nhắc nhở nào';
      case 1:
        return 'Không có nhắc nhở đang chờ';
      case 2:
        return 'Chưa hoàn thành nhắc nhở nào';
      case 3:
        return 'Không có nhắc nhở hôm nay';
      default:
        return 'Chưa có nhắc nhở nào';
    }
  }
}
