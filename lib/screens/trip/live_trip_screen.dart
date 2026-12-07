import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
import '../../models/order.dart';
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
    final s = context.s;
    final palette = AppColors.of(context);
    return AppPage(
      title: s.liveTripTitle,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: palette.primaryAction, borderRadius: BorderRadius.circular(20)),
            child: Text(s.tr('Stop 1 of 2', 'المحطة 1 من 2'), style: AppText.caption.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(height: 12),
        Text(s.tr('ETA', 'الوقت المتوقع للوصول'), style: AppText.captionOf(context).copyWith(color: palette.textPrimary)),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 14, end: 9),
          duration: const Duration(milliseconds: 1400),
          curve: Curves.easeOutCubic,
          builder: (context, v, _) => Text('${v.round()} ${s.min}', style: AppText.bigNumberOf(context).copyWith(fontSize: 36)),
        ),
        const SizedBox(height: 12),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.tr('Current customer', 'العميل الحالي'), style: AppText.captionOf(context)),
              const SizedBox(height: 2),
              Text('Mona Zaki — P-2011', style: AppText.titleOf(context)),
              const SizedBox(height: 6),
              Text(s.orderStatus(OrderStatus.outForDelivery), style: AppText.caption.copyWith(color: AppColors.statusOrange, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        Text(s.tr('Trip progress', 'تقدم الرحلة'), style: AppText.captionOf(context).copyWith(color: palette.textPrimary)),
        const SizedBox(height: 8),
        const AppProgressBar(value: 0.5, knob: true),
        const SizedBox(height: 6),
        Text(s.tr('Stop 1 of 2  •  1 stop remaining', 'المحطة 1 من 2  •  متبقي محطة واحدة'), style: AppText.captionOf(context)),
        const SizedBox(height: 14),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.tr('Next stop', 'المحطة التالية'), style: AppText.captionOf(context)),
              const SizedBox(height: 2),
              Text('Youssef Ahmed — P-2012', style: AppText.titleOf(context)),
            ],
          ),
        ),
        AppButton(s.arriveAndConfirm, onTap: () => context.push('/confirm-delivery', extra: 'P-2011')),
        const SizedBox(height: 14),
        Center(
          child: PressableScale(
            onTap: () => context.push('/offline'),
            child: Text(s.tr('Simulate Offline', 'محاكاة انقطاع الاتصال'), style: AppText.bodyBold.copyWith(fontSize: 12, color: palette.primaryAction)),
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: PressableScale(
            onTap: () => context.push('/safety-check'),
            child: Text(s.tr('Simulate inactivity check', 'محاكاة فحص عدم النشاط'), style: AppText.captionOf(context)),
          ),
        ),
      ],
    );
  }
}
