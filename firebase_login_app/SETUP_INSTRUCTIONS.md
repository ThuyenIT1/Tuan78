# Firebase Setup Instructions

## Prerequisites

1. Flutter SDK installed
2. Firebase account
3. FlutterFire CLI (optional but recommended)

## Step-by-Step Setup

### 1. Install FlutterFire CLI (Recommended Method)

```bash
dart pub global activate flutterfire_cli
```

### 2. Configure Firebase

Run the following command in your project directory:

```bash
flutterfire configure
```

This command will:
- Prompt you to select or create a Firebase project
- Register your app with Firebase for all platforms
- Generate `lib/firebase_options.dart` with your configuration
- Download necessary configuration files

### 3. Enable Email/Password Authentication

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project
3. Navigate to **Authentication** → **Sign-in method**
4. Click on **Email/Password**
5. Toggle **Enable** switch
6. Click **Save**

### 4. Install Dependencies

```bash
flutter pub get
```

### 5. Platform-Specific Setup

#### Android

If using FlutterFire CLI, this is done automatically. Otherwise:

1. Download `google-services.json` from Firebase Console
2. Place it in `android/app/` directory
3. Update `android/build.gradle`:
```gradle
dependencies {
    classpath 'com.google.gms:google-services:4.3.15'
}
```

4. Update `android/app/build.gradle`:
```gradle
apply plugin: 'com.google.gms.google-services'
```

#### iOS

If using FlutterFire CLI, this is done automatically. Otherwise:

1. Download `GoogleService-Info.plist` from Firebase Console
2. Place it in `ios/Runner/` directory
3. Open `ios/Runner.xcworkspace` in Xcode
4. Right-click on Runner → Add Files to "Runner"
5. Select `GoogleService-Info.plist`

#### Web

Update `web/index.html` with Firebase SDK:

```html
<script src="https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js"></script>
<script src="https://www.gstatic.com/firebasejs/10.7.0/firebase-auth-compat.js"></script>
```

### 6. Run the App

```bash
flutter run
```

## Manual Configuration (Alternative)

If you prefer not to use FlutterFire CLI:

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Register your app for each platform (Android, iOS, Web)
3. Download configuration files as described above
4. Manually update `lib/firebase_options.dart` with your Firebase configuration:

```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'YOUR_API_KEY',
  appId: 'YOUR_APP_ID',
  messagingSenderId: 'YOUR_SENDER_ID',
  projectId: 'YOUR_PROJECT_ID',
  storageBucket: 'YOUR_PROJECT_ID.appspot.com',
);
```

## Testing

1. Run the app: `flutter run`
2. Register a new account
3. Check Firebase Console → Authentication → Users to see the new user
4. Test login with the registered credentials
5. Test logout functionality

## Troubleshooting

### Common Issues

1. **"Firebase not initialized"**
   - Make sure `Firebase.initializeApp()` is called before `runApp()`
   - Verify `firebase_options.dart` has correct configuration

2. **"com.google.gms.google-services plugin not found" (Android)**
   - Add Google Services plugin to `android/app/build.gradle`
   - Sync Gradle files

3. **"GoogleService-Info.plist not found" (iOS)**
   - Ensure the file is added to the Xcode project
   - Check file is in `ios/Runner/` directory

4. **Web not working**
   - Verify Firebase SDK scripts are added to `web/index.html`
   - Check browser console for errors

## Security Considerations

1. Enable email verification for production
2. Set up password reset functionality
3. Configure Firebase Security Rules
4. Use Firebase App Check for additional security
5. Enable rate limiting in Firebase Console

## Next Steps

After setup:
- Test all authentication flows
- Customize UI to match your design
- Add additional Firebase services (Firestore, Storage, etc.)
- Implement password reset functionality
- Add social authentication (Google, Facebook, etc.)
