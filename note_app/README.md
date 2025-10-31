# 📝 Note App - Project 5# note_app



A feature-rich note-taking application built with Flutter and Provider state management. Create, edit, and organize colorful notes with real-time updates and persistent storage.A new Flutter project.



## 🎯 Project Overview## Getting Started



**Course:** PTUDDNT - Mobile Application Development  This project is a starting point for a Flutter application.

**Institution:** VKU (Đại học Công nghệ Thông tin và Truyền thông Việt - Hàn)  

**Student:** Huỳnh Ngọc An Thuyên  A few resources to get you started if this is your first Flutter project:

**Email:** thuyenhna.22it@vku.udn.vn  

**Project:** Week 9-10 Assignment- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)

- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

## ✨ Features

For help getting started with Flutter development, view the

### Core Features[online documentation](https://docs.flutter.dev/), which offers tutorials,

- ✅ **Provider State Management**: App-wide state with `ChangeNotifier`samples, guidance on mobile development, and a full API reference.

- ✅ **CRUD Operations**: Create, Read, Update, Delete notes
- ✅ **Real-time Updates**: Live UI updates using Provider
- ✅ **Persistent Storage**: Save notes with SharedPreferences
- ✅ **Color Coding**: 12 vibrant colors for note organization
- ✅ **Search Functionality**: Real-time search through notes
- ✅ **Grid Layout**: Beautiful 2-column grid display

### UI/UX Features
- 🎨 **Material Design 3**: Modern, clean interface
- 🌓 **Dark/Light Theme**: Eye-friendly themes with toggle
- 📱 **Responsive Design**: Adapts to different screen sizes
- 🎯 **Empty States**: Helpful messages when no notes exist
- ⚡ **Fast Navigation**: Quick access to editor and list
- 💾 **Auto-save**: Notes save automatically on back navigation

### Advanced Features
- 🔍 **Smart Search**: Search by title or content
- 🎨 **Color Picker**: Choose from 12 beautiful colors
- 📅 **Timestamps**: Relative time display (just now, yesterday, etc.)
- 🗑️ **Bulk Delete**: Delete all notes with confirmation
- ✏️ **Rich Editor**: Multi-line title and content support
- 🔄 **Sorting**: Auto-sort by last updated (newest first)

## 🏗️ Project Structure

```
lib/
├── main.dart                      # App entry point with Provider setup
├── models/
│   └── note.dart                 # Note data model with JSON serialization
├── providers/
│   └── notes_provider.dart       # ChangeNotifier for state management
├── screens/
│   ├── notes_list_screen.dart    # Main screen with grid and search
│   └── note_editor_screen.dart   # Note creation/editing screen
├── widgets/
│   └── note_card.dart            # Individual note card widget
└── theme/
    └── app_theme.dart            # Light/Dark theme configuration
```

## 📋 Technical Requirements Fulfilled

### Required Components
- ✅ **Provider**: `ChangeNotifierProvider` for app-wide state
- ✅ **ChangeNotifier**: `NotesProvider` extends ChangeNotifier
- ✅ **TextField**: Title and content input fields
- ✅ **FloatingActionButton**: Add new note button

### Advanced Flutter Features
- **Consumer**: Listening to provider changes
- **SharedPreferences**: Persistent local storage
- **JSON Serialization**: Save/load note data
- **GridView**: 2-column responsive grid
- **PopScope**: Handle back navigation with save
- **Search**: Real-time filtering

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.35.7 or higher
- Dart 3.9.2 or higher
- Visual Studio Code or Android Studio
- Windows 10/11, macOS, or Linux

### Installation

1. **Navigate to project:**
```bash
cd note_app
```

2. **Install dependencies:**
```bash
flutter pub get
```

3. **Run the app:**
```bash
# For Web (recommended)
flutter run -d chrome
# or
flutter run -d edge

# For Windows Desktop
flutter run -d windows

# For Android
flutter run
```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.5+1       # State management
  intl: ^0.20.2           # Date/time formatting
  shared_preferences: ^2.5.3  # Local storage
```

### Why These Packages?

**Provider**:
- Official Flutter state management solution
- Easy to use and understand
- Excellent performance
- Best practices for Flutter apps

**intl**:
- Professional date/time formatting
- Localization support
- Industry-standard package

**shared_preferences**:
- Simple key-value storage
- Cross-platform compatibility
- Perfect for user preferences and small data

## 🎨 Design Specifications

### Color Palette
- **12 Note Colors**: Yellow, Orange, Pink, Purple, Indigo, Blue, Cyan, Teal, Green, Light Green, Lime
- **Primary**: Purple (#6200EE)
- **Secondary**: Cyan (#03DAC6)
- **Light Background**: #F5F5F5
- **Dark Background**: #121212

### Typography
- **Title**: 24px, Bold
- **Note Title**: 18px, Bold
- **Note Content**: 14px, Regular
- **Timestamp**: 12px, Regular
- **Counter**: 14px, Regular

### Layout
- **Grid**: 2 columns with 12px spacing
- **Card Elevation**: 2dp
- **Border Radius**: 12px
- **Padding**: 16px standard

## 💡 Key Learning Points

### 1. Provider Pattern
Learn how to use Provider for state management:
- ChangeNotifier implementation
- Consumer widget usage
- Context.watch() vs Context.read()
- Notifying listeners

### 2. State Management
Master app-wide state:
- Centralized data management
- Reactive UI updates
- Separation of concerns
- Testable architecture

### 3. Data Persistence
Implement local storage:
- SharedPreferences API
- JSON encoding/decoding
- Async operations
- Data migration

### 4. Real-time Updates
Build responsive UI:
- Provider consumers
- Automatic rebuilds
- Efficient rendering
- State synchronization

## 📸 Screenshots

### Light Theme
- Clean, bright interface
- Colorful note cards
- Clear typography

### Dark Theme
- Eye-friendly colors
- High contrast
- Consistent design

### Features
- Grid layout with search
- Color picker in editor
- Empty states
- Confirmation dialogs

## 🔧 Usage Guide

### Creating a Note
1. Tap the **+** button (FAB)
2. Enter title (optional)
3. Write content
4. Choose a color from the palette
5. Tap back or ✓ to save

### Editing a Note
1. Tap on any note card
2. Modify title or content
3. Change color if desired
4. Tap back or ✓ to save changes

### Searching Notes
1. Use search bar at top
2. Type keywords
3. Results filter in real-time
4. Clear search with X button

### Deleting Notes
**Single Note:**
- Tap ⋮ on note card
- Select "Xóa"
- Confirm deletion

**All Notes:**
- Tap trash icon in app bar
- Confirm bulk deletion

## 🎯 Provider State Flow

```
┌─────────────────────┐
│  NotesProvider      │
│  (ChangeNotifier)   │
└──────────┬──────────┘
           │
           │ notifyListeners()
           │
           ▼
┌─────────────────────┐
│     Consumer        │
│  (Listening Widget) │
└──────────┬──────────┘
           │
           │ rebuild
           │
           ▼
┌─────────────────────┐
│    UI Updates       │
│  (Note Cards, etc.) │
└─────────────────────┘
```

### How It Works
1. User action (add, edit, delete)
2. Provider method called
3. State updated internally
4. `notifyListeners()` triggered
5. All Consumer widgets rebuild
6. UI reflects new state

## 🔄 Data Flow

```
User Action → Provider Method → Update State → Save to Storage → Notify Listeners → UI Update
```

## 📚 Code Examples

### Using Provider in Widgets

**Reading State (No Rebuild):**
```dart
final notesProvider = Provider.of<NotesProvider>(context, listen: false);
notesProvider.addNote(newNote);
```

**Listening to Changes (Auto Rebuild):**
```dart
Consumer<NotesProvider>(
  builder: (context, notesProvider, child) {
    return Text('${notesProvider.notesCount} notes');
  },
)
```

### Adding a Note
```dart
final note = Note(
  id: DateTime.now().millisecondsSinceEpoch.toString(),
  title: 'My Note',
  content: 'Note content here',
  createdAt: DateTime.now(),
  updatedAt: DateTime.now(),
  color: 0xFFFFEB3B,
);

await Provider.of<NotesProvider>(context, listen: false).addNote(note);
```

### Searching Notes
```dart
Provider.of<NotesProvider>(context, listen: false)
    .setSearchQuery('keyword');
```

## 🐛 Known Issues & Limitations

### Current Limitations
- No cloud sync (local storage only)
- No image attachments
- No note categories/tags
- No sharing functionality
- No note locking/security

### Planned Enhancements
- 📁 Folders/categories
- 🏷️ Tags system
- 📷 Image attachments
- 🔒 Note encryption
- ☁️ Cloud backup (Firebase)
- 📤 Share notes
- 🔔 Reminders
- ✅ Checklist support

## 🧪 Testing Checklist

- [ ] Create new note successfully
- [ ] Edit existing note
- [ ] Delete single note
- [ ] Delete all notes
- [ ] Search notes by title
- [ ] Search notes by content
- [ ] Clear search
- [ ] Change note color
- [ ] Notes persist after restart
- [ ] Toggle theme (light/dark)
- [ ] Empty state displays correctly
- [ ] Timestamps display correctly
- [ ] Grid layout responsive
- [ ] Auto-save on back works

## 📖 Provider State Management Concepts

### ChangeNotifier
A class that provides change notification to its listeners.

**Key Methods:**
- `notifyListeners()`: Notify all listeners about changes
- `addListener()`: Register a listener (automatic with Provider)
- `removeListener()`: Unregister a listener (automatic)

### Provider Types
1. **Provider**: Basic provider (immutable)
2. **ChangeNotifierProvider**: For ChangeNotifier classes
3. **FutureProvider**: For async operations
4. **StreamProvider**: For streams
5. **MultiProvider**: Multiple providers

### Best Practices
- Keep business logic in provider
- UI only reads/displays data
- Use `listen: false` for actions
- Use Consumer for UI updates
- Dispose controllers properly

## 🎓 Learning Outcomes

After completing this project, you will understand:

✅ **Provider Architecture**: How to structure apps with Provider  
✅ **State Management**: Managing app-wide state effectively  
✅ **ChangeNotifier**: Implementing reactive data models  
✅ **Consumer Pattern**: Building reactive UIs  
✅ **Local Storage**: Persisting data with SharedPreferences  
✅ **JSON Serialization**: Converting objects to/from JSON  
✅ **Async Programming**: Handling async operations properly  
✅ **Navigation**: Passing data between screens  

## 📝 Architecture Diagram

```
┌──────────────────────────────────────┐
│            main.dart                 │
│  ChangeNotifierProvider wraps app   │
└────────────┬─────────────────────────┘
             │
             ▼
┌──────────────────────────────────────┐
│       NotesProvider                  │
│  • _notes: List<Note>                │
│  • addNote()                         │
│  • updateNote()                      │
│  • deleteNote()                      │
│  • setSearchQuery()                  │
│  • loadNotes() / _saveNotes()        │
└────────────┬─────────────────────────┘
             │
             ├──────────────┬───────────────┐
             ▼              ▼               ▼
┌─────────────────┐ ┌──────────────┐ ┌────────────┐
│ NotesListScreen │ │ NoteEditor   │ │ NoteCard   │
│  (Consumer)     │ │  (Consumer)  │ │ (Consumer) │
└─────────────────┘ └──────────────┘ └────────────┘
```

## 🤝 Contributing

This is a student project for educational purposes. Suggestions for improvements are welcome!

## 📄 License

This project is created for educational purposes as part of VKU coursework.

---

**Created with ❤️ by Huỳnh Ngọc An Thuyên**  
**VKU - Đại học Công nghệ Thông tin và Truyền thông Việt - Hàn**  
**Course: PTUDDNT - Mobile Application Development**  
**Project 5: Note App with Provider State Management (Week 9-10)**
