import 'package:flutter/material.dart';

class QwikroLogo extends StatelessWidget {
  const QwikroLogo({super.key, this.size = 44, this.withRider = true});

  final double size;
  final bool withRider;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final logo = Image.asset(
      'mobile/splash-logo.png',
      height: size * 1.35,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: isDark
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(14),
              ),
              child: logo,
            )
          : logo,
    );
  }
}
