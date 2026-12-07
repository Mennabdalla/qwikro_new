import 'package:flutter/material.dart';

/// Brand and theme color tokens.
class AppColors {
  AppColors._();

  static const primary = Color(0xFF194D47); // Primary Green / Teal
  static const accent = Color(0xFFFF6B35); // Orange Accent (Light Mode)
  static const statusOrange = Color(0xFFD77B4E); // Terracotta Orange
  static const textPrimary = Color(0xFF14201E); // Dark Text
  static const background = Color(0xFFFFFFFF); // Background / White

  // Light neutrals (preserved intact)
  static const textSecondary = Color(0x8C14201E); // 55%
  static const border = Color(0x1F14201E); // 12%
  static const surface = Color(0xFFF3F4F4); // Dark Text @ 5% over white
  static const mint = Color(0x1F194D47); // Primary @ 12%

  // Dark mode tokens
  static const darkScaffold = Color(0xFF0A1716);
  static const darkElevated = Color(0xFF122B28);
  static const darkSurface = Color(0xFF194D47);
  static const darkTealRim = Color(0xFF256B63);
  static const darkBorder = Color(0x26FFFFFF); // Subtle white border (15%)
  static const darkTextPrimary = Color(0xFFFFFFFF);
  static const darkTextSecondary = Color(0xFFB8CECB);
  static const darkMint = Color(0x29FFFFFF);

  // Semantic danger
  static const danger = Color(0xFFD64545);

  /// Reads the active [AppPalette] from [Theme.of(context)].
  static AppPalette of(BuildContext context) {
    return Theme.of(context).extension<AppPalette>() ??
        (Theme.of(context).brightness == Brightness.dark
            ? AppPalette.dark
            : AppPalette.light);
  }
}

/// Theme-aware palette attached to [ThemeData.extensions].
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.scaffold,
    required this.surface,
    required this.elevatedSurface,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.primaryAction,
    required this.secondaryBg,
    required this.secondaryFg,
    required this.mint,
    required this.statValue,
  });

  final Color scaffold;
  final Color surface;
  final Color elevatedSurface;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color primaryAction;
  final Color secondaryBg;
  final Color secondaryFg;
  final Color mint;
  final Color statValue;

  static const light = AppPalette(
    scaffold: AppColors.background,
    surface: AppColors.surface,
    elevatedSurface: AppColors.background,
    border: AppColors.border,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    primaryAction: AppColors.primary,
    secondaryBg: AppColors.background,
    secondaryFg: AppColors.primary,
    mint: AppColors.mint,
    statValue: AppColors.primary,
  );

  static const dark = AppPalette(
    scaffold: AppColors.darkScaffold,
    surface: AppColors.darkElevated,
    elevatedSurface: AppColors.darkElevated,
    border: AppColors.darkBorder,
    textPrimary: AppColors.darkTextPrimary,
    textSecondary: AppColors.darkTextSecondary,
    primaryAction: AppColors.statusOrange,
    secondaryBg: AppColors.darkTextPrimary,
    secondaryFg: AppColors.primary,
    mint: AppColors.darkMint,
    statValue: AppColors.darkTextPrimary,
  );

  @override
  AppPalette copyWith({
    Color? scaffold,
    Color? surface,
    Color? elevatedSurface,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? primaryAction,
    Color? secondaryBg,
    Color? secondaryFg,
    Color? mint,
    Color? statValue,
  }) {
    return AppPalette(
      scaffold: scaffold ?? this.scaffold,
      surface: surface ?? this.surface,
      elevatedSurface: elevatedSurface ?? this.elevatedSurface,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      primaryAction: primaryAction ?? this.primaryAction,
      secondaryBg: secondaryBg ?? this.secondaryBg,
      secondaryFg: secondaryFg ?? this.secondaryFg,
      mint: mint ?? this.mint,
      statValue: statValue ?? this.statValue,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      scaffold: Color.lerp(scaffold, other.scaffold, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      elevatedSurface: Color.lerp(elevatedSurface, other.elevatedSurface, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      primaryAction: Color.lerp(primaryAction, other.primaryAction, t)!,
      secondaryBg: Color.lerp(secondaryBg, other.secondaryBg, t)!,
      secondaryFg: Color.lerp(secondaryFg, other.secondaryFg, t)!,
      mint: Color.lerp(mint, other.mint, t)!,
      statValue: Color.lerp(statValue, other.statValue, t)!,
    );
  }
}
