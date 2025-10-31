# Firebase Login App

A Flutter application demonstrating Firebase Authentication integration with email and password login.

## Features

- ✅ User registration with email and password
- ✅ User login with email and password
- ✅ Email validation
- ✅ Password strength validation
- ✅ Display user information
- ✅ StreamBuilder for auth state management
- ✅ Logout functionality
- ✅ Email verification option
- ✅ Error handling for various authentication scenarios

## Technical Stack

- **Flutter**: UI framework
- **firebase_core**: Firebase core functionality
- **firebase_auth**: Firebase authentication
- **StreamBuilder**: Real-time auth state management

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── firebase_options.dart        # Firebase configuration
└── screens/
    ├── auth_wrapper.dart        # Auth state wrapper with StreamBuilder
    ├── login_screen.dart        # Login screen
    ├── register_screen.dart     # Registration screen
    └── home_screen.dart         # Home screen with user info
```

## Setup Instructions

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Firebase Setup

#### Option A: Using FlutterFire CLI (Recommended)

1. Install FlutterFire CLI:
```bash
dart pub global activate flutterfire_cli
```

2. Configure Firebase:
```bash
flutterfire configure
```

This will:
- Create a Firebase project (or select existing one)
- Register your app with Firebase
- Generate `firebase_options.dart` with your configuration

#### Option B: Manual Setup

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Add your app to the Firebase project (Android/iOS/Web)
3. Download configuration files:
   - Android: `google-services.json` → `android/app/`
   - iOS: `GoogleService-Info.plist` → `ios/Runner/`
4. Update `firebase_options.dart` with your configuration
5. Enable Email/Password authentication in Firebase Console

### 3. Enable Email/Password Authentication

1. Go to Firebase Console
2. Navigate to Authentication → Sign-in method
3. Enable "Email/Password" provider
4. Save changes

### 4. Run the App

```bash
flutter run
```

## Key Features Implementation

### StreamBuilder for Auth State

The app uses `StreamBuilder` to listen to authentication state changes:

```dart
StreamBuilder<User?>(
  stream: FirebaseAuth.instance.authStateChanges(),
  builder: (context, snapshot) {
    if (snapshot.hasData) {
      return HomeScreen();
    }
    return LoginScreen();
  },
)
```

### Authentication Flow

1. **Registration**: Creates new user account
2. **Login**: Authenticates existing users
3. **Auto-redirect**: StreamBuilder automatically navigates based on auth state
4. **Logout**: Signs out and returns to login screen

### Error Handling

Comprehensive error handling for:
- Invalid email
- Wrong password
- User not found
- Email already in use
- Weak password
- Network errors

## User Information Displayed

- Email address
- User ID (UID)
- Email verification status
- Account creation date

## Outcome

✅ **Firebase-based login app** with complete authentication flow, user registration, login, and user information display using StreamBuilder for real-time auth state management.

## Testing

1. Register a new account
2. Login with credentials
3. View user information on home screen
4. Logout and verify redirect to login
5. Test error scenarios (invalid email, wrong password, etc.)

## Additional Features

- Password visibility toggle
- Form validation
- Loading states
- Success/Error messages
- Email verification prompt for unverified users

## Notes

- Make sure to configure Firebase properly before running
- The placeholder `firebase_options.dart` needs to be replaced with actual configuration
- For production, enable additional Firebase security rules
- Consider adding password reset functionality
- Add remember me functionality if needed
