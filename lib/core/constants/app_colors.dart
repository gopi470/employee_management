import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Corporate Colors
  static const Color primary = Color(0xFF1A365D);       // Deep Corporate Navy
  static const Color primaryLight = Color(0xFF2B4C7E);
  static const Color primaryContainer = Color(0xFFE2E8F0);
  
  // Secondary & Accent Colors
  static const Color secondary = Color(0xFF0D9488);     // Emerald Teal
  static const Color tertiary = Color(0xFFD97706);      // Warm Amber (Pending)
  static const Color success = Color(0xFF16A34A);       // Vibrant Green
  static const Color warning = Color(0xFFEA580C);       // Deep Orange
  static const Color error = Color(0xFFDC2626);         // Crimson Red
  static const Color info = Color(0xFF0284C7);          // Ocean Blue

  // Light Mode Colors
  static const Color bgLight = Color(0xFFF8FAFC);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardBorderLight = Color(0xFFE2E8F0);

  // Dark Mode Colors
  static const Color bgDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color cardBorderDark = Color(0xFF334155);

  // Neutral Text Colors
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color textMutedLight = Color(0xFF94A3B8);

  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color textMutedDark = Color(0xFF64748B);
}
