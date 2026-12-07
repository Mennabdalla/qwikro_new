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

  static TextStyle h1Of(BuildContext context) =>
      h1.copyWith(color: AppColors.of(context).textPrimary);
  static TextStyle h2Of(BuildContext context) =>
      h2.copyWith(color: AppColors.of(context).textPrimary);
  static TextStyle titleOf(BuildContext context) =>
      title.copyWith(color: AppColors.of(context).textPrimary);
  static TextStyle bodyOf(BuildContext context) =>
      body.copyWith(color: AppColors.of(context).textPrimary);
  static TextStyle bodyBoldOf(BuildContext context) =>
      bodyBold.copyWith(color: AppColors.of(context).textPrimary);
  static TextStyle labelOf(BuildContext context) =>
      label.copyWith(color: AppColors.of(context).textSecondary);
  static TextStyle captionOf(BuildContext context) =>
      caption.copyWith(color: AppColors.of(context).textSecondary);
  static TextStyle overlineOf(BuildContext context) =>
      overline.copyWith(color: AppColors.of(context).textSecondary);
  static TextStyle bigNumberOf(BuildContext context) =>
      bigNumber.copyWith(color: AppColors.of(context).statValue);
}
