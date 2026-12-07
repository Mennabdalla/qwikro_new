import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/cards.dart';

class SupportTicketsScreen extends StatelessWidget {
  const SupportTicketsScreen({super.key});

  Widget _ticket(BuildContext context, String id, String status, Color c, String title, String sub) => AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(id, style: AppText.bodyBoldOf(context).copyWith(fontSize: 12)),
                Text(status, style: AppText.caption.copyWith(color: c, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 4),
            Text(title, style: AppText.bodyBoldOf(context)),
            const SizedBox(height: 2),
            Text(sub, style: AppText.captionOf(context)),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    return AppPage(
      title: s.supportTicketsTitle,
      children: [
        _ticket(
          context,
          '#TKT-7841',
          s.tr('Resolved', 'تم الحل'),
          palette.primaryAction,
          s.tr('Payment Not Credited', 'لم يُضف مبلغ الدفع'),
          s.tr('Closed · Resolved by support', 'مغلقة · تم الحل من الدعم'),
        ),
        _ticket(
          context,
          '#TKT-7902',
          s.filterInProgress,
          AppColors.statusOrange,
          s.tr('App Freezes on Trip Screen', 'توقف التطبيق في شاشة الرحلة'),
          s.tr('Opened · Support is investigating', 'مفتوحة · الدعم قيد التحقق'),
        ),
        const SizedBox(height: 4),
        Text(s.tr('New Ticket', 'تذكرة جديدة'), style: AppText.titleOf(context)),
        const SizedBox(height: 10),
        AppTextField(label: s.tr('Subject', 'الموضوع'), hint: s.tr('Subject', 'الموضوع')),
        AppTextField(label: s.tr('Describe the problem...', 'اشرح المشكلة...'), hint: s.tr('Describe the problem...', 'اشرح المشكلة...'), maxLines: 4),
        AppButton(s.tr('Submit Ticket', 'إرسال التذكرة'), onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(s.tr('Ticket submitted.', 'تم إرسال التذكرة.'))),
          );
        }),
        const SizedBox(height: 12),
        Center(child: Text(s.tr('You will be notified when support replies.', 'سيتم إشعارك عند رد فريق الدعم.'), style: AppText.captionOf(context).copyWith(fontSize: 10))),
      ],
    );
  }
}
