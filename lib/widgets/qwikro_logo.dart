import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

TextStyle _logoStyle(double s) => GoogleFonts.inter(
      fontSize: s,
      fontWeight: FontWeight.w900,
      height: 1.0,
      color: AppColors.primary,
      letterSpacing: 0,
    );

class LogoPieces {
  LogoPieces._();

  static Widget q(double s) => Baseline(
        baseline: s * 0.88,
        baselineType: TextBaseline.alphabetic,
        child: CustomPaint(size: Size(s * 1.02, s * 1.0), painter: _QPainter()),
      );

  static Widget letter(String c, double s) => Text(c, style: _logoStyle(s));

  static Widget i(double s) => Stack(
        clipBehavior: Clip.none,
        children: [
          Text('ı', style: _logoStyle(s)),
          Positioned(
            left: 0,
            right: 0,
            top: s * 0.12,
            child: Center(
              child: Container(
                width: s * 0.16,
                height: s * 0.16,
                decoration: const BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      );

  static Widget oWithRider(double s) => Stack(
        clipBehavior: Clip.none,
        children: [
          Text('o', style: _logoStyle(s)),
          Positioned(
            left: -s * 0.1,
            top: -s * 0.02,
            child: CustomPaint(size: Size(s * 0.95, s * 0.5), painter: _RiderPainter()),
          ),
        ],
      );
}

class QwikroLogo extends StatelessWidget {
  const QwikroLogo({super.key, this.size = 44, this.withRider = true});

  final double size;
  final bool withRider;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        LogoPieces.q(size),
        LogoPieces.letter('w', size),
        LogoPieces.i(size),
        LogoPieces.letter('k', size),
        LogoPieces.letter('r', size),
        if (withRider) LogoPieces.oWithRider(size),
      ],
    );
  }
}

class _QPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width * 0.5, size.height * 0.5);
    final r = size.width * 0.46;
    final dark = Paint()..color = AppColors.primary;

    final tail = Path()
      ..moveTo(c.dx + r * 0.2, c.dy + r * 0.85)
      ..lineTo(c.dx + r * 1.1, c.dy + r * 1.0)
      ..lineTo(c.dx + r * 0.85, c.dy + r * 0.4)
      ..close();
    canvas.drawPath(tail, dark);
    canvas.drawCircle(c, r, dark);
    canvas.drawCircle(c, r * 0.56, Paint()..color = AppColors.background);

    final pc = Offset(c.dx, c.dy - r * 0.1);
    final pr = r * 0.3;
    final orange = Paint()..color = AppColors.accent;
    final pin = Path()
      ..moveTo(pc.dx - pr * 0.9, pc.dy + pr * 0.4)
      ..lineTo(c.dx, c.dy + r * 0.45)
      ..lineTo(pc.dx + pr * 0.9, pc.dy + pr * 0.4)
      ..close();
    canvas.drawPath(pin, orange);
    canvas.drawCircle(pc, pr, orange);
    canvas.drawCircle(pc, pr * 0.4, Paint()..color = AppColors.background);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _RiderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final p = Paint()
      ..color = AppColors.accent
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = h * 0.09;
    final fill = Paint()..color = AppColors.accent;

    canvas.drawLine(Offset(0, h * 0.28), Offset(w * 0.22, h * 0.28), p);
    canvas.drawLine(Offset(w * 0.06, h * 0.5), Offset(w * 0.26, h * 0.5), p);
    canvas.drawLine(Offset(0, h * 0.72), Offset(w * 0.2, h * 0.72), p);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.3, h * 0.12, w * 0.26, h * 0.32),
        Radius.circular(h * 0.05),
      ),
      fill,
    );
    canvas.drawCircle(Offset(w * 0.78, h * 0.1), h * 0.11, fill);
    canvas.drawLine(Offset(w * 0.7, h * 0.24), Offset(w * 0.62, h * 0.55), p);
    canvas.drawLine(Offset(w * 0.7, h * 0.28), Offset(w * 0.9, h * 0.42), p);
    canvas.drawLine(Offset(w * 0.5, h * 0.62), Offset(w * 0.95, h * 0.62), p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}