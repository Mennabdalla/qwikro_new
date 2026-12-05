import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  Widget _stat(String v, String l) => AppCard(
        margin: EdgeInsets.zero,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(v, style: AppText.h1.copyWith(color: AppColors.primary, fontSize: 22)),
            const SizedBox(height: 4),
            Text(l, style: AppText.caption),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Analytics',
      group: 'Group E • Screen 25',
      children: [
        Text("Today's performance", style: AppText.caption.copyWith(fontSize: 12)),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.9,
            children: [
              _stat('24', 'delivered'),
              _stat('5', 'remaining'),
              _stat('142 km', 'distance covered'),
              _stat('4h 12m', 'on road'),
            ],
          ),
        ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Route solver', style: AppText.title),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text('2.4 s', style: AppText.h1.copyWith(color: AppColors.primary, fontSize: 22)),
                  const SizedBox(width: 34),
                  Text('0 violations', style: AppText.bodyBold.copyWith(color: AppColors.accent)),
                ],
              ),
              const SizedBox(height: 4),
              Text('Last optimisation · no constraint violations', style: AppText.caption),
            ],
          ),
        ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Completion', style: AppText.title),
              const SizedBox(height: 4),
              Text('24 of 29 orders delivered', style: AppText.caption.copyWith(fontSize: 12)),
              const SizedBox(height: 12),
              const AppProgressBar(value: 0.83),
              const SizedBox(height: 6),
              Text('83% complete', style: AppText.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Center(child: Text('Analytics refresh after each delivery.', style: AppText.caption.copyWith(fontSize: 10))),
      ],
    );
  }
}
