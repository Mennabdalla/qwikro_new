import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';

class SafetyAlertScreen extends StatelessWidget {
  const SafetyAlertScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    return AppPage(
      title: s.safetyAlertTitle,
      children: [
        AppCard(
          color: AppColors.statusOrange,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('!', style: AppText.h1.copyWith(color: Colors.white, fontSize: 22)),
              const SizedBox(height: 4),
              Text(s.tr('Safety Alert Created', 'تم إنشاء تنبيه سلامة'), style: AppText.title.copyWith(color: Colors.white)),
              const SizedBox(height: 6),
              Text(s.tr('Non-response to 60s Inactivity Prompt', 'عدم الاستجابة لفحص النشاط خلال 60 ثانية'), style: AppText.caption.copyWith(color: Colors.white, fontSize: 12)),
              Text(s.tr('Emergency Dispatch Notified', 'تم إشعار غرفة الطوارئ'), style: AppText.caption.copyWith(color: Colors.white, fontSize: 12)),
            ],
          ),
        ),
        AppCard(
          child: Column(
            children: [
              KeyValue(s.tr('Check sent', 'وقت الفحص'), '2:15 PM'),
              KeyValue(s.tr('Reason', 'السبب'), s.tr('No activity on trip', 'لا يوجد نشاط أثناء الرحلة')),
              KeyValue(s.tr('Dispatch', 'الإشعار'), s.tr('Notified', 'تم الإشعار'), valueColor: AppColors.statusOrange),
              KeyValue(s.tr('Driver', 'السائق'), 'Tarek Hassan'),
            ],
          ),
        ),
        AppButton(s.tr('I am OK — Dismiss Alert', 'أنا بخير — إغلاق التنبيه'), onTap: () => context.go('/home')),
        const SizedBox(height: 12),
        Center(child: Text(s.tr('Dismissal confirms you are safe.', 'الإغلاق يؤكد أنك بأمان.'), style: AppText.captionOf(context).copyWith(fontSize: 10))),
      ],
    );
  }
}
