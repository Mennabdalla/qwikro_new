import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  Widget _stat(BuildContext context, String v, String l) {
    final palette = AppColors.of(context);
    return AppCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(v, style: AppText.h1Of(context).copyWith(color: palette.statValue, fontSize: 22)),
          const SizedBox(height: 4),
          Text(l, style: AppText.captionOf(context), overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    return AppPage(
      title: s.analyticsTitle,
      showBack: false,
      children: [
        Text(s.tr("Today's performance", 'أداء اليوم'), style: AppText.captionOf(context).copyWith(fontSize: 12)),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.65,
            children: [
              _stat(context, '24', s.tr('delivered', 'تم تسليمها')),
              _stat(context, '5', s.tr('remaining', 'متبقية')),
              _stat(context, '142 ${s.km}', s.tr('distance covered', 'المسافة المقطوعة')),
              _stat(context, s.tr('4h 12m', '4س 12د'), s.tr('on road', 'على الطريق')),
            ],
          ),
        ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.tr('Route solver', 'محسّن المسار'), style: AppText.titleOf(context)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text('2.4 ${s.tr('s', 'ث')}', style: AppText.h1Of(context).copyWith(color: palette.statValue, fontSize: 22)),
                  const SizedBox(width: 34),
                  Text(s.tr('0 violations', '0 مخالفات'), style: AppText.bodyBold.copyWith(color: AppColors.statusOrange)),
                ],
              ),
              const SizedBox(height: 4),
              Text(s.tr('Last optimisation · no constraint violations', 'آخر تحسين · بدون أي مخالفات قيود'), style: AppText.captionOf(context)),
            ],
          ),
        ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.tr('Completion', 'نسبة الإنجاز'), style: AppText.titleOf(context)),
              const SizedBox(height: 4),
              Text(s.tr('24 of 29 orders delivered', 'تم تسليم 24 من أصل 29 طلباً'), style: AppText.captionOf(context).copyWith(fontSize: 12)),
              const SizedBox(height: 12),
              const AppProgressBar(value: 0.83),
              const SizedBox(height: 6),
              Text(s.tr('83% complete', 'مكتمل 83%'), style: AppText.caption.copyWith(color: palette.primaryAction, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Center(child: Text(s.tr('Analytics refresh after each delivery.', 'تتحدث التحليلات بعد كل توصيلة.'), style: AppText.captionOf(context).copyWith(fontSize: 10))),
      ],
    );
  }
}
