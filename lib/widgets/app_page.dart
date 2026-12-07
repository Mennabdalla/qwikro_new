import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_text_styles.dart';
import 'app_header.dart';
import 'pressable_scale.dart';
import 'staggered.dart';

/// Green header + staggered scroll body (used inside the bottom-nav shell).
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.title,
    this.group,
    required this.children,
    this.titleTrailing,
    this.showBack = true,
    this.padding = const EdgeInsets.fromLTRB(16, 14, 16, 24),
  });

  final String title;
  final String? group;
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

/// Plain header screens (Register, Verify, Choose Role, Reset Password).
class PlainPage extends StatelessWidget {
  const PlainPage({super.key, required this.title, this.subtitle, required this.children});

  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          children: [
            Row(
              children: [
                PressableScale(
                  onTap: () => context.canPop() ? context.pop() : context.go('/login'),
                  child: SizedBox(
                    width: 30,
                    height: 34,
                    child: Icon(
                      isRtl ? Icons.arrow_forward_ios_rounded : Icons.arrow_back_ios_new_rounded,
                      size: 20,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(title, style: AppText.h2Of(context)),
              ],
            ),
            if (subtitle != null)
              Padding(
                padding: const EdgeInsets.only(top: 6, bottom: 14),
                child: Text(subtitle!, style: AppText.captionOf(context).copyWith(fontSize: 12)),
              ),
            ...children,
          ].staggered(stepMs: 50),
        ),
      ),
    );
  }
}
