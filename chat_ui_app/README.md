# 💬 Chat UI Clone - Project 4# chat_ui_app



A Flutter application that clones popular chat interfaces like Messenger or WhatsApp. This project demonstrates complex layouts, scrolling, and dynamic message bubbles.A new Flutter project.



## 🎯 Project Overview## Getting Started



**Course:** PTUDDNT - Mobile Application Development  This project is a starting point for a Flutter application.

**Institution:** VKU (Đại học Công nghệ Thông tin và Truyền thông Việt - Hàn)  

**Student:** Huỳnh Ngọc An Thuyên  A few resources to get you started if this is your first Flutter project:

**Email:** thuyenhna.22it@vku.udn.vn  

**Project:** Week 7-8 Assignment- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)

- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

## ✨ Features

For help getting started with Flutter development, view the

### Core Features[online documentation](https://docs.flutter.dev/), which offers tutorials,

- ✅ **Message Bubbles**: Dynamic sent/received message bubblessamples, guidance on mobile development, and a full API reference.

- ✅ **ListView**: Scrollable message list with auto-scroll to bottom
- ✅ **Message Input**: Text input with send button and emoji/like quick actions
- ✅ **User Status**: Online/offline indicator and avatar display
- ✅ **Timestamps**: Real-time message timestamps (HH:mm format)
- ✅ **Auto Reply**: Simulated conversation with intelligent auto-replies

### UI/UX Features
- 🎨 **Dual Themes**: Light and Dark mode support (Messenger-style)
- 📱 **Responsive Layout**: Row, Column, Container combinations
- 🔄 **Smooth Scrolling**: Auto-scroll to latest messages
- 💬 **Bubble Styling**: Rounded corners with different colors for sent/received
- 👤 **User Avatar**: Profile pictures in bubbles and app bar
- ⚡ **Quick Actions**: Emoji picker, attachment, thumbs-up buttons

### Additional Features
- 🔔 **Action Icons**: Call, video call, and info buttons
- 📝 **Multi-line Input**: Support for longer messages
- ⌨️ **Keyboard Actions**: Send on Enter key
- 🎭 **Dynamic States**: Text input state changes button (send ↔️ like)

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point with theme toggle
├── models/
│   ├── message.dart         # Message data model
│   └── chat_user.dart       # User data model
├── screens/
│   └── chat_screen.dart     # Main chat interface
├── widgets/
│   ├── message_bubble.dart  # Individual message bubble widget
│   └── message_input.dart   # Chat input field with actions
└── theme/
    └── app_theme.dart       # Light/Dark theme configuration
```

## 📋 Technical Requirements Fulfilled

### Required Widgets
- ✅ **ListView**: For scrollable message list
- ✅ **Row**: For message bubble layout (avatar + bubble)
- ✅ **Column**: For message content (text + timestamp)
- ✅ **Container**: For bubble styling and padding

### Advanced Features
- **ScrollController**: Auto-scroll to bottom on new messages
- **TextEditingController**: Input field state management
- **StatefulWidget**: Dynamic UI updates on user actions
- **DateTime**: Timestamp formatting with intl package

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.35.7 or higher
- Dart 3.9.2 or higher
- Visual Studio Code or Android Studio
- Windows 10/11, macOS, or Linux

### Installation

1. **Clone or navigate to project:**
```bash
cd chat_ui_app
```

2. **Install dependencies:**
```bash
flutter pub get
```

3. **Run the app:**
```bash
# For Web (recommended for quick testing)
flutter run -d chrome
# or
flutter run -d edge

# For Windows Desktop
flutter run -d windows

# For Android (requires emulator/device)
flutter run
```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  intl: ^0.20.2  # Date/time formatting for timestamps
```

## 🎨 Design Specifications

### Colors
- **Light Theme:**
  - Sent Bubble: `#0084FF` (Messenger Blue)
  - Received Bubble: `#E4E6EB` (Light Gray)
  - Background: `#FFFFFF` (White)
  - Input Field: `#F0F2F5` (Light Gray)

- **Dark Theme:**
  - Sent Bubble: `#0084FF` (Messenger Blue)
  - Received Bubble: `#3A3B3C` (Dark Gray)
  - Background: `#18191A` (Almost Black)
  - Input Field: `#3A3B3C` (Dark Gray)

### Typography
- Message Text: 15px
- Timestamp: 11px
- User Name: 16px, Semi-bold
- Status Text: 12px

### Spacing
- Bubble Padding: 16px horizontal, 10px vertical
- Message Spacing: 8px horizontal, 4px vertical
- Avatar Size: 32px (16px radius)
- Input Height: ~56px

## 💡 Key Learning Points

### 1. Complex Layouts
- Combining Row, Column, and Container for flexible designs
- Using Flexible/Expanded for responsive sizing
- Implementing custom bubble shapes with BorderRadius

### 2. ListView Management
- Building dynamic lists with ListView.builder
- Implementing auto-scroll with ScrollController
- Managing scroll position on new items

### 3. State Management
- Using StatefulWidget for mutable UI states
- TextEditingController for input field management
- setState for UI updates on user actions

### 4. UI/UX Best Practices
- Visual distinction between sent/received messages
- Online status indicators
- Timestamp formatting for better readability
- Smooth animations and transitions

## 📸 Screenshots

### Light Theme
- Clean, modern chat interface
- Blue sent bubbles, gray received bubbles
- Clear online status indicators

### Dark Theme
- Eye-friendly dark background
- High contrast message bubbles
- Consistent color scheme

## 🔧 Customization Guide

### Change Message Bubble Colors
Edit `lib/theme/app_theme.dart`:
```dart
static const Color sentBubbleColor = Color(0xFF0084FF);  // Your color
static const Color receivedBubbleColor = Color(0xFFE4E6EB);  // Your color
```

### Modify Mock Messages
Edit `lib/screens/chat_screen.dart` in `_loadMockMessages()`:
```dart
Message(
  id: '1',
  text: 'Your custom message here',
  timestamp: DateTime.now(),
  isSentByMe: true,
),
```

### Change User Info
Edit `lib/screens/chat_screen.dart` in `_otherUser`:
```dart
final ChatUser _otherUser = ChatUser(
  id: '1',
  name: 'Your Name Here',
  avatarUrl: 'https://your-avatar-url.com',
  isOnline: true,
);
```

### Add Custom Auto-Replies
Edit `_generateAutoReply()` in `chat_screen.dart`:
```dart
if (lowerCase.contains('your-keyword')) {
  return 'Your custom reply';
}
```

## 🐛 Known Issues & Limitations

### Current Limitations
- Mock data only (no real backend integration)
- Auto-replies are rule-based (not AI-powered)
- No message persistence (data lost on app restart)
- No emoji picker implementation (planned feature)
- No file attachment support (planned feature)

### Planned Enhancements
- 📁 Local storage with shared_preferences
- 😀 Emoji picker integration
- 📷 Image/file attachment support
- 🔍 Message search functionality
- 🔊 Message notifications
- 👥 Multiple chat rooms/conversations

## 📚 Code Documentation

### Key Classes

#### Message Model
```dart
class Message {
  final String id;           // Unique message ID
  final String text;         // Message content
  final DateTime timestamp;  // When message was sent
  final bool isSentByMe;    // Sent or received
  final String? imageUrl;   // Optional image attachment
}
```

#### ChatUser Model
```dart
class ChatUser {
  final String id;          // Unique user ID
  final String name;        // Display name
  final String avatarUrl;   // Profile picture URL
  final bool isOnline;      // Online status
  final String? lastSeen;   // Last seen timestamp
}
```

#### MessageBubble Widget
- Displays individual message in a styled bubble
- Adapts layout based on sender (left/right alignment)
- Shows avatar and timestamp
- Theme-aware colors

#### MessageInput Widget
- Text input field with emoji/attachment buttons
- Dynamic send/like button based on input state
- Keyboard submit support
- State management for input changes

## 🧪 Testing Checklist

- [ ] Send text messages successfully
- [ ] Receive auto-replies after 1 second
- [ ] Messages appear in correct order (oldest to newest)
- [ ] Auto-scroll to bottom on new messages
- [ ] Toggle between light/dark themes
- [ ] Click thumbs-up when input is empty
- [ ] Online status indicator displays correctly
- [ ] Timestamps format properly (HH:mm)
- [ ] Multi-line messages display correctly
- [ ] App bar actions show appropriate messages

## 📖 References & Resources

- [Flutter ListView Documentation](https://api.flutter.dev/flutter/widgets/ListView-class.html)
- [Flutter Layout Tutorial](https://docs.flutter.dev/ui/layout)
- [Material Design Chat Guidelines](https://material.io/design)
- [Messenger Design System](https://www.facebook.com/brand/resources/messenger/)
- [intl Package](https://pub.dev/packages/intl)

## 🤝 Contributing

This is a student project for educational purposes. Suggestions and improvements are welcome!

## 📄 License

This project is created for educational purposes as part of VKU coursework.

---

**Created with ❤️ by Huỳnh Ngọc An Thuyên**  
**VKU - Đại học Công nghệ Thông tin và Truyền thông Việt - Hàn**  
**Course: PTUDDNT - Mobile Application Development**  
**Project 4: Chat UI Clone (Week 7-8)**
