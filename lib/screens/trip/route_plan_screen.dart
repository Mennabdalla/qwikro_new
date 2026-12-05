import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/map_widgets.dart';

class RoutePlanScreen extends StatelessWidget {
  const RoutePlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Route Plan',
      group: 'Group C • Screen 14',
      children: [
        Text('Optimised Route (TSP)', style: AppText.h2),
        const SizedBox(height: 3),
        Text('2 stops  •  18.4 km  •  38 min', style: AppText.caption),
        const SizedBox(height: 12),
        AppCard(
          padding: const EdgeInsets.all(12),
          child: SizedBox(
            height: 230,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Route map preview', style: AppText.caption),
                const Spacer(),
                const _RouteLine(),
                const SizedBox(height: 14),
                Center(child: Text('Stop 1 — Mona Zaki (P-2011)', style: AppText.bodyBold.copyWith(fontSize: 12))),
                const SizedBox(height: 4),
                Center(child: Text('Stop 2 — Youssef Ahmed (P-2012)', style: AppText.caption.copyWith(fontSize: 12))),
                const Spacer(),
              ],
            ),
          ),
        ),
        AppCard(
          padding: const EdgeInsets.symmetric(vertical: 18),
          child: Center(child: Text('18.4 km  •  38 min  •  2 stops', style: AppText.body)),
        ),
        const SizedBox(height: 4),
        AppButton('Confirm Route & Start Trip', onTap: () => context.push('/live-trip')),
        const SizedBox(height: 12),
        Center(
          child: Text(
            'Route is optimised with TSP — Nearest Neighbour + 2-Opt.',
            textAlign: TextAlign.center,
            style: AppText.caption.copyWith(fontSize: 10),
          ),
        ),
      ],
    );
  }
}

/// Two stops joined by a line that draws itself in.
class _RouteLine extends StatelessWidget {
  const _RouteLine();

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1100),
      curve: Curves.easeInOutCubic,
      builder: (context, t, _) => SizedBox(
        height: 16,
        child: LayoutBuilder(
          builder: (context, c) => Stack(
            alignment: Alignment.centerLeft,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: (c.maxWidth - 12) * t,
                height: 3,
                color: AppColors.primary,
              ),
              const Positioned(left: 0, child: PinDot(size: 12, color: AppColors.primary)),
              Positioned(
                left: (c.maxWidth - 12) * t,
                child: PinDot(size: 12, color: t < 1 ? AppColors.primary : AppColors.statusOrange),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
