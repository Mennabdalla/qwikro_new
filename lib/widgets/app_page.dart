import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_header.dart';
import 'pressable_scale.dart';
import 'staggered.dart';

/// Green header + staggered scroll body (used inside the bottom-nav shell).
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.title,
    required this.group,
    required this.children,
    this.titleTrailing,
    this.showBack = true,
    this.padding = const EdgeInsets.fromLTRB(16, 14, 16, 24),
  });

  final String title, group;
  final List<Widget> children;
  final Widget? titleTrailing;
  final bool showBack;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppHeader(title: title, group: group, titleTrailing: titleTrailing, showBack: showBack),
        Expanded(
          child: ListView(
            padding: padding,
            physics: const BouncingScrollPhysics(),
            children: children.staggered(),
          ),
        ),
      ],
    );
  }
}

/// White header screens (Register, Verify, Choose Role, Reset Password).
class PlainPage extends StatelessWidget {
  const PlainPage({super.key, required this.title, this.subtitle, required this.children});

  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          children: [
            Row(
              children: [
                PressableScale(
                  onTap: () => context.canPop() ? context.pop() : context.go('/login'),
                  child: const SizedBox(
                    width: 30,
                    height: 34,
                    child: Icon(Icons.chevron_left_rounded, size: 28, color: AppColors.textPrimary),
                  ),
                ),
                const SizedBox(width: 6),
                Text(title, style: AppText.h2),
              ],
            ),
            if (subtitle != null)
              Padding(
                padding: const EdgeInsets.only(top: 6, bottom: 14),
                child: Text(subtitle!, style: AppText.caption.copyWith(fontSize: 12)),
              ),
            ...children,
          ].staggered(stepMs: 50),
        ),
      ),
    );
  }
}
