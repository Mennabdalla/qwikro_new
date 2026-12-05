import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/map_widgets.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  Widget _item(BuildContext context, String title, String body, String time, {bool unread = false}) => AppCard(
        onTap: () => context.go('/orders'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (unread) ...[const PinDot(size: 7, color: AppColors.accent), const SizedBox(width: 8)],
                Text(title, style: AppText.bodyBold),
              ],
            ),
            const SizedBox(height: 4),
            Text(body, style: AppText.caption.copyWith(fontSize: 12)),
            const SizedBox(height: 6),
            Text(time, style: AppText.caption.copyWith(fontSize: 10)),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Notifications',
      group: 'Group E • Screen 26',
      children: [
        Text('Latest updates', style: AppText.caption.copyWith(fontSize: 12)),
        const SizedBox(height: 10),
        _item(context, 'New order assigned', 'Order #B-2084 assigned by Business Admin.', '2 min ago', unread: true),
        _item(context, 'Route re-optimised', 'Updated stop sequence: 5 stops remaining.', '15 min ago'),
        const SizedBox(height: 8),
        Center(child: Text('Tap a notification to open its order.', style: AppText.caption.copyWith(fontSize: 10))),
      ],
    );
  }
}
