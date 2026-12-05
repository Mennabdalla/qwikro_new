import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/pressable_scale.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlainPage(
      title: 'Reset Password',
      subtitle: 'We will send a reset code to your email.',
      children: [
        AppTextField(label: 'Email', controller: TextEditingController(text: 'tarek.hassan@qwikro.app')),
        AppButton('Send Code', style: AppButtonStyle.outlined, onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Code sent (demo: 482916).')));
        }),
        const SizedBox(height: 16),
        AppTextField(label: '6-digit Code', controller: TextEditingController(text: '482916')),
        AppTextField(label: 'New Password', controller: TextEditingController(text: '12345678'), obscure: true),
        const SizedBox(height: 4),
        AppButton('Update Password', onTap: () => context.go('/login')),
        const SizedBox(height: 14),
        Center(
          child: PressableScale(
            onTap: () => context.go('/login'),
            child: Text('Back to Login', style: AppText.bodyBold.copyWith(fontSize: 12, color: AppColors.primary)),
          ),
        ),
      ],
    );
  }
}
