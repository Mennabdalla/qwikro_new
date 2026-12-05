import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'pressable_scale.dart';

class _Tab {
  const _Tab(this.label, this.icon, this.path);
  final String label, path;
  final IconData icon;
}

const _tabs = [
  _Tab('Home', Icons.home_outlined, '/home'),
  _Tab('Orders', Icons.inventory_2_outlined, '/orders'),
  _Tab('Earning', Icons.view_column_outlined, '/earnings'),
  _Tab('Insights', Icons.bar_chart_rounded, '/analytics'),
  _Tab('Profile', Icons.account_circle_outlined, '/profile'),
];

/// Same tab highlighting as the Figma frames.
int tabIndexFor(String path) {
  const groups = <int, List<String>>{
    0: ['/home'],
    1: ['/orders', '/pick-location'],
    2: ['/route-plan', '/live-trip', '/confirm-delivery', '/earnings', '/wallet', '/ledger', '/transaction', '/subscription', '/offline'],
    3: ['/analytics', '/notifications', '/safety-alert'],
    4: ['/profile', '/personal-profile', '/settings', '/help', '/tickets'],
  };
  for (final e in groups.entries) {
    if (e.value.any(path.startsWith)) return e.key;
  }
  return 0;
}

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.child, required this.location});

  final Widget child;
  final String location;

  @override
  Widget build(BuildContext context) {
    final current = tabIndexFor(location);
    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 74,
            child: Row(
              children: [
                for (var i = 0; i < _tabs.length; i++)
                  Expanded(
                    child: PressableScale(
                      onTap: () => context.go(_tabs[i].path),
                      child: _NavItem(tab: _tabs[i], active: i == current),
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

class _NavItem extends StatelessWidget {
  const _NavItem({required this.tab, required this.active});

  final _Tab tab;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOutBack,
          width: 44,
          height: 44,
          transform: Matrix4.translationValues(0, active ? -2 : 4, 0),
          decoration: BoxDecoration(
            color: active ? AppColors.accent : Colors.transparent,
            shape: BoxShape.circle,
            boxShadow: active
                ? [BoxShadow(color: AppColors.accent.withValues(alpha: 0.35), blurRadius: 12, offset: const Offset(0, 4))]
                : null,
          ),
          child: Icon(tab.icon, size: 21, color: active ? Colors.white : AppColors.textSecondary),
        ),
        Text(
          tab.label,
          style: AppText.caption.copyWith(
            fontSize: 10,
            fontWeight: active ? FontWeight.w600 : FontWeight.w500,
            color: active ? AppColors.accent : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
