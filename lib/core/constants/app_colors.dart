import 'package:flutter/material.dart';

class AppColors {
  // --- Core Application Colors (ප්‍රධාන වර්ණ) ---
  static const Color background = Color(
    0xFF0F172A,
  ); // Deep Midnight Blue Backend
  static const Color cardBackground = Color(
    0xFF1E293B,
  ); // Dark Slate Gray for Cards
  static const Color appBarBackground = Color(0xFF1E293B);

  // --- Accent & Interactive Colors (විශේෂ අවස්ථා සඳහා) ---
  static const Color primaryCyan = Color(0xFF06B6D4); // Core Branded Cyan
  static const Color accentOrange = Color(0xFFFB923C); // Virtual Lab Orange
  static const Color successEmerald = Color(
    0xFF10B981,
  ); // Solvers / Correct Answers
  static const Color errorRed = Color(0xFFEF4444); // Hazards / Wrong Answers
  static const Color textPrimary = Color(0xFFFFFFFF); // Bold White Text
  static const Color textSecondary = Color(0xFF94A3B8); // Muted Slate Text

  // --- Periodic Table Category Colors (ආවර්තිතා වගුවේ කාණ්ඩ වර්ණ) ---
  static const Color nonMetal = Color(0xFF38BDF8); // Sky Blue
  static const Color nobleGas = Color(0xFFF472B6); // Pink
  static const Color alkaliMetal = Color(0xFFEF4444); // Red
  static const Color alkalineEarth = Color(0xFFFB923C); // Orange
  static const Color metalloid = Color(0xFFA855F7); // Purple
  static const Color halogen = Color(0xFF10B981); // Emerald Green
  static const Color transitionMetal = Color(0xFF94A3B8); // Slate Gray
  static const Color postTransitionMetal = Color(0xFFFBBF24); // Amber Yellow
  static const Color lanthanide = Color(0xFF2DD4BF); // Teal
  static const Color actinide = Color(0xFFF43F5E); // Rose

  // --- Helper Function: Hex String එකක් Color Object එකක් බවට හැරවීම ---
  // (JSON එකෙන් එන '#ef4444' වැනි අගයන් Flutter UI එකට ගැනීමට)
  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}
