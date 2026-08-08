import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Brand Core ──────────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF1A365D);       // Deep Corporate Navy
  static const Color primaryLight = Color(0xFF2B4C7E);  // Mid Navy
  static const Color primaryLighter = Color(0xFF3B6EA5);// Accent Navy (hover/focus)

  // Gradient stops for hero cards / splash
  static const Color gradientStart = Color(0xFF0F2340);
  static const Color gradientMid = Color(0xFF1A365D);
  static const Color gradientEnd = Color(0xFF1E4D8C);

  // ── Accent Palette ───────────────────────────────────────────────────────────
  static const Color secondary = Color(0xFF0D9488);     // Emerald Teal
  static const Color tertiary = Color(0xFFD97706);      // Warm Amber (Pending)
  static const Color success = Color(0xFF16A34A);       // Vibrant Green
  static const Color warning = Color(0xFFEA580C);       // Deep Orange
  static const Color error = Color(0xFFDC2626);         // Crimson Red
  static const Color info = Color(0xFF0284C7);          // Ocean Blue

  // ── Light Mode Surfaces ─────────────────────────────────────────────────────
  static const Color bgLight = Color(0xFFF1F5F9);        // Cool Slate BG
  static const Color surfaceLight = Color(0xFFFFFFFF);   // Card Surface
  static const Color surfaceElevated = Color(0xFFFAFCFF);// Slightly elevated
  static const Color cardBorderLight = Color(0xFFE2E8F0);
  static const Color dividerLight = Color(0xFFEEF2F8);

  // ── Dark Mode Surfaces ──────────────────────────────────────────────────────
  static const Color bgDark = Color(0xFF0D1117);         // Near-black GitHub-style
  static const Color surfaceDark = Color(0xFF161B22);    // Card surface dark
  static const Color surfaceElevatedDark = Color(0xFF1C2333);
  static const Color cardBorderDark = Color(0xFF30363D);
  static const Color dividerDark = Color(0xFF21262D);

  // ── Container Colors ────────────────────────────────────────────────────────
  static const Color primaryContainer = Color(0xFFDEEAF8);
  static const Color secondaryContainer = Color(0xFFCCF2EE);
  static const Color successContainer = Color(0xFFDCFCE7);
  static const Color errorContainer = Color(0xFFFFE4E4);
  static const Color warningContainer = Color(0xFFFEF3C7);
  static const Color infoContainer = Color(0xFFE0F2FE);

  // ── Text ────────────────────────────────────────────────────────────────────
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF475569);
  static const Color textMutedLight = Color(0xFF94A3B8);

  static const Color textPrimaryDark = Color(0xFFE6EDF3);
  static const Color textSecondaryDark = Color(0xFF8B949E);
  static const Color textMutedDark = Color(0xFF6E7681);

  // ── Utility ─────────────────────────────────────────────────────────────────
  static const Color overlay = Color(0x0A000000);       // Card tint overlay
  static const Color shimmer1 = Color(0xFFECF0F5);
  static const Color shimmer2 = Color(0xFFFFFFFF);
}
