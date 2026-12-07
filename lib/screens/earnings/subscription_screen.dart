import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  Widget _tick(BuildContext context, String t) {
    final palette = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(Icons.check_rounded, size: 14, color: palette.primaryAction),
          const SizedBox(width: 8),
          Flexible(child: Text(t, style: AppText.captionOf(context).copyWith(color: palette.textPrimary, fontSize: 12))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    return AppPage(
      title: s.subscriptionTitle,
      children: [
        Text(s.tr('7-Day Free Trial', 'فترة تجريبية مجانية 7 أيام'), style: AppText.caption.copyWith(color: AppColors.statusOrange, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.tr('5 Days Left', 'متبقي 5 أيام'), style: AppText.h2Of(context).copyWith(fontSize: 20)),
              const SizedBox(height: 2),
              Text(s.tr('of your 7-day free trial', 'من فترتك التجريبية المجانية'), style: AppText.captionOf(context)),
              const SizedBox(height: 12),
              const AppProgressBar(value: 5 / 7),
            ],
          ),
        ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.tr('Monthly Plan', 'الخطة الشهرية'), style: AppText.bodyBoldOf(context)),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('99 ${s.egp}', style: AppText.h1Of(context).copyWith(color: palette.statValue)),
                  const SizedBox(width: 6),
                  Padding(padding: const EdgeInsets.only(bottom: 3), child: Text(s.tr('/ month', '/ شهر'), style: AppText.captionOf(context))),
                ],
              ),
              const SizedBox(height: 10),
              _tick(context, s.tr('Route optimisation (TSP)', 'تحسين المسار (TSP)')),
              _tick(context, s.tr('Navigation HUD', 'واجهة الملاحة المباشرة')),
              _tick(context, s.offlineSync),
            ],
          ),
        ),
        AppButton(s.tr('Manage Subscription Wallet', 'إدارة محفظة الاشتراك'), style: AppButtonStyle.accent, onTap: () => context.push('/wallet')),
        const SizedBox(height: 10),
        Center(child: Text(s.tr('Trial ends Oct 21 · No charge during trial', 'تنتهي التجربة في 21 أكتوبر · لا رسوم خلال التجربة'), style: AppText.captionOf(context).copyWith(fontSize: 10))),
      ],
    );
  }
}
