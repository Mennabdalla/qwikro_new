import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Font: Inter everywhere.
class AppText {
  AppText._();

  static TextStyle _s(double size, FontWeight w, Color c, {double? ls}) =>
      GoogleFonts.inter(fontSize: size, fontWeight: w, color: c, letterSpacing: ls);

  static TextStyle get h1 => _s(24, FontWeight.w700, AppColors.textPrimary);
  static TextStyle get h2 => _s(17, FontWeight.w700, AppColors.textPrimary);
  static TextStyle get title => _s(15, FontWeight.w700, AppColors.textPrimary);
  static TextStyle get body => _s(13, FontWeight.w500, AppColors.textPrimary);
  static TextStyle get bodyBold => _s(13, FontWeight.w600, AppColors.textPrimary);
  static TextStyle get label => _s(12, FontWeight.w500, AppColors.textSecondary);
  static TextStyle get caption => _s(11, FontWeight.w400, AppColors.textSecondary);
  static TextStyle get overline =>
      _s(10, FontWeight.w600, AppColors.textSecondary, ls: 0.6);
  static TextStyle get button => _s(14, FontWeight.w600, Colors.white);
  static TextStyle get headerTitle => _s(17, FontWeight.w700, Colors.white);
  static TextStyle get headerSub => _s(10, FontWeight.w400, const Color(0xB3FFFFFF));
  static TextStyle get bigNumber => _s(34, FontWeight.w700, AppColors.primary);
}
