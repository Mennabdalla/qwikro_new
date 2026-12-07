import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/order.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'pressable_scale.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.color,
    this.borderColor,
    this.onTap,
    this.margin = const EdgeInsets.only(bottom: 12),
  });

  final Widget child;
  final EdgeInsets padding, margin;
  final Color? color;
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveBorder = borderColor ?? (isDark ? palette.border : null);

    final box = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? palette.surface,
        borderRadius: BorderRadius.circular(12),
        border: effectiveBorder == null ? null : Border.all(color: effectiveBorder, width: 1.2),
      ),
      child: child,
    );
    return Padding(
      padding: margin,
      child: onTap == null ? box : PressableScale(onTap: onTap, child: box),
    );
  }
}

class StatusChip extends StatelessWidget {
  const StatusChip(this.label, {super.key, this.color = AppColors.statusOrange});

  factory StatusChip.order(OrderStatus s, {Key? key, BuildContext? context}) {
    final label = context != null ? context.s.orderStatus(s) : s.label;
    final isDark = context != null && Theme.of(context).brightness == Brightness.dark;
    final color = switch (s) {
      OrderStatus.outForDelivery => AppColors.statusOrange,
      OrderStatus.created => isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
      _ => isDark ? Colors.white : AppColors.primary,
    };
    return StatusChip(label, key: key, color: color);
  }

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: AppText.caption.copyWith(color: color, fontWeight: FontWeight.w600, fontSize: 10),
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(text, style: AppText.overlineOf(context)), if (trailing != null) trailing!],
      ),
    );
  }
}

class KeyValue extends StatelessWidget {
  const KeyValue(this.k, this.v, {super.key, this.bold = false, this.valueColor});

  final String k, v;
  final bool bold;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final ks = bold ? AppText.bodyBoldOf(context) : AppText.labelOf(context);
    final vs = (bold ? AppText.bodyBoldOf(context) : AppText.bodyOf(context)).copyWith(color: valueColor);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: Text(k, style: ks)),
          const SizedBox(width: 8),
          Flexible(child: Text(v, style: vs, textAlign: TextAlign.end)),
        ],
      ),
    );
  }
}

class StatTile extends StatelessWidget {
  const StatTile(this.label, this.value, {super.key, this.valueColor, this.caps = true});

  final String label, value;
  final Color? valueColor;
  final bool caps;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: palette.elevatedSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(caps ? label.toUpperCase() : label, style: AppText.overlineOf(context).copyWith(fontSize: 9)),
          const SizedBox(height: 4),
          Text(value, style: AppText.h1Of(context).copyWith(color: valueColor ?? palette.statValue, fontSize: 22)),
        ],
      ),
    );
  }
}

class AppProgressBar extends StatelessWidget {
  const AppProgressBar({super.key, required this.value, this.knob = false});

  final double value;
  final bool knob;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final barColor = palette.primaryAction;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutBack,
      builder: (context, v, _) => LayoutBuilder(
        builder: (context, c) {
          final w = c.maxWidth * v.clamp(0.0, 1.0);
          return SizedBox(
            height: 14,
            child: Stack(
              alignment: AlignmentDirectional.centerStart,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: palette.border,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                Container(
                  width: w,
                  height: 6,
                  decoration: BoxDecoration(
                    color: barColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                if (knob)
                  PositionedDirectional(
                    start: (w - 6).clamp(0.0, (c.maxWidth - 12).clamp(0.0, double.infinity)),
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: barColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Pills used for filters (All / Assigned / ...).
class FilterChips extends StatelessWidget {
  const FilterChips({super.key, required this.labels, required this.index, required this.onChanged});

  final List<String> labels;
  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: PressableScale(
                onTap: () => onChanged(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOutBack,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: i == index ? palette.primaryAction : palette.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: i == index ? palette.primaryAction : palette.border),
                  ),
                  child: Text(
                    labels[i],
                    style: AppText.bodyBold.copyWith(
                      fontSize: 12,
                      color: i == index ? Colors.white : palette.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Two/three equal segments (Cash|Card, English|Arabic, Light|Dark).
class Segmented extends StatelessWidget {
  const Segmented({super.key, required this.labels, required this.index, required this.onChanged});

  final List<String> labels;
  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Row(
      children: [
        for (var i = 0; i < labels.length; i++)
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.only(start: i == 0 ? 0 : 8),
              child: PressableScale(
                onTap: () => onChanged(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i == index ? palette.primaryAction : palette.elevatedSurface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: i == index ? palette.primaryAction : palette.border),
                  ),
                  child: Text(
                    labels[i],
                    style: AppText.bodyBold.copyWith(color: i == index ? Colors.white : palette.textPrimary),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class MenuRow extends StatelessWidget {
  const MenuRow({super.key, required this.icon, required this.label, this.tint, this.onTap});

  final IconData icon;
  final String label;
  final Color? tint;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final c = tint ?? (isDark ? AppColors.statusOrange : AppColors.primary);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return AppCard(
      onTap: onTap,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(color: c.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, size: 17, color: c),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: AppText.bodyOf(context))),
          Icon(
            isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
            size: 18,
            color: palette.textSecondary,
          ),
        ],
      ),
    );
  }
}
