import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/cards.dart';

class SupportTicketsScreen extends StatelessWidget {
  const SupportTicketsScreen({super.key});

  Widget _ticket(String id, String status, Color c, String title, String sub) => AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(id, style: AppText.bodyBold.copyWith(fontSize: 12)),
                Text(status, style: AppText.caption.copyWith(color: c, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 4),
            Text(title, style: AppText.bodyBold),
            const SizedBox(height: 2),
            Text(sub, style: AppText.caption),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Support Tickets',
      group: 'Group F • Screen 32',
      children: [
        _ticket('#TKT-7841', 'Resolved', AppColors.primary, 'Payment Not Credited', 'Closed · Resolved by support'),
        _ticket('#TKT-7902', 'In Progress', AppColors.statusOrange, 'App Freezes on Trip Screen', 'Opened · Support is investigating'),
        const SizedBox(height: 4),
        Text('New Ticket', style: AppText.title),
        const SizedBox(height: 10),
        const AppTextField(label: 'Subject', hint: 'Subject'),
        const AppTextField(label: 'Describe the problem...', hint: 'Describe the problem...', maxLines: 4),
        AppButton('Submit Ticket', onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ticket submitted.')));
        }),
        const SizedBox(height: 12),
        Center(child: Text('You will be notified when support replies.', style: AppText.caption.copyWith(fontSize: 10))),
      ],
    );
  }
}
