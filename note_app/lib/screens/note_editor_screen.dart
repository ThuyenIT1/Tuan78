import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/note.dart';
import '../providers/notes_provider.dart';
import '../theme/app_theme.dart';

class NoteEditorScreen extends StatefulWidget {
  final Note? note; // null = new note, not null = edit note

  const NoteEditorScreen({super.key, this.note});

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late int _selectedColor;
  bool _isModified = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _contentController = TextEditingController(text: widget.note?.content ?? '');
    _selectedColor = widget.note?.color ?? 0xFFFFEB3B;

    // Listen for changes
    _titleController.addListener(_onTextChanged);
    _contentController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    if (!_isModified) {
      setState(() {
        _isModified = true;
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    // Don't save empty notes
    if (title.isEmpty && content.isEmpty) {
      Navigator.pop(context);
      return;
    }

    final notesProvider = Provider.of<NotesProvider>(context, listen: false);
    final now = DateTime.now();

    if (widget.note == null) {
      // Create new note
      final newNote = Note(
        id: now.millisecondsSinceEpoch.toString(),
        title: title,
        content: content,
        createdAt: now,
        updatedAt: now,
        color: _selectedColor,
      );
      await notesProvider.addNote(newNote);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Đã tạo ghi chú mới'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } else {
      // Update existing note
      final updatedNote = widget.note!.copyWith(
        title: title,
        content: content,
        updatedAt: now,
        color: _selectedColor,
      );
      await notesProvider.updateNote(updatedNote);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Đã cập nhật ghi chú'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  Future<bool> _onWillPop() async {
    if (_isModified) {
      await _saveNote();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final noteColor = Color(_selectedColor);
    final textColor = AppTheme.getContrastingTextColor(noteColor);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        backgroundColor: noteColor,
        appBar: AppBar(
          backgroundColor: noteColor,
          foregroundColor: textColor,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () async {
              final shouldPop = await _onWillPop();
              if (shouldPop && mounted) {
                Navigator.pop(context);
              }
            },
          ),
          title: Text(
            widget.note == null ? 'Ghi chú mới' : 'Chỉnh sửa',
            style: TextStyle(color: textColor),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.check, color: textColor),
              onPressed: _saveNote,
              tooltip: 'Lưu',
            ),
          ],
        ),
        body: Column(
          children: [
            // Color picker
            Container(
              height: 60,
              color: noteColor,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                itemCount: AppTheme.noteColors.length,
                itemBuilder: (context, index) {
                  final color = AppTheme.noteColors[index];
                  final isSelected = color.value == _selectedColor;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedColor = color.value;
                        _isModified = true;
                      });
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? textColor : Colors.transparent,
                          width: 3,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 8,
                                  spreadRadius: 1,
                                ),
                              ]
                            : null,
                      ),
                      child: isSelected
                          ? Icon(
                              Icons.check,
                              color: AppTheme.getContrastingTextColor(color),
                            )
                          : null,
                    ),
                  );
                },
              ),
            ),

            // Editor
            Expanded(
              child: Container(
                color: noteColor,
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Title input
                    TextField(
                      controller: _titleController,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Tiêu đề',
                        hintStyle: TextStyle(
                          color: textColor.withOpacity(0.5),
                        ),
                        border: InputBorder.none,
                        filled: false,
                      ),
                      maxLines: null,
                    ),
                    const SizedBox(height: 16),

                    // Content input
                    Expanded(
                      child: TextField(
                        controller: _contentController,
                        style: TextStyle(
                          fontSize: 16,
                          color: textColor,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Bắt đầu viết...',
                          hintStyle: TextStyle(
                            color: textColor.withOpacity(0.5),
                          ),
                          border: InputBorder.none,
                          filled: false,
                        ),
                        maxLines: null,
                        expands: true,
                        textAlignVertical: TextAlignVertical.top,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
