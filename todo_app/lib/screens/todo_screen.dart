import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/storage_service.dart';
import '../widgets/todo_item.dart';
import '../widgets/add_todo_dialog.dart';

enum TodoFilter { all, active, completed }

class TodoScreen extends StatefulWidget {
  const TodoScreen({Key? key}) : super(key: key);

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final StorageService _storageService = StorageService();
  List<Todo> _todos = [];
  TodoFilter _filter = TodoFilter.all;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  // Load todos from storage
  Future<void> _loadTodos() async {
    setState(() => _isLoading = true);
    final todos = await _storageService.loadTodos();
    setState(() {
      _todos = todos;
      _isLoading = false;
    });
  }

  // Save todos to storage
  Future<void> _saveTodos() async {
    await _storageService.saveTodos(_todos);
  }

  // Add new todo
  void _addTodo(String title) {
    final newTodo = Todo(title: title);
    setState(() {
      _todos.insert(0, newTodo);
    });
    _saveTodos();
  }

  // Toggle todo completion
  void _toggleTodo(Todo todo) {
    setState(() {
      final index = _todos.indexWhere((t) => t.id == todo.id);
      if (index != -1) {
        _todos[index] = todo.copyWith(isCompleted: !todo.isCompleted);
      }
    });
    _saveTodos();
  }

  // Delete todo
  void _deleteTodo(String id) {
    setState(() {
      _todos.removeWhere((todo) => todo.id == id);
    });
    _saveTodos();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Task deleted'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // Clear completed todos
  void _clearCompleted() {
    setState(() {
      _todos.removeWhere((todo) => todo.isCompleted);
    });
    _saveTodos();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Completed tasks cleared'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // Show add todo dialog
  Future<void> _showAddTodoDialog() async {
    final title = await showDialog<String>(
      context: context,
      builder: (context) => const AddTodoDialog(),
    );

    if (title != null && title.isNotEmpty) {
      _addTodo(title);
    }
  }

  // Get filtered todos
  List<Todo> get _filteredTodos {
    switch (_filter) {
      case TodoFilter.active:
        return _todos.where((todo) => !todo.isCompleted).toList();
      case TodoFilter.completed:
        return _todos.where((todo) => todo.isCompleted).toList();
      case TodoFilter.all:
      default:
        return _todos;
    }
  }

  // Get stats
  int get _totalTodos => _todos.length;
  int get _completedTodos => _todos.where((t) => t.isCompleted).length;
  int get _activeTodos => _todos.where((t) => !t.isCompleted).length;

  @override
  Widget build(BuildContext context) {
    final filteredTodos = _filteredTodos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        elevation: 0,
        actions: [
          if (_completedTodos > 0)
            PopupMenuButton(
              icon: const Icon(Icons.more_vert),
              itemBuilder: (context) => [
                PopupMenuItem(
                  onTap: _clearCompleted,
                  child: const Row(
                    children: [
                      Icon(Icons.clear_all),
                      SizedBox(width: 8),
                      Text('Clear Completed'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildFilterChip(
                  label: 'All ($_totalTodos)',
                  filter: TodoFilter.all,
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  label: 'Active ($_activeTodos)',
                  filter: TodoFilter.active,
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  label: 'Done ($_completedTodos)',
                  filter: TodoFilter.completed,
                ),
              ],
            ),
          ),

          // Todo list
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : filteredTodos.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        itemCount: filteredTodos.length,
                        itemBuilder: (context, index) {
                          final todo = filteredTodos[index];
                          return TodoItem(
                            todo: todo,
                            onChanged: (_) => _toggleTodo(todo),
                            onDelete: () => _deleteTodo(todo.id),
                          );
                        },
                      ),
          ),

          // Footer stats
          if (_totalTodos > 0)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                border: Border(
                  top: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$_totalTodos ${_totalTodos == 1 ? 'task' : 'tasks'}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  if (_completedTodos > 0) ...[
                    const Text(' • '),
                    Text(
                      '$_completedTodos completed',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.green,
                          ),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTodoDialog,
        tooltip: 'Add Task',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildFilterChip({required String label, required TodoFilter filter}) {
    final isSelected = _filter == filter;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) {
        setState(() => _filter = filter);
      },
      selectedColor: Theme.of(context).colorScheme.primaryContainer,
      checkmarkColor: Theme.of(context).colorScheme.primary,
    );
  }

  Widget _buildEmptyState() {
    String message;
    IconData icon;

    switch (_filter) {
      case TodoFilter.active:
        message = 'No active tasks!\nTake a break 🎉';
        icon = Icons.check_circle_outline;
        break;
      case TodoFilter.completed:
        message = 'No completed tasks yet.\nGet started!';
        icon = Icons.assignment_turned_in_outlined;
        break;
      case TodoFilter.all:
      default:
        message = 'No tasks yet.\nTap + to add your first task!';
        icon = Icons.add_task;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80,
            color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
          ),
        ],
      ),
    );
  }
}
