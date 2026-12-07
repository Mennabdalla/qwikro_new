import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import 'pressable_scale.dart';

enum AppButtonStyle { primary, outlined, accent, light, glass }

class AppButton extends StatelessWidget {
  const AppButton(
    this.label, {
    super.key,
    required this.onTap,
    this.style = AppButtonStyle.primary,
    this.height = 48,
  });

  final String label;
  final VoidCallback? onTap;
  final AppButtonStyle style;
  final double height;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final (Color bg, Color fg, Color? bd) = switch (style) {
      AppButtonStyle.primary => (palette.primaryAction, Colors.white, null),
      AppButtonStyle.accent => (isDark ? AppColors.statusOrange : AppColors.accent, Colors.white, null),
      AppButtonStyle.outlined => (palette.secondaryBg, palette.secondaryFg, isDark ? null : palette.border),
      AppButtonStyle.light => (Colors.white, AppColors.primary, null),
      AppButtonStyle.glass => (const Color(0x26FFFFFF), Colors.white, null),
    };

    return PressableScale(
      onTap: onTap,
      child: Container(
        height: height,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppTheme.radius),
          border: bd == null ? null : Border.all(color: bd),
        ),
        child: Text(label, style: AppText.button.copyWith(color: fg)),
      ),
    );
  }
}
