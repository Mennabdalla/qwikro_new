import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  Widget _tick(String t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          children: [
            const Icon(Icons.check_rounded, size: 14, color: AppColors.primary),
            const SizedBox(width: 8),
            Text(t, style: AppText.caption.copyWith(color: AppColors.textPrimary, fontSize: 12)),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Driver Subscription',
      group: 'Group D • Screen 19',
      children: [
        Text('7-Day Free Trial', style: AppText.caption.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('5 Days Left', style: AppText.h2.copyWith(fontSize: 20)),
              const SizedBox(height: 2),
              Text('of your 7-day free trial', style: AppText.caption),
              const SizedBox(height: 12),
              const AppProgressBar(value: 5 / 7),
            ],
          ),
        ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Monthly Plan', style: AppText.bodyBold),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('99 EGP', style: AppText.h1.copyWith(color: AppColors.primary)),
                  const SizedBox(width: 6),
                  Padding(padding: const EdgeInsets.only(bottom: 3), child: Text('/ month', style: AppText.caption)),
                ],
              ),
              const SizedBox(height: 10),
              _tick('Route optimisation (TSP)'),
              _tick('Navigation HUD'),
              _tick('Offline sync'),
            ],
          ),
        ),
        AppButton('Manage Subscription Wallet', style: AppButtonStyle.accent, onTap: () => context.push('/wallet')),
        const SizedBox(height: 10),
        Center(child: Text('Trial ends Oct 21 · No charge during trial', style: AppText.caption.copyWith(fontSize: 10))),
      ],
    );
  }
}
