import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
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
                if (unread) ...[const PinDot(size: 7, color: AppColors.statusOrange), const SizedBox(width: 8)],
                Expanded(child: Text(title, style: AppText.bodyBoldOf(context))),
              ],
            ),
            const SizedBox(height: 4),
            Text(body, style: AppText.captionOf(context).copyWith(fontSize: 12)),
            const SizedBox(height: 6),
            Text(time, style: AppText.captionOf(context).copyWith(fontSize: 10)),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    return AppPage(
      title: s.notificationsTitle,
      children: [
        Text(s.tr('Latest updates', 'أحدث التحديثات'), style: AppText.captionOf(context).copyWith(fontSize: 12)),
        const SizedBox(height: 10),
        _item(
          context,
          s.tr('New order assigned', 'تم تعيين طلب جديد'),
          s.tr('Order #B-2084 assigned by Business Admin.', 'تم تعيين الطلب #B-2084 من مسؤول الشركة.'),
          s.tr('2 min ago', 'منذ دقيقتين'),
          unread: true,
        ),
        _item(
          context,
          s.tr('Route re-optimised', 'تم إعادة تحسين المسار'),
          s.tr('Updated stop sequence: 5 stops remaining.', 'تم تحديث ترتيب المحطات: متبقي 5 محطات.'),
          s.tr('15 min ago', 'منذ 15 دقيقة'),
        ),
        const SizedBox(height: 8),
        Center(child: Text(s.tr('Tap a notification to open its order.', 'اضغط على الإشعار لفتح الطلب.'), style: AppText.captionOf(context).copyWith(fontSize: 10))),
      ],
    );
  }
}
