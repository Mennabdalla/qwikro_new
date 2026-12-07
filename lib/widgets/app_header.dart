import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'pressable_scale.dart';

/// Green screen header: back button (on non-root screens), title, role badge, notifications.
class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.title,
    this.group,
    this.badge,
    this.titleTrailing,
    this.onBack,
    this.showBack = true,
  });

  final String title;
  final String? group;
  final String? badge;
  final Widget? titleTrailing;
  final VoidCallback? onBack;
  final bool showBack;

  void _handleBack(BuildContext context) {
    if (onBack != null) {
      onBack!();
      return;
    }
    final router = GoRouter.maybeOf(context);
    if (router != null && router.canPop()) {
      context.pop();
    } else if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final badgeText = badge ?? context.s.personalDriver;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        border: Theme.of(context).brightness == Brightness.dark
            ? Border(bottom: BorderSide(color: palette.border))
            : null,
      ),
      child: SafeArea(
        bottom: false,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 72),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
            child: Row(
              children: [
                if (showBack) ...[
                  IconButton(
                    onPressed: () => _handleBack(context),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 38, minHeight: 38),
                    icon: Icon(
                      isRtl ? Icons.arrow_forward_ios_rounded : Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 4),
                ],
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              title,
                              maxLines: 1,
                              style: AppText.headerTitle.copyWith(fontSize: 20),
                            ),
                          ),
                        ),
                      ),
                      if (titleTrailing != null) ...[const SizedBox(width: 8), titleTrailing!],
                    ],
                  ),
                ),
                if (!showBack || badge != null) ...[
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0x26FFFFFF),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      badgeText,
                      style: AppText.headerSub.copyWith(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
                const SizedBox(width: 12),
                PressableScale(
                  onTap: () => context.push('/notifications'),
                  child: SizedBox(
                    width: 32,
                    height: 32,
                    child: Center(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          const Icon(Icons.notifications_none_rounded, color: Colors.white, size: 22),
                          PositionedDirectional(
                            end: 1,
                            top: 0,
                            child: Container(
                              width: 7,
                              height: 7,
                              decoration: const BoxDecoration(color: AppColors.statusOrange, shape: BoxShape.circle),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
