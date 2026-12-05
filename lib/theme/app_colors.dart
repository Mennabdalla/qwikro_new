import 'package:flutter/material.dart';

/// Exact colours from the Figma file.
class AppColors {
  AppColors._();

  static const primary = Color(0xFF194D47); // Primary Green
  static const accent = Color(0xFFFF6B35); // Orange Accent
  static const statusOrange = Color(0xFFD77B4E); // Status Orange
  static const textPrimary = Color(0xFF14201E); // Dark Text
  static const background = Color(0xFFFFFFFF); // Background / White

  // Neutrals are NOT new colours: they are Dark Text at fixed opacity.
  static const textSecondary = Color(0x8C14201E); // 55%
  static const border = Color(0x1F14201E); // 12%
  static const surface = Color(0xFFF3F4F4); // Dark Text @ 5% over white
  static const mint = Color(0x1F194D47); // Primary @ 12%

  // Only used by Sign Out (red in Figma, hex not provided) - replace if needed.
  static const danger = Color(0xFFD64545);
}
