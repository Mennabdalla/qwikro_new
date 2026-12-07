import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import 'account_profile_screen.dart';

class PersonalProfileScreen extends StatelessWidget {
  const PersonalProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    return AppPage(
      title: s.personalProfileTitle,
      children: [
        const ProfileHeaderCard(),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.tr('Account Type', 'نوع الحساب'), style: AppText.captionOf(context)),
              const SizedBox(height: 4),
              Text(s.personalDriver, style: AppText.bodyBoldOf(context)),
            ],
          ),
        ),
      ],
    );
  }
}
