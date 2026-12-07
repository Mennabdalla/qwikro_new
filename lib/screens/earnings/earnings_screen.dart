import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  static const _vals = [0.32, 0.5, 0.38, 0.72, 0.56, 1.0, 0.3];

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    final days = s.isArabic
        ? const ['إث', 'ثل', 'أر', 'خم', 'جم', 'سب', 'أح']
        : const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return AppPage(
      title: s.earningsTitle,
      showBack: false,
      children: [
        AppCard(
          color: AppColors.primary,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.tr('Earnings this week', 'أرباح هذا الأسبوع'), style: AppText.caption.copyWith(color: Colors.white70)),
              const SizedBox(height: 4),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 485),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => Text('${v.round()} ${s.egp}', style: AppText.h1.copyWith(color: Colors.white, fontSize: 28)),
              ),
              const SizedBox(height: 4),
              Text(
                s.tr('24 deliveries · 20.2 EGP / delivery', '24 توصيلة · 20.2 ج.م / توصيلة'),
                style: AppText.caption.copyWith(color: Colors.white70),
              ),
            ],
          ),
        ),
        Text(s.tr('This week · Mon – Sun', 'هذا الأسبوع · الإثنين – الأحد'), style: AppText.bodyBoldOf(context)),
        const SizedBox(height: 8),
        AppCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.tr('Sat · highest day', 'السبت · أعلى يوم'), style: AppText.captionOf(context)),
              const SizedBox(height: 8),
              SizedBox(
                height: 110,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < 7; i++)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Container(
                            height: 110 * _vals[i],
                            decoration: BoxDecoration(
                              color: i == 5 ? AppColors.statusOrange : palette.primaryAction,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          )
                              .animate(delay: Duration(milliseconds: 300 + i * 70))
                              .scaleY(begin: 0, end: 1, alignment: Alignment.bottomCenter, duration: 700.ms, curve: Curves.easeOutCubic),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  for (final d in days)
                    Expanded(child: Center(child: Text(d, style: AppText.captionOf(context).copyWith(fontSize: 9)))),
                ],
              ),
            ],
          ),
        ),
        Row(
          children: [
            Expanded(child: StatTile(s.tr('deliveries', 'التوصيلات'), '24', caps: false)),
            const SizedBox(width: 8),
            Expanded(child: StatTile(s.tr('per delivery', 'لكل توصيلة'), '20.2 ${s.egp}', caps: false)),
          ],
        ),
        const SizedBox(height: 12),
        Center(child: Text(s.tr('Insights update after each delivery.', 'يتم تحديث الرؤى بعد كل توصيلة.'), style: AppText.captionOf(context).copyWith(fontSize: 10))),
      ],
    );
  }
}
