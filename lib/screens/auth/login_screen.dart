import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          children: [
            const Center(child: QwikroLogo(size: 36)),
            const SizedBox(height: 6),
            Center(child: Text('Smarter Deliveries, Faster Routes', style: AppText.caption)),
            const SizedBox(height: 26),
            Text('Welcome Back', style: AppText.h1),
            const SizedBox(height: 4),
            Text('Sign in to your driver account', style: AppText.caption.copyWith(fontSize: 12)),
            const SizedBox(height: 18),
            AppTextField(label: 'Email', controller: _email, keyboardType: TextInputType.emailAddress),
            AppTextField(label: 'Password', controller: _password, obscure: true),
            Align(
              alignment: Alignment.centerRight,
              child: PressableScale(
                onTap: () => context.push('/reset-password'),
                child: Text('Forgot Password?', style: AppText.caption.copyWith(color: AppColors.textPrimary)),
              ),
            ),
            const SizedBox(height: 16),
            AppButton('Sign In', onTap: () => context.go('/home')),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: Center(child: Text('—  or  —', style: AppText.caption)),
            ),
            AppButton('Continue with Google', style: AppButtonStyle.outlined, onTap: () => context.go('/home')),
            const SizedBox(height: 12),
            AppButton('Create Account', style: AppButtonStyle.outlined, onTap: () => context.push('/choose-role')),
          ].staggered(baseDelayMs: 100),
        ),
      ),
    );
  }
}
