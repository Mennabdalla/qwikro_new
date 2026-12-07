import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';

import '../theme/app_colors.dart';

/// Success animation. Drop a Lottie file at assets/lottie/success.json to use
/// it; otherwise the built-in animated check below is shown.
class SuccessCheck extends StatelessWidget {
  const SuccessCheck({super.key, this.size = 72});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Lottie.asset(
        'assets/lottie/success.json',
        repeat: false,
        errorBuilder: (context, error, stack) => _fallback(context),
      ),
    );
  }

  Widget _fallback(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: AppColors.of(context).primaryAction, shape: BoxShape.circle),
        child: Icon(Icons.check_rounded, color: Colors.white, size: size * 0.6)
            .animate(delay: 250.ms)
            .scale(begin: const Offset(0, 0), end: const Offset(1, 1), duration: 600.ms, curve: Curves.elasticOut)
            .fadeIn(duration: 200.ms),
      )
          .animate()
          .scale(begin: const Offset(0.4, 0.4), end: const Offset(1, 1), duration: 700.ms, curve: Curves.elasticOut)
          .fadeIn(duration: 200.ms);
}

/// Empty state (e.g. "No assigned orders").
class EmptyState extends StatelessWidget {
  const EmptyState(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final secondary = AppColors.of(context).textSecondary;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 56),
      child: Center(
        child: Column(
          children: [
            SizedBox(
              width: 90,
              height: 90,
              child: Lottie.asset(
                'assets/lottie/empty.json',
                errorBuilder: (context, error, stack) => Icon(
                  Icons.inbox_outlined,
                  size: 48,
                  color: secondary,
                )
                    .animate(onPlay: (c) => c.repeat(reverse: true))
                    .slideY(begin: -0.1, end: 0.1, duration: 1200.ms, curve: Curves.easeInOut),
              ),
            ),
            const SizedBox(height: 8),
            Text(text, style: TextStyle(color: secondary, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
