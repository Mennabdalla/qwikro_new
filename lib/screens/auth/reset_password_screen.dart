import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/pressable_scale.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _email = TextEditingController(text: 'tarek.hassan@qwikro.app');
  final _code = TextEditingController(text: '482916');
  final _password = TextEditingController(text: '12345678');

  @override
  void dispose() {
    _email.dispose();
    _code.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    return PlainPage(
      title: s.resetPassword,
      subtitle: s.resetPasswordSub,
      children: [
        AppTextField(label: s.emailOrPhone, controller: _email),
        AppButton(s.sendResetCode, style: AppButtonStyle.outlined, onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(s.tr('Code sent (demo: 482916).', 'تم إرسال الرمز (تجريبي: 482916).'))),
          );
        }),
        const SizedBox(height: 16),
        AppTextField(label: s.tr('6-digit Code', 'رمز التحقق (6 أرقام)'), controller: _code),
        AppTextField(label: s.tr('New Password', 'كلمة المرور الجديدة'), controller: _password, obscure: true),
        const SizedBox(height: 4),
        AppButton(s.tr('Update Password', 'تحديث كلمة المرور'), onTap: () => context.go('/login')),
        const SizedBox(height: 14),
        Center(
          child: PressableScale(
            onTap: () => context.go('/login'),
            child: Text(
              s.tr('Back to Login', 'العودة لتسجيل الدخول'),
              style: AppText.bodyBold.copyWith(fontSize: 12, color: palette.primaryAction),
            ),
          ),
        ),
      ],
    );
  }
}
