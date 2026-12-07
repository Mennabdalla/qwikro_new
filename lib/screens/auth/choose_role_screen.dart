import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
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
  int _role = 0;

  Widget _card(int i, String title, String desc, String tag) {
    final sel = _role == i;
    final s = context.s;
    final palette = AppColors.of(context);
    return AppCard(
      onTap: () => setState(() => _role = i),
      borderColor: sel ? palette.primaryAction : null,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppText.titleOf(context)),
          const SizedBox(height: 6),
          Text(desc, style: AppText.captionOf(context).copyWith(fontSize: 12)),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: sel
                ? Container(
                    key: const ValueKey('sel'),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.statusOrange, borderRadius: BorderRadius.circular(20)),
                    child: Text(s.tr('Selected', 'محدد'), style: AppText.caption.copyWith(color: Colors.white, fontSize: 10)),
                  )
                : Text(tag, key: const ValueKey('tag'), style: AppText.caption.copyWith(color: AppColors.statusOrange, fontSize: 10)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    return PlainPage(
      title: s.chooseRole,
      subtitle: s.chooseRoleSub,
      children: [
        _card(0, s.personalDriver, s.personalRoleDesc, s.tr('Your own customers', 'عملاؤك الخاصون')),
        _card(1, s.businessDriver, s.businessRoleDesc, s.tr('Business orders', 'طلبات الشركات')),
        const SizedBox(height: 12),
        AppButton(s.continueBtn, onTap: () {
          if (_role == 0) {
            context.push('/register');
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(s.tr('Business Driver flow is coming next.', 'مسار سائق الشركات قادم قريباً.'))),
            );
          }
        }),
      ],
    );
  }
}
