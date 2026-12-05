import 'package:flutter/material.dart';

import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import 'account_profile_screen.dart';

class PersonalProfileScreen extends StatelessWidget {
  const PersonalProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Personal Profile',
      group: 'Account & Profile',
      children: [
        const ProfileHeaderCard(),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Account Type', style: AppText.caption),
              const SizedBox(height: 4),
              Text('Personal Driver', style: AppText.bodyBold),
            ],
          ),
        ),
      ],
    );
  }
}
