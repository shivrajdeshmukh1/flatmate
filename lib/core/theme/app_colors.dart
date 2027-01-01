import 'package:flutter/material.dart';

/// FlatMate dark-only color tokens.
abstract final class AppColors {
  static const Color background = Color(0xFF0F1115);
  static const Color surface = Color(0xFF1A1D24);
  static const Color surfaceElevated = Color(0xFF222630);
  static const Color surfaceBorder = Color(0xFF2A2F3B);

  static const Color accent = Color(0xFF7C5CFF);
  static const Color accentLight = Color(0xFF9F87FF);
  static const Color accentSoft = Color(0x267C5CFF); // 15% opacity

  static const Color textPrimary = Color(0xFFF2F3F5);
  static const Color textSecondary = Color(0xFFA0A7B4);
  static const Color textMuted = Color(0xFF6B7280);

  static const Color success = Color(0xFF34D399);
  static const Color successSoft = Color(0x2434D399);
  static const Color warning = Color(0xFFFBBF24);
  static const Color warningSoft = Color(0x22FBBF24);
  static const Color danger = Color(0xFFF87171);
  static const Color dangerSoft = Color(0x22F87171);

  static const Color heart = Color(0xFFFF4D6D);
  static const Color shimmerBase = Color(0xFF1A1D24);
  static const Color shimmerHighlight = Color(0xFF282D38);

  static Color matchColor(int score) {
    if (score >= 80) return success;
    if (score >= 60) return accentLight;
    if (score >= 40) return warning;
    return danger;
  }
}
