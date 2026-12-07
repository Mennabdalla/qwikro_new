import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final AnimationController _roadController;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _roadController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4500),
    )..addStatusListener(_onStatus);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_navigated) {
        _controller.forward();
      }
    });
  }

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      _goLogin();
    }
  }

  void _goLogin() {
    if (_navigated || !mounted) return;
    _navigated = true;
    _controller.stop();
    _roadController.stop();
    context.go('/login');
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_onStatus);
    _controller.dispose();
    _roadController.dispose();
    super.dispose();
  }

  double _seg(double t, double start, double end, [Curve curve = Curves.easeOutCubic]) {
    if (t <= start) return 0.0;
    if (t >= end) return 1.0;
    return curve.transform(((t - start) / (end - start)).clamp(0.0, 1.0));
  }

  Widget _letter(String path) => Align(
        widthFactor: 0.84,
        child: Image.asset(
          path,
          height: 64,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.high,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _goLogin,
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: isDark ? null : const Color(0xFFF7F8F7),
            gradient: isDark
                ? const LinearGradient(
                    colors: [Color(0xFF194D47), Color(0xFF0A1716)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  )
                : null,
          ),
          child: Center(
            child: AnimatedBuilder(
              animation: Listenable.merge([_controller, _roadController]),
              builder: (context, _) {
                final t = _controller.value;

                // 0.00 -> 0.20: w and i fade in & scale 0.5 -> 1.0
                final wiP = _seg(t, 0.00, 0.20, Curves.easeOutBack);
                final wiOpacity = wiP.clamp(0.0, 1.0);
                final wiScale = 0.5 + 0.5 * wiP;

                // 0.15 -> 0.32: k and r fade in & slide up (0,20 -> 0,0)
                final krP = _seg(t, 0.15, 0.32, Curves.easeOutCubic);
                final krDy = 20.0 * (1.0 - krP);

                // 0.30 -> 0.62: Q Gravity Drop & Impact
                double qOpacity = 0.0;
                double qDy = -240.0;
                double qScaleX = 1.0;
                double qScaleY = 1.0;
                if (t >= 0.30) {
                  qOpacity = ((t - 0.30) / 0.04).clamp(0.0, 1.0);
                  if (t < 0.42) {
                    final drop = _seg(t, 0.30, 0.42, Curves.easeInCubic);
                    qDy = -240.0 * (1.0 - drop);
                  } else if (t < 0.45) {
                    final squash = _seg(t, 0.42, 0.45, Curves.easeOut);
                    qDy = 0.0;
                    qScaleX = 1.0 + 0.30 * squash;
                    qScaleY = 1.0 - 0.30 * squash;
                  } else if (t < 0.52) {
                    final bounce = _seg(t, 0.45, 0.52, Curves.easeOut);
                    qDy = -30.0 * math.sin(bounce * math.pi);
                    qScaleX = 1.30 - 0.35 * bounce;
                    qScaleY = 0.70 + 0.35 * bounce;
                  } else if (t < 0.62) {
                    final settle = _seg(t, 0.52, 0.62, Curves.easeOutCubic);
                    qDy = 0.0;
                    qScaleX = 0.95 + 0.05 * settle;
                    qScaleY = 1.05 - 0.05 * settle;
                  } else {
                    qDy = 0.0;
                  }
                }

                final shockwave = t >= 0.42 && t <= 0.62
                    ? ((t - 0.42) / 0.20).clamp(0.0, 1.0)
                    : 0.0;

                // 0.55 -> 0.88: o Delivery Roll
                double oOpacity = 0.0;
                double oDx = 100.0;
                double oAngle = 0.0;
                if (t >= 0.55) {
                  if (t < 0.63) {
                    final enter = _seg(t, 0.55, 0.63, Curves.easeOutCubic);
                    oOpacity = enter;
                    oDx = 100.0 * (1.0 - enter);
                    oAngle = 0.8 * (1.0 - enter);
                  } else if (t < 0.76) {
                    oOpacity = 1.0;
                    final rollLeft = _seg(t, 0.63, 0.76, Curves.easeInOutCubic);
                    oDx = -140.0 * rollLeft;
                    oAngle = -2.0 * math.pi * rollLeft;
                  } else if (t <= 0.88) {
                    oOpacity = 1.0;
                    final rollBack = _seg(t, 0.76, 0.88, Curves.easeOutBack);
                    oDx = -140.0 * (1.0 - rollBack);
                    oAngle = -2.0 * math.pi * (1.0 - rollBack);
                  } else {
                    oOpacity = 1.0;
                    oDx = 0.0;
                    oAngle = 0.0;
                  }
                }

                return Directionality(
                  textDirection: TextDirection.ltr,
                  child: Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      if (isDark)
                        Container(
                          width: 310,
                          height: 130,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                Colors.white.withValues(alpha: 0.16),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Transform.translate(
                            offset: const Offset(0, 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Opacity(
                                  opacity: qOpacity,
                                  child: Transform.translate(
                                    offset: Offset(0, qDy),
                                    child: Transform.scale(
                                      scaleX: qScaleX,
                                      scaleY: qScaleY,
                                      alignment: Alignment.bottomCenter,
                                      child: _letter('animation-parts/letter-01-Q.png'),
                                    ),
                                  ),
                                ),
                                Opacity(
                                  opacity: wiOpacity,
                                  child: Transform.scale(
                                    scale: wiScale,
                                    child: _letter('animation-parts/letter-02-w.png'),
                                  ),
                                ),
                                Opacity(
                                  opacity: wiOpacity,
                                  child: Transform.scale(
                                    scale: wiScale,
                                    child: _letter('animation-parts/letter-03-i.png'),
                                  ),
                                ),
                                Opacity(
                                  opacity: krP,
                                  child: Transform.translate(
                                    offset: Offset(0, krDy),
                                    child: _letter('animation-parts/letter-04-k.png'),
                                  ),
                                ),
                                Opacity(
                                  opacity: krP,
                                  child: Transform.translate(
                                    offset: Offset(0, krDy),
                                    child: _letter('animation-parts/letter-05-r.png'),
                                  ),
                                ),
                                Opacity(
                                  opacity: oOpacity,
                                  child: Transform.translate(
                                    offset: Offset(oDx, 0),
                                    child: Transform.rotate(
                                      angle: oAngle,
                                      child: _letter('animation-parts/letter-06-o.png'),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 280,
                            height: 14,
                            child: CustomPaint(
                              painter: _RoadBarPainter(
                                progress: _roadController.value,
                                shockwave: shockwave,
                                isDark: isDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _RoadBarPainter extends CustomPainter {
  const _RoadBarPainter({
    required this.progress,
    required this.shockwave,
    required this.isDark,
  });

  final double progress;
  final double shockwave;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final pill = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, w, h),
      Radius.circular(h / 2),
    );
    canvas.drawRRect(
      pill,
      Paint()..color = isDark ? const Color(0xFF081211) : const Color(0xFF132B28),
    );

    canvas.save();
    canvas.clipRRect(pill);

    // Continuous dashes scrolling right -> left
    const step = 36.0;
    const dashLen = 16.0;
    final shift = progress * step;
    final dashPaint = Paint()
      ..color = isDark ? const Color(0xFFD77B4E) : Colors.white.withValues(alpha: 0.90)
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;

    final y = h / 2;
    for (double x = w + step - shift; x > -step; x -= step) {
      canvas.drawLine(Offset(x, y), Offset(x - dashLen, y), dashPaint);
    }
    canvas.restore();

    // Expanding #D77B4E shockwave ring under Q on impact
    if (shockwave > 0.0 && shockwave < 1.0) {
      final impactX = w * 0.24;
      final rx = 12.0 + 44.0 * shockwave;
      final ry = 4.0 + 8.0 * shockwave;
      canvas.drawOval(
        Rect.fromCenter(center: Offset(impactX, 2), width: rx * 2, height: ry * 2),
        Paint()
          ..color = const Color(0xFFD77B4E).withValues(alpha: (1.0 - shockwave) * 0.9)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5 * (1.0 - shockwave * 0.5),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RoadBarPainter old) =>
      old.progress != progress || old.shockwave != shockwave || old.isDark != isDark;
}
