import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'pressable_scale.dart';

class _Tab {
  const _Tab(this.label, this.icon, this.path);
  final String label, path;
  final IconData icon;
}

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
    final s = context.s;
    final tabs = [
      _Tab(s.navHome, Icons.home_outlined, '/home'),
      _Tab(s.navOrders, Icons.inventory_2_outlined, '/orders'),
      _Tab(s.navEarning, Icons.view_column_outlined, '/earnings'),
      _Tab(s.navInsights, Icons.bar_chart_rounded, '/analytics'),
      _Tab(s.navProfile, Icons.account_circle_outlined, '/profile'),
    ];

    return Scaffold(
      extendBody: false,
      body: child,
      bottomNavigationBar: _CurvedBottomBar(
        tabs: tabs,
        currentIndex: current,
        onSelect: (i) => context.go(tabs[i].path),
      ),
    );
  }
}

class _CurvedBottomBar extends StatefulWidget {
  const _CurvedBottomBar({
    required this.tabs,
    required this.currentIndex,
    required this.onSelect,
  });

  final List<_Tab> tabs;
  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  State<_CurvedBottomBar> createState() => _CurvedBottomBarState();
}

class _CurvedBottomBarState extends State<_CurvedBottomBar> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _posAnimation;
  double _currentPos = 0;

  @override
  void initState() {
    super.initState();
    _currentPos = widget.currentIndex.toDouble();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    );
    _posAnimation = AlwaysStoppedAnimation<double>(_currentPos);
  }

  @override
  void didUpdateWidget(covariant _CurvedBottomBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      final start = _posAnimation.value;
      final end = widget.currentIndex.toDouble();
      _posAnimation = Tween<double>(begin: start, end: end).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
      );
      _controller
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final barBg = isDark ? AppColors.darkSurface : Colors.white;
    const barTopOffset = 14.0;
    const barBodyHeight = 64.0;
    final totalHeight = barTopOffset + barBodyHeight + bottomInset;
    const indicatorSize = 46.0;

    return SizedBox(
      height: totalHeight,
      child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final count = widget.tabs.length;
            final slotWidth = width / count;

            return AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final animatedLogical = _posAnimation.value;
                final visualIndex = isRtl ? (count - 1 - animatedLogical) : animatedLogical;
                final notchCenterX = (visualIndex + 0.5) * slotWidth;
                final activeTab = widget.tabs[widget.currentIndex];

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Bar background + concave notch + top border
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _NotchedBarPainter(
                          notchCenterX: notchCenterX,
                          topOffset: barTopOffset,
                          fillColor: barBg,
                          borderColor: palette.border,
                          isDark: isDark,
                        ),
                      ),
                    ),
                    // Elevated #D77B4E circular indicator gliding with notch
                    Positioned(
                      left: notchCenterX - indicatorSize / 2,
                      top: 0,
                      child: Container(
                        width: indicatorSize,
                        height: indicatorSize,
                        decoration: BoxDecoration(
                          color: AppColors.statusOrange,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.statusOrange.withValues(alpha: isDark ? 0.42 : 0.34),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(activeTab.icon, size: 22, color: Colors.white),
                      ),
                    ),
                    // Tab hit targets + inactive icons + labels
                    Positioned(
                      left: 0,
                      right: 0,
                      top: barTopOffset,
                      bottom: bottomInset,
                      child: Row(
                        children: [
                          for (var i = 0; i < count; i++)
                            Expanded(
                              child: PressableScale(
                                onTap: () => widget.onSelect(i),
                                child: _TabSlot(
                                  tab: widget.tabs[i],
                                  active: i == widget.currentIndex,
                                  distanceToNotch: (animatedLogical - i).abs().clamp(0.0, 1.0),
                                  inactiveColor: palette.textSecondary,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
    );
  }
}

class _TabSlot extends StatelessWidget {
  const _TabSlot({
    required this.tab,
    required this.active,
    required this.distanceToNotch,
    required this.inactiveColor,
  });

  final _Tab tab;
  final bool active;
  final double distanceToNotch;
  final Color inactiveColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Opacity(
          opacity: distanceToNotch,
          child: Icon(tab.icon, size: 21, color: inactiveColor),
        ),
        const SizedBox(height: 5),
        Text(
          tab.label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.caption.copyWith(
            fontSize: 10,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            color: active ? AppColors.statusOrange : inactiveColor,
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _NotchedBarPainter extends CustomPainter {
  const _NotchedBarPainter({
    required this.notchCenterX,
    required this.topOffset,
    required this.fillColor,
    required this.borderColor,
    required this.isDark,
  });

  final double notchCenterX;
  final double topOffset;
  final Color fillColor;
  final Color borderColor;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    const notchHalfWidth = 38.0;
    const notchDepth = 23.0;

    final left = (notchCenterX - notchHalfWidth).clamp(0.0, w);
    final right = (notchCenterX + notchHalfWidth).clamp(0.0, w);

    final topCurve = Path()
      ..moveTo(0, topOffset)
      ..lineTo(left, topOffset)
      ..cubicTo(
        left + notchHalfWidth * 0.48,
        topOffset,
        notchCenterX - notchHalfWidth * 0.44,
        topOffset + notchDepth,
        notchCenterX,
        topOffset + notchDepth,
      )
      ..cubicTo(
        notchCenterX + notchHalfWidth * 0.44,
        topOffset + notchDepth,
        right - notchHalfWidth * 0.48,
        topOffset,
        right,
        topOffset,
      )
      ..lineTo(w, topOffset);

    final fillPath = Path.from(topCurve)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    // Subtle elevation shadow above the curved bar
    canvas.drawShadow(
      fillPath,
      Colors.black.withValues(alpha: isDark ? 0.35 : 0.08),
      6,
      false,
    );

    canvas.drawPath(fillPath, Paint()..color = fillColor);

    canvas.drawPath(
      topCurve,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );
  }

  @override
  bool shouldRepaint(covariant _NotchedBarPainter old) =>
      old.notchCenterX != notchCenterX ||
      old.fillColor != fillColor ||
      old.borderColor != borderColor ||
      old.isDark != isDark;
}
