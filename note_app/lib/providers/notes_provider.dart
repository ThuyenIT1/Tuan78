import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class NotesProvider extends ChangeNotifier {
  List<Note> _notes = [];
  String _searchQuery = '';

  // Getters
  List<Note> get notes {
    if (_searchQuery.isEmpty) {
      return [..._notes];
    }
    return _notes.where((note) {
      final titleLower = note.title.toLowerCase();
      final contentLower = note.content.toLowerCase();
      final queryLower = _searchQuery.toLowerCase();
      return titleLower.contains(queryLower) || contentLower.contains(queryLower);
    }).toList();
  }

  int get notesCount => _notes.length;

  String get searchQuery => _searchQuery;

  // Load notes from SharedPreferences
  Future<void> loadNotes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final notesJson = prefs.getString('notes');
      
      if (notesJson != null) {
        final List<dynamic> decoded = jsonDecode(notesJson);
        _notes = decoded.map((json) => Note.fromJson(json)).toList();
        
        // Sort by updatedAt descending (newest first)
        _notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
        
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading notes: $e');
    }
  }

  // Save notes to SharedPreferences
  Future<void> _saveNotes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final notesJson = jsonEncode(_notes.map((note) => note.toJson()).toList());
      await prefs.setString('notes', notesJson);
    } catch (e) {
      debugPrint('Error saving notes: $e');
    }
  }

  // Add new note
  Future<void> addNote(Note note) async {
    _notes.insert(0, note); // Add at the beginning
    notifyListeners();
    await _saveNotes();
  }

  // Update existing note
  Future<void> updateNote(Note updatedNote) async {
    final index = _notes.indexWhere((note) => note.id == updatedNote.id);
    if (index != -1) {
      _notes[index] = updatedNote;
      
      // Move updated note to top
      _notes.removeAt(index);
      _notes.insert(0, updatedNote);
      
      notifyListeners();
      await _saveNotes();
    }
  }

  // Delete note
  Future<void> deleteNote(String id) async {
    _notes.removeWhere((note) => note.id == id);
    notifyListeners();
    await _saveNotes();
  }

  // Get note by ID
  Note? getNoteById(String id) {
    try {
      return _notes.firstWhere((note) => note.id == id);
    } catch (e) {
      return null;
    }
  }

  // Set search query
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Clear search
  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }

  // Delete all notes
  Future<void> deleteAllNotes() async {
    _notes.clear();
    notifyListeners();
    await _saveNotes();
  }

  // Get notes by color
  List<Note> getNotesByColor(int color) {
    return _notes.where((note) => note.color == color).toList();
  }
}
