import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Logo se match karega

  // Primary Colors
  static const Color amber50 = Color(0xFFFEF3C7); // Deep Amber
  static const Color primaryYellow = Color(0xFFFBBF24); // Soft Yellow
  static const Color primaryOrange = Color(0xFFFB923C); // Bright Orange

  static const Color primaryBlue = Color(0xFF1A5F7A);
//  static const Color primaryOrange = Color(0xFFFF8C42);
  static const Color accentGreen = Color(0xFF2ECC71);

  // Background Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color darkBackground = Color(0xFF1A1A1A);

  // Text Colors
  static const Color textPrimary = Color(0xFF2C3E50);
  static const Color textSecondary = Color(0xFF7F8C8D);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Status Colors
  static const Color success = Color(0xFF27AE60);
  static const Color warning = Color(0xFFF39C12);
  static const Color error = Color(0xFFE74C3C);
  static const Color info = Color(0xFF3498DB);

  // Neutral Colors
  static const Color grey50 = Color(0xFFF8F9FA);
  static const Color grey100 = Color(0xFFE9ECEF);
  static const Color grey200 = Color(0xFFDEE2E6);
  static const Color grey300 = Color(0xFFCED4DA);
  static const Color grey400 = Color(0xFFADB5BD);
  static const Color grey500 = Color(0xFF6C757D);

  // Course Category Colors
  static const Color categoryTech = Color(0xFF3498DB);
  static const Color categoryBusiness = Color(0xFF9B59B6);
  static const Color categoryDesign = Color(0xFFE67E22);
  static const Color categoryLanguage = Color(0xFF1ABC9C);

  // Gradients
  static  LinearGradient primaryGradient = LinearGradient(
    colors: [grey500.withOpacity(0.5), primaryOrange],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient orangeGradient = LinearGradient(
    colors: [primaryOrange, Color(0xFFFFB347)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ✨ NEW: Website se additional colors
  static const Color lightOrange = Color(0xFFFFB347); // Light Orange accent
  static const Color deepOrange = Color(0xFFFF8C42); // Deep Orange variant
  static const Color navyBlue = Color(0xFF0F3D52); // Darker blue for headers
  static const Color lightBlue = Color(0xFF2C7A94); // Light blue variant
  static const Color warmBrown = Color(0xFF6B5B4D); // Background overlay tone
  static const Color creamWhite = Color(0xFFFFFBF5); // Warm white
}
