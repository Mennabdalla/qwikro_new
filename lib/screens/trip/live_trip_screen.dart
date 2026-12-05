import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/pressable_scale.dart';

class LiveTripScreen extends StatelessWidget {
  const LiveTripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Live Trip',
      group: 'Group C • Screen 15',
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
            child: Text('Stop 1 of 2', style: AppText.caption.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(height: 12),
        Text('ETA', style: AppText.caption.copyWith(color: AppColors.textPrimary)),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 14, end: 9),
          duration: const Duration(milliseconds: 1400),
          curve: Curves.easeOutCubic,
          builder: (context, v, _) => Text('${v.round()} min', style: AppText.bigNumber.copyWith(fontSize: 36)),
        ),
        const SizedBox(height: 12),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Current customer', style: AppText.caption),
              const SizedBox(height: 2),
              Text('Mona Zaki — P-2011', style: AppText.title),
              const SizedBox(height: 6),
              Text('Out for Delivery', style: AppText.caption.copyWith(color: AppColors.statusOrange, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        Text('Trip progress', style: AppText.caption.copyWith(color: AppColors.textPrimary)),
        const SizedBox(height: 8),
        const AppProgressBar(value: 0.5, knob: true),
        const SizedBox(height: 6),
        Text('Stop 1 of 2  •  1 stop remaining', style: AppText.caption),
        const SizedBox(height: 14),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Next stop', style: AppText.caption),
              const SizedBox(height: 2),
              Text('Youssef Ahmed — P-2012', style: AppText.title),
            ],
          ),
        ),
        AppButton('Confirm Arrival', onTap: () => context.push('/confirm-delivery', extra: 'P-2011')),
        const SizedBox(height: 14),
        Center(
          child: PressableScale(
            onTap: () => context.push('/offline'),
            child: Text('Simulate Offline', style: AppText.bodyBold.copyWith(fontSize: 12, color: AppColors.primary)),
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: PressableScale(
            onTap: () => context.push('/safety-check'),
            child: Text('Simulate inactivity check', style: AppText.caption),
          ),
        ),
      ],
    );
  }
}
