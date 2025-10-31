import 'package:flutter/material.dart';

class AppTheme {
  // Colors
  static const Color primaryColor = Color(0xFF0084FF);
  static const Color secondaryColor = Color(0xFF00C851);
  static const Color sentBubbleColor = Color(0xFF0084FF);
  static const Color receivedBubbleColor = Color(0xFFE4E6EB);
  static const Color darkSentBubbleColor = Color(0xFF0084FF);
  static const Color darkReceivedBubbleColor = Color(0xFF3A3B3C);

  // Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: Colors.white,
      onSurface: Colors.black87,
    ),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black87,
      elevation: 0,
      centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF0F2F5),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),
    iconTheme: const IconThemeData(
      color: primaryColor,
    ),
  );

  // Dark Theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: const Color(0xFF18191A),
      onSurface: Colors.white,
    ),
    scaffoldBackgroundColor: const Color(0xFF18191A),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF242526),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF3A3B3C),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),
    iconTheme: const IconThemeData(
      color: primaryColor,
    ),
  );

  // Get bubble color based on theme
  static Color getSentBubbleColor(BuildContext context) {
    return sentBubbleColor;
  }

  static Color getReceivedBubbleColor(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? darkReceivedBubbleColor : receivedBubbleColor;
  }

  static Color getBubbleTextColor(BuildContext context, bool isSentByMe) {
    if (isSentByMe) {
      return Colors.white;
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? Colors.white : Colors.black87;
  }
}
