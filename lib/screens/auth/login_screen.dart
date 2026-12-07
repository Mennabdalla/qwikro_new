import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/pressable_scale.dart';
import '../../widgets/qwikro_logo.dart';
import '../../widgets/staggered.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController(text: 'tarek.hassan@qwikro.app');
  final _password = TextEditingController(text: '12345678');

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          children: [
            const Center(child: QwikroLogo(size: 36)),
            const SizedBox(height: 6),
            Center(
              child: Text(
                s.tr('Smarter Deliveries, Faster Routes', 'توصيلات أذكى، مسارات أسرع'),
                style: AppText.captionOf(context),
              ),
            ),
            const SizedBox(height: 26),
            Text(s.loginWelcome, style: AppText.h1Of(context)),
            const SizedBox(height: 4),
            Text(s.loginSubtitle, style: AppText.captionOf(context).copyWith(fontSize: 12)),
            const SizedBox(height: 18),
            AppTextField(label: s.emailOrPhone, controller: _email, keyboardType: TextInputType.emailAddress),
            AppTextField(label: s.password, controller: _password, obscure: true),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: PressableScale(
                onTap: () => context.push('/reset-password'),
                child: Text(
                  s.forgotPassword,
                  style: AppText.caption.copyWith(color: palette.textPrimary),
                ),
              ),
            ),
            const SizedBox(height: 16),
            AppButton(s.signIn, onTap: () => context.go('/home')),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: Center(child: Text('—  ${s.orWord}  —', style: AppText.captionOf(context))),
            ),
            AppButton(
              s.tr('Continue with Google', 'المتابعة عبر جوجل'),
              style: AppButtonStyle.outlined,
              onTap: () => context.go('/home'),
            ),
            const SizedBox(height: 12),
            AppButton(
              s.createNewAccount,
              style: AppButtonStyle.outlined,
              onTap: () => context.push('/choose-role'),
            ),
          ].staggered(baseDelayMs: 100),
        ),
      ),
    );
  }
}
