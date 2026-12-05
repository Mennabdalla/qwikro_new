import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  static const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _vals = [0.32, 0.5, 0.38, 0.72, 0.56, 1.0, 0.3];

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'My Earnings',
      group: 'Group D • Screen 23',
      children: [
        AppCard(
          color: AppColors.primary,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Earnings this week', style: AppText.caption.copyWith(color: Colors.white70)),
              const SizedBox(height: 4),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 485),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => Text('${v.round()} EGP', style: AppText.h1.copyWith(color: Colors.white, fontSize: 28)),
              ),
              const SizedBox(height: 4),
              Text('24 deliveries · 20.2 EGP / delivery', style: AppText.caption.copyWith(color: Colors.white70)),
            ],
          ),
        ),
        Text('This week · Mon – Sun', style: AppText.bodyBold),
        const SizedBox(height: 8),
        AppCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Sat · highest day', style: AppText.caption),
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
                              color: i == 5 ? AppColors.accent : AppColors.primary,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          )
                              .animate(delay: Duration(milliseconds: 300 + i * 70))
                              .scaleY(begin: 0, end: 1, alignment: Alignment.bottomCenter, duration: 700.ms, curve: Curves.easeOutBack),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  for (final d in _days)
                    Expanded(child: Center(child: Text(d, style: AppText.caption.copyWith(fontSize: 9)))),
                ],
              ),
            ],
          ),
        ),
        Row(
          children: const [
            Expanded(child: StatTile('deliveries', '24', caps: false)),
            SizedBox(width: 8),
            Expanded(child: StatTile('per delivery', '20.2 EGP', caps: false)),
          ],
        ),
        const SizedBox(height: 12),
        Center(child: Text('Insights update after each delivery.', style: AppText.caption.copyWith(fontSize: 10))),
      ],
    );
  }
}
