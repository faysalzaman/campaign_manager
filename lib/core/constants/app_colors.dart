import 'package:flutter/material.dart';

/// A collection of colors used throughout the app
class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  // Primary colors (updated)
  static const Color primary = Color(0xFF8EA5D7); // primary / blue
  static const Color primaryLight = Color(0xFFF3CFCF); // primary / pink (light)
  static const Color primaryDark = Color(0xFF4264AD); // primary / dark blue

  // Secondary colors - Teal/Green
  static const Color secondary = Color(0xFF26A69A); // Teal
  static const Color secondaryLight = Color(0xFF4DB6AC); // Light teal
  static const Color secondaryDark = Color(0xFF00897B); // Darker teal

  // Gradient colors (updated)
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF8EA5D7), Color(0xFFF3CFCF)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient primaryGradientVertical = LinearGradient(
    colors: [Color(0xFF8EA5D7), Color(0xFFF3CFCF), Color(0xFFFFFFFF)],
    stops: [0.0, 0.4, 1.0], // 40% blue, 20% pink transition, 40% white
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient primaryGradientDiagonal = LinearGradient(
    colors: [Color(0xFF8EA5D7), Color(0xFFF3CFCF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Primary dark gradient (new)
  static const LinearGradient primaryDarkGradient = LinearGradient(
    colors: [Color(0xFF5977B9), Color(0xFFCF9999)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Background colors
  static const Color lightBackground = Color(0xFFF2F5F8); // Light blue-gray
  static const Color darkBackground = Color(0xFF1D2C38); // Deep blue-gray
  static const Color scaffoldBackground = Color(0xFFF5F5F5);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color darkSurface = Color(0xFF263238); // Dark blue-gray

  // Text colors
  static const Color textDark = Color(0xFF2C363F); // Dark slate
  static const Color textMedium = Color(0xFF5C6670); // Medium slate
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color textDisabled = Color(0xFF9E9E9E);

  // Status colors
  static const Color success = Color(0xFF2E7D32); // Material green 800
  static const Color error = Color(0xFFD32F2F); // Material red 700
  static const Color warning = Color(0xFFF39C12); // Amber
  static const Color info = primary;

  // Border and divider colors
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFBDBDBD);

  // Common colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  // green
  static const Color green = Color(0xFF4CAF50);

  // orange
  static const Color orange = Color(0xFFFF5722);

  // red
  static const Color red = Color(0xFFD32F2F);

  // Grey palette
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);

  // Surface and overlay colors
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F5F5);
  static const Color overlay = Color(0x52000000); // 32% black
}
