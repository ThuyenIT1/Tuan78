# 📱 Personal Profile App

A beautiful Flutter application showcasing a personal profile with modern UI design, responsive layout, and dark/light theme support.

## ✨ Features

- ✅ **Modern UI Design** with Material Design 3
- 🎨 **Dark/Light Theme Toggle** with smooth animations
- 📱 **Responsive Layout** adapts to different screen sizes
- 🎯 **Clean Architecture** with organized folder structure
- 🔗 **Social Links Integration** with URL launcher
- 📊 **Skills Display** with progress indicators
- 🎭 **Custom Fonts** using Google Fonts (Poppins)
- ⚡ **Smooth Animations** and transitions

## 🛠️ Technologies Used

- **Flutter 3.35.7** - UI Framework
- **Dart 3.9.2** - Programming Language
- **Google Fonts** - Beautiful typography
- **Font Awesome Icons** - Rich icon set
- **URL Launcher** - Open social links

## 📂 Project Structure

```
lib/
├── main.dart                      # App entry point
├── models/
│   ├── user_profile.dart         # User profile model
│   ├── skill.dart                # Skills model
│   └── social_link.dart          # Social links model
├── screens/
│   └── profile_screen.dart       # Main profile screen
├── widgets/
│   ├── profile_header.dart       # Profile header widget
│   ├── info_section.dart         # Personal info section
│   ├── skills_section.dart       # Skills display widget
│   └── social_links_section.dart # Social links widget
└── theme/
    └── app_theme.dart            # Theme configuration
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher
- An IDE (VS Code, Android Studio, or IntelliJ)

### Installation

1. **Navigate to the project:**
   ```bash
   cd personal_profile_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   # For Windows Desktop
   flutter run -d windows
   
   # For Web (Edge)
   flutter run -d edge
   
   # For Android Emulator (if available)
   flutter run
   ```

## 🎨 Customization

### Update Your Profile Information

Edit `lib/models/user_profile.dart` to add your personal information.

### Update Your Skills

Edit `lib/models/skill.dart` to add your skills (level: 0.0 to 1.0).

### Update Social Links

Edit `lib/models/social_link.dart` to add your social media URLs.

### Add Your Profile Picture

1. Add your image to `assets/images/profile.jpg`
2. Supported formats: JPG, PNG
3. Recommended size: 500x500 pixels (square)

## 🎓 Learning Outcomes

From this project, you've learned:

1. ✅ Flutter layout widgets (Column, Row, Card, ListTile)
2. ✅ State management with StatefulWidget
3. ✅ Theme configuration and switching
4. ✅ Responsive design principles
5. ✅ Package integration (Google Fonts, Font Awesome, URL Launcher)
6. ✅ Project structure and organization
7. ✅ Material Design 3 components

## 📚 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Material Design 3](https://m3.material.io/)
- [Google Fonts](https://fonts.google.com/)

## 👨‍💻 Author

**VKU Student** - Mobile App Development (PTUDDNT) - Week 1, Project 1

---

**Made with ❤️ using Flutter**
