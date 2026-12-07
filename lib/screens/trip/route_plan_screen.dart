import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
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
    final s = context.s;
    return AppPage(
      title: s.routePlanTitle,
      children: [
        Text(s.tr('Optimised Route (TSP)', 'المسار المحسّن (TSP)'), style: AppText.h2Of(context)),
        const SizedBox(height: 3),
        Text('2 ${s.tr('stops', 'محطات')}  •  18.4 ${s.km}  •  38 ${s.min}', style: AppText.captionOf(context)),
        const SizedBox(height: 12),
        AppCard(
          padding: const EdgeInsets.all(12),
          child: SizedBox(
            height: 230,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.tr('Route map preview', 'معاينة خريطة المسار'), style: AppText.captionOf(context)),
                const Spacer(),
                const _RouteLine(),
                const SizedBox(height: 14),
                Center(child: Text('${s.tr('Stop 1', 'المحطة 1')} — Mona Zaki (P-2011)', style: AppText.bodyBoldOf(context).copyWith(fontSize: 12))),
                const SizedBox(height: 4),
                Center(child: Text('${s.tr('Stop 2', 'المحطة 2')} — Youssef Ahmed (P-2012)', style: AppText.captionOf(context).copyWith(fontSize: 12))),
                const Spacer(),
              ],
            ),
          ),
        ),
        AppCard(
          padding: const EdgeInsets.symmetric(vertical: 18),
          child: Center(child: Text('18.4 ${s.km}  •  38 ${s.min}  •  2 ${s.tr('stops', 'محطات')}', style: AppText.bodyOf(context))),
        ),
        const SizedBox(height: 4),
        AppButton(s.tr('Confirm Route & Start Trip', 'تأكيد المسار وبدء الرحلة'), onTap: () => context.push('/live-trip')),
        const SizedBox(height: 12),
        Center(
          child: Text(
            s.tr('Route is optimised with TSP — Nearest Neighbour + 2-Opt.', 'تم تحسين المسار بخوارزمية TSP — أقرب جار + 2-Opt.'),
            textAlign: TextAlign.center,
            style: AppText.captionOf(context).copyWith(fontSize: 10),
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
    final primary = AppColors.of(context).primaryAction;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1100),
      curve: Curves.easeInOutCubic,
      builder: (context, t, _) => SizedBox(
        height: 16,
        child: LayoutBuilder(
          builder: (context, c) => Stack(
            alignment: AlignmentDirectional.centerStart,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: (c.maxWidth - 12) * t,
                height: 3,
                color: primary,
              ),
              PositionedDirectional(start: 0, child: PinDot(size: 12, color: primary)),
              PositionedDirectional(
                start: (c.maxWidth - 12) * t,
                child: PinDot(size: 12, color: t < 1 ? primary : AppColors.statusOrange),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
