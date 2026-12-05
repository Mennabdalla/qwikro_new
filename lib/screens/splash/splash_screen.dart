import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/qwikro_logo.dart';
import '../../theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  int _step = 0;
  final double _size = 54;
  late AnimationController _bikeController;

  @override
  void initState() {
    super.initState();
    _bikeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat();

    Future.delayed(const Duration(milliseconds: 200), () => _go(1));
    Future.delayed(const Duration(milliseconds: 450), () => _go(2));
    Future.delayed(const Duration(milliseconds: 700), () => _go(3));
    Future.delayed(const Duration(milliseconds: 950), () => _go(4));
    Future.delayed(const Duration(milliseconds: 1200), () => _go(5));
    Future.delayed(const Duration(milliseconds: 1400), () => _go(6));
  }

  @override
  void dispose() {
    _bikeController.dispose();
    super.dispose();
  }

  void _go(int s) {
    if (mounted) setState(() => _step = s);
  }

  Widget _reveal(int at, Widget child) => AnimatedOpacity(
        opacity: _step >= at ? 1 : 0,
        duration: const Duration(milliseconds: 200),
        child: AnimatedSlide(
          offset: _step >= at ? Offset.zero : const Offset(0, -1.5),
          duration: const Duration(milliseconds: 550),
          curve: Curves.easeOutBack,
          child: child,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go('/login'),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 280,
                height: 90,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Qwikr بس من غير الـ o
                    Positioned(
                      left: 0,
                      top: 10,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          _reveal(5, LogoPieces.q(_size)),
                          _reveal(2, LogoPieces.letter('w', _size)),
                          _reveal(1, LogoPieces.i(_size)),
                          _reveal(3, LogoPieces.letter('k', _size)),
                          _reveal(4, LogoPieces.letter('r', _size)),
                          SizedBox(width: _size, height: _size),
                        ],
                      ),
                    ),
                    // الموتوسيكل بياخد الـ o ويجري من الكلمة على نفس السطر، مش بينزل تحت
                    AnimatedBuilder(
                      animation: _bikeController,
                      builder: (context, _) {
                        final t = _bikeController.value;
                        double dx;
                        double opacity = 1;

                        if (t < 0.20) {
                          // واقف مكانه على الـ o
                          dx = 225;
                        } else {
                          // بيسيب الكلمة ويجري لقدام على نفس المستوى
                          final p = (t - 0.20) / 0.80;
                          dx = 225 + (p * 220);
                          // بيختفي في الاخر وهو طالع بره
                          if (p > 0.85) opacity = (1 - p) / 0.15;
                        }

                        return Positioned(
                          left: dx,
                          top: 0, // نفس مستوى الكلمة، مش بينزل تحت خالص
                          child: Opacity(
                            opacity: _step >= 6 ? opacity : 0,
                            child: LogoPieces.oWithRider(_size),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),

              // الطريق تحت الكلمة: متصل فوق + متقطع بيتحرك + متصل تحت
              SizedBox(
                width: 280,
                height: 24,
                child: AnimatedBuilder(
                  animation: _bikeController,
                  builder: (context, _) {
                    return CustomPaint(
                      painter: RoadPainter(offset: _bikeController.value * 16),
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),
              AnimatedOpacity(
                opacity: _step >= 6 ? 1 : 0,
                duration: const Duration(milliseconds: 500),
                child: const Column(
                  children: [
                    Text(
                      'Smarter Deliveries, Faster Routes.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Tap anywhere to skip to Login',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RoadPainter extends CustomPainter {
  final double offset;
  RoadPainter({required this.offset});

  @override
  void paint(Canvas canvas, Size size) {
    final solid = Paint()
      ..color = Colors.grey.shade400
      ..strokeWidth = 1.2;
    final dashed = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(0, 3), Offset(size.width, 3), solid);
    canvas.drawLine(Offset(0, size.height - 3), Offset(size.width, size.height - 3), solid);

    double y = size.height / 2;
    double x = -offset;
    while (x < size.width) {
      canvas.drawLine(Offset(x, y), Offset(x + 8, y), dashed);
      x += 16;
    }
  }

  @override
  bool shouldRepaint(RoadPainter old) => old.offset != offset;
}