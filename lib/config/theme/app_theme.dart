import 'package:flutter/material.dart';

/// App Theme Configuration với Light & Dark Mode
/// Sử dụng Material 3 Design System
class AppTheme {
  // ==================== COLOR PALETTE ====================

  // Primary Colors - Xanh dương hiện đại cho chat app
  static const Color primaryLight = Color(0xFF1976D2); // Blue 700
  static const Color primaryDark = Color(0xFF90CAF9); // Blue 200

  // Secondary Colors - Xanh lá nhẹ cho accents
  static const Color secondaryLight = Color(0xFF26A69A); // Teal 400
  static const Color secondaryDark = Color(0xFF80CBC4); // Teal 200

  // Background Colors
  static const Color backgroundLight = Color(0xFFF5F5F5); // Grey 100
  static const Color backgroundDark = Color(0xFF121212); // Dark background

  // Surface Colors
  static const Color surfaceLight = Colors.white;
  static const Color surfaceDark = Color(0xFF1E1E1E);

  // Message Bubble Colors
  static const Color sentMessageLight = Color(0xFF1976D2); // Blue
  static const Color sentMessageDark = Color(0xFF90CAF9); // Light Blue
  static const Color receivedMessageLight = Color(0xFFE0E0E0); // Grey
  static const Color receivedMessageDark = Color(0xFF2C2C2C); // Dark Grey

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF212121);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryLight = Color(0xFF757575);
  static const Color textSecondaryDark = Color(0xFFB0B0B0);

  // Error Color
  static const Color errorLight = Color(0xFFD32F2F);
  static const Color errorDark = Color(0xFFEF5350);

  // Success Color
  static const Color successLight = Color(0xFF388E3C);
  static const Color successDark = Color(0xFF66BB6A);

  // ==================== LIGHT THEME ====================

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    // Color Scheme
    colorScheme: ColorScheme.light(
      primary: primaryLight,
      secondary: secondaryLight,
      surface: surfaceLight,
      error: errorLight,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: textPrimaryLight,
      onError: Colors.white,
    ),

    // Scaffold
    scaffoldBackgroundColor: backgroundLight,

    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryLight,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),

    // Card
    cardTheme: CardTheme(
      color: surfaceLight,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    // Input Decoration
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceLight,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(color: primaryLight, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      hintStyle: TextStyle(color: textSecondaryLight),
    ),

    // Floating Action Button
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryLight,
      foregroundColor: Colors.white,
      elevation: 4,
    ),

    // Icon Theme
    iconTheme: const IconThemeData(color: textPrimaryLight),

    // Text Theme
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: textPrimaryLight,
      ),
      displayMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: textPrimaryLight,
      ),
      displaySmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: textPrimaryLight,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimaryLight,
      ),
      headlineSmall: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: textPrimaryLight,
      ),
      titleLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textPrimaryLight,
      ),
      bodyLarge: TextStyle(fontSize: 16, color: textPrimaryLight),
      bodyMedium: TextStyle(fontSize: 14, color: textPrimaryLight),
      bodySmall: TextStyle(fontSize: 12, color: textSecondaryLight),
    ),

    // Divider
    dividerTheme: DividerThemeData(
      color: textSecondaryLight.withValues(alpha: 0.2),
      thickness: 1,
    ),
  );

  // ==================== DARK THEME ====================

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    // Color Scheme
    colorScheme: ColorScheme.dark(
      primary: primaryDark,
      secondary: secondaryDark,
      surface: surfaceDark,
      error: errorDark,
      onPrimary: Colors.black,
      onSecondary: Colors.black,
      onSurface: textPrimaryDark,
      onError: Colors.black,
    ),

    // Scaffold
    scaffoldBackgroundColor: backgroundDark,

    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: surfaceDark,
      foregroundColor: textPrimaryDark,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimaryDark,
      ),
    ),

    // Card
    cardTheme: CardTheme(
      color: surfaceDark,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    // Input Decoration
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceDark,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(color: primaryDark, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      hintStyle: TextStyle(color: textSecondaryDark),
    ),

    // Floating Action Button
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryDark,
      foregroundColor: Colors.black,
      elevation: 4,
    ),

    // Icon Theme
    iconTheme: const IconThemeData(color: textPrimaryDark),

    // Text Theme
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: textPrimaryDark,
      ),
      displayMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: textPrimaryDark,
      ),
      displaySmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: textPrimaryDark,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimaryDark,
      ),
      headlineSmall: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: textPrimaryDark,
      ),
      titleLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textPrimaryDark,
      ),
      bodyLarge: TextStyle(fontSize: 16, color: textPrimaryDark),
      bodyMedium: TextStyle(fontSize: 14, color: textPrimaryDark),
      bodySmall: TextStyle(fontSize: 12, color: textSecondaryDark),
    ),

    // Divider
    dividerTheme: DividerThemeData(
      color: textSecondaryDark.withValues(alpha: 0.2),
      thickness: 1,
    ),
  );

  // ==================== HELPER METHODS ====================

  /// Get message bubble color based on theme and sender
  static Color getMessageBubbleColor(BuildContext context, bool isSentByMe) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isSentByMe) {
      return isDark ? sentMessageDark : sentMessageLight;
    } else {
      return isDark ? receivedMessageDark : receivedMessageLight;
    }
  }

  /// Get message text color based on theme and sender
  static Color getMessageTextColor(BuildContext context, bool isSentByMe) {
    if (isSentByMe) {
      return Theme.of(context).brightness == Brightness.dark
          ? Colors.black
          : Colors.white;
    } else {
      return Theme.of(context).brightness == Brightness.dark
          ? textPrimaryDark
          : textPrimaryLight;
    }
  }

  /// Get timestamp color based on theme and sender
  static Color getTimestampColor(BuildContext context, bool isSentByMe) {
    if (isSentByMe) {
      return Theme.of(context).brightness == Brightness.dark
          ? Colors.black54
          : Colors.white70;
    } else {
      return Theme.of(context).brightness == Brightness.dark
          ? textSecondaryDark
          : textSecondaryLight;
    }
  }
}
