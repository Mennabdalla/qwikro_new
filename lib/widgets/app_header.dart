import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'pressable_scale.dart';

/// Green screen header: back button, title + "Group • Screen", role badge.
class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.title,
    required this.group,
    this.badge = 'Personal Driver',
    this.titleTrailing,
    this.onBack,
    this.showBack = true,
  });

  final String title, group, badge;
  final Widget? titleTrailing;
  final VoidCallback? onBack;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Container(
      color: AppColors.primary,
      padding: EdgeInsets.fromLTRB(14, top + 10, 14, 14),
      child: Row(
        children: [
          if (showBack)
            PressableScale(
              onTap: onBack ?? () => context.canPop() ? context.pop() : context.go('/home'),
              child: const SizedBox(
                width: 34,
                height: 34,
                child: Icon(Icons.chevron_left_rounded, color: Colors.white, size: 30),
              ),
            ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(title, style: AppText.headerTitle, overflow: TextOverflow.ellipsis),
                    ),
                    if (titleTrailing != null) ...[const SizedBox(width: 6), titleTrailing!],
                  ],
                ),
                Text(group, style: AppText.headerSub),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0x26FFFFFF),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              badge,
              style: AppText.headerSub.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 10),
          PressableScale(
            onTap: () => context.push('/notifications'),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_none_rounded, color: Colors.white, size: 20),
                Positioned(
                  right: 1,
                  top: 0,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
