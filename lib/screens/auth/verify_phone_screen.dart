import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';

class VerifyPhoneScreen extends StatefulWidget {
  const VerifyPhoneScreen({super.key});

  @override
  State<VerifyPhoneScreen> createState() => _VerifyPhoneScreenState();
}

class _VerifyPhoneScreenState extends State<VerifyPhoneScreen> {
  static const _code = '482916';
  int _left = 59;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_left > 0) setState(() => _left--);
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PlainPage(
      title: 'Verify Your Phone',
      subtitle: 'Enter the 6-digit code sent to your phone.',
      children: [
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 0; i < 6; i++)
              Container(
                width: 44,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(_code[i], style: AppText.h2),
              )
                  .animate(delay: Duration(milliseconds: 250 + i * 70))
                  .scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1), duration: 500.ms, curve: Curves.elasticOut)
                  .fadeIn(duration: 200.ms),
          ],
        ),
        const SizedBox(height: 22),
        Center(
          child: Text(
            'Resend code in 00:${_left.toString().padLeft(2, '0')}',
            style: AppText.caption.copyWith(fontSize: 12),
          ),
        ),
        const SizedBox(height: 22),
        AppButton('Verify & Continue', onTap: () => context.go('/home')),
        const SizedBox(height: 16),
        Center(child: Text('Demo code 482916 is pre-filled.', style: AppText.caption)),
      ],
    );
  }
}
