import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';

class SafetyAlertScreen extends StatelessWidget {
  const SafetyAlertScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Safety Alert',
      group: 'Group E • Screen 28',
      children: [
        AppCard(
          color: AppColors.statusOrange,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('!', style: AppText.h1.copyWith(color: Colors.white, fontSize: 22)),
              const SizedBox(height: 4),
              Text('Safety Alert Created', style: AppText.title.copyWith(color: Colors.white)),
              const SizedBox(height: 6),
              Text('Non-response to 60s Inactivity Prompt', style: AppText.caption.copyWith(color: Colors.white, fontSize: 12)),
              Text('Emergency Dispatch Notified', style: AppText.caption.copyWith(color: Colors.white, fontSize: 12)),
            ],
          ),
        ),
        const AppCard(
          child: Column(
            children: [
              KeyValue('Check sent', '2:15 PM'),
              KeyValue('Reason', 'No activity on trip'),
              KeyValue('Dispatch', 'Notified', valueColor: AppColors.statusOrange),
              KeyValue('Driver', 'Tarek Hassan'),
            ],
          ),
        ),
        AppButton('I am OK — Dismiss Alert', onTap: () => context.go('/home')),
        const SizedBox(height: 12),
        Center(child: Text('Dismissal confirms you are safe.', style: AppText.caption.copyWith(fontSize: 10))),
      ],
    );
  }
}
