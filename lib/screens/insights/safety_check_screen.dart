import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/staggered.dart';

/// Full-screen "Are You OK?" check with a 47s countdown ring.
class SafetyCheckScreen extends StatefulWidget {
  const SafetyCheckScreen({super.key});

  @override
  State<SafetyCheckScreen> createState() => _SafetyCheckScreenState();
}

class _SafetyCheckScreenState extends State<SafetyCheckScreen> with SingleTickerProviderStateMixin {
  static const _total = 47;
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: _total))
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed && mounted) context.go('/safety-alert');
    })
    ..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight - 28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 8),
                  Column(
                    children: [
                      Text(s.safetyCheckTitle.toUpperCase(), style: AppText.overline.copyWith(color: Colors.white70)),
                      const SizedBox(height: 10),
                      Text(s.tr('Are You OK?', 'هل أنت بخير؟'), style: AppText.h1.copyWith(color: Colors.white, fontSize: 26)),
                      const SizedBox(height: 8),
                      Text(s.tr('No activity detected while on trip.', 'لم يُرصد أي نشاط أثناء الرحلة.'), style: AppText.caption.copyWith(color: Colors.white70, fontSize: 12)),
                      const SizedBox(height: 36),
                      AnimatedBuilder(
                        animation: _c,
                        builder: (context, _) {
                          final left = (_total * (1 - _c.value)).ceil();
                          return SizedBox(
                            width: 170,
                            height: 170,
                            child: CustomPaint(
                              painter: _RingPainter(1 - _c.value),
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text('$left ${s.tr('s', 'ث')}', style: AppText.h1.copyWith(color: Colors.white, fontSize: 34)),
                                    Text(s.tr('remaining to respond', 'متبقي للاستجابة'), style: AppText.caption.copyWith(color: Colors.white70, fontSize: 10)),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ].staggered(),
                  ),
                  Column(
                    children: [
                      const SizedBox(height: 20),
                      AppButton(s.tr("I'm OK", 'أنا بخير'), style: AppButtonStyle.light, onTap: () => context.go('/live-trip')),
                      const SizedBox(height: 12),
                      OutlinedButtonLike(label: s.tr('Simulate Timeout Alert', 'محاكاة انتهاء المهلة'), onTap: () => context.go('/safety-alert')),
                      const SizedBox(height: 14),
                      Text(
                        s.tr('If you do not respond, an alert is sent to dispatch.', 'إذا لم تستجب، سيتم إرسال تنبيه لغرفة العمليات.'),
                        textAlign: TextAlign.center,
                        style: AppText.caption.copyWith(color: Colors.white70, fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OutlinedButtonLike extends StatelessWidget {
  const OutlinedButtonLike({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppButton(label, style: AppButtonStyle.glass, onTap: onTap);
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final inner = rect.deflate(6);
    canvas.drawArc(
      inner,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..color = const Color(0x26FFFFFF),
    );
    canvas.drawArc(
      inner,
      -math.pi / 2,
      math.pi * 2 * progress,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round
        ..color = AppColors.statusOrange,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.progress != progress;
}
