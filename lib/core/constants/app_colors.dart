import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand & Primary Colors
  static const Color primary = Color(0xFF4F46E5); // Indigo/Purple AppBar & Buttons
  static const Color primaryDark = Color(0xFF4338CA);
  static const Color primaryLight = Color(0xFFEEF2FF);

  // Background & Surface Colors
  static const Color scaffoldBackground = Color(0xFFF8F9FB); // Task List, Add & Details BG
  static const Color authBackground = Color(0xFFFFFFFF); // Sign In Screen BG
  static const Color surface = Color(0xFFFFFFFF); // Cards & Input Fields
  static const Color border = Color(0xFFD1D5DB);
  static const Color divider = Color(0xFFE5E7EB);

  // Text Colors
  static const Color textPrimary = Color(0xFF111827); // Headings & Task Titles
  static const Color textSecondary = Color(0xFF6B7280); // Subtitles, Dates & Descriptions
  static const Color textHint = Color(0xFF9CA3AF); // Input Hints & OR text
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Priority Colors (Solid & Soft Badge Variants)
  static const Color priorityLow = Color(0xFF22C55E);
  static const Color priorityLowBg = Color(0xFFDCFCE7);
  static const Color priorityLowText = Color(0xFF15803D);

  static const Color priorityMedium = Color(0xFFEAB308);
  static const Color priorityMediumBg = Color(0xFFFEF3C7);
  static const Color priorityMediumText = Color(0xFFB45309);

  static const Color priorityHigh = Color(0xFFDC2626);
  static const Color priorityHighBg = Color(0xFFFEE2E2);
  static const Color priorityHighText = Color(0xFFB91C1C);

  // Task Status Colors
  static const Color statusPendingBg = Color(0xFFFEF3C7);
  static const Color statusPendingText = Color(0xFFB45309);
  static const Color statusCompletedBg = Color(0xFFDCFCE7);
  static const Color statusCompletedText = Color(0xFF15803D);

  // Misc
  static const Color googleBlue = Color(0xFF4285F4);
  static const Color shadow = Color(0x0D000000);
}