import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  
  // Primary Colors (from Figma design)
  static const Color emerald = Color(0xFF10B981); // Success, completion
  static const Color sky = Color(0xFF0EA5E9);     // Planning, calendar
  static const Color purple = Color(0xFFA855F7);  // Focus, target
  static const Color orange = Color(0xFFF97316);  // Trend, warning
  static const Color red = Color(0xFFEF4444);     // Deadline, urgent
  
  // Neutral Colors
  static const Color neutral50 = Color(0xFFF9FAFB);
  static const Color neutral100 = Color(0xFFF3F4F6);
  static const Color neutral200 = Color(0xFFE5E7EB);
  static const Color neutral300 = Color(0xFFD1D5DB);
  static const Color neutral400 = Color(0xFF9CA3AF);
  static const Color neutral500 = Color(0xFF6B7280);
  static const Color neutral600 = Color(0xFF4B5563);
  static const Color neutral700 = Color(0xFF374151);
  static const Color neutral800 = Color(0xFF1F2937);
  static const Color neutral900 = Color(0xFF111827);
  
  // Semantic Colors
  static const Color success = emerald;
  static const Color warning = orange;
  static const Color error = red;
  static const Color info = sky;
  
  // Background Colors
  static const Color backgroundLight = neutral50;
  static const Color backgroundDark = neutral900;
  static const Color surfaceLight = Colors.white;
  static const Color surfaceDark = neutral800;
  
  // Text Colors
  static const Color textPrimaryLight = neutral900;
  static const Color textSecondaryLight = neutral600;
  static const Color textPrimaryDark = neutral50;
  static const Color textSecondaryDark = neutral400;
}
