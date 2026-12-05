import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';

class ChooseRoleScreen extends StatefulWidget {
  const ChooseRoleScreen({super.key});

  @override
  State<ChooseRoleScreen> createState() => _ChooseRoleScreenState();
}

class _ChooseRoleScreenState extends State<ChooseRoleScreen> {
  int _role = 1; // Figma shows "Business Driver" selected by default.

  Widget _card(int i, String title, String desc, String tag) {
    final sel = _role == i;
    return AppCard(
      onTap: () => setState(() => _role = i),
      borderColor: sel ? AppColors.primary : null,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppText.title),
          const SizedBox(height: 6),
          Text(desc, style: AppText.caption.copyWith(fontSize: 12)),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: sel
                ? Container(
                    key: const ValueKey('sel'),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(20)),
                    child: Text('Selected', style: AppText.caption.copyWith(color: Colors.white, fontSize: 10)),
                  )
                : Text(tag, key: const ValueKey('tag'), style: AppText.caption.copyWith(color: AppColors.accent, fontSize: 10)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PlainPage(
      title: 'Choose Your Role',
      subtitle: 'Select the account type that fits how you drive.',
      children: [
        _card(0, 'Personal Driver', 'Drive for yourself — create orders and set your own routes.', 'Your own customers'),
        _card(1, 'Business Driver', 'Join a business — receive assigned orders from your dispatcher.', 'Business orders'),
        const SizedBox(height: 12),
        AppButton('Continue to Registration', onTap: () {
          if (_role == 0) {
            context.push('/register');
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Business Driver flow is coming next.')),
            );
          }
        }),
      ],
    );
  }
}
