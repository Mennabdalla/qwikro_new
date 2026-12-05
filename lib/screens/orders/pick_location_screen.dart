import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/map_widgets.dart';

class PickLocationScreen extends StatefulWidget {
  const PickLocationScreen({super.key});

  @override
  State<PickLocationScreen> createState() => _PickLocationScreenState();
}

class _PickLocationScreenState extends State<PickLocationScreen> {
  static const _h = 250.0;
  Offset _pin = const Offset(0.5, 0.5); // 0..1 inside the map

  String get _lat => (30.0444 + (0.5 - _pin.dy) * 0.02).toStringAsFixed(4);
  String get _lng => (31.2357 + (_pin.dx - 0.5) * 0.02).toStringAsFixed(4);

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Pick Location on Map',
      group: 'Group B • Screen 13',
      children: [
        TextField(
          style: AppText.body,
          decoration: const InputDecoration(hintText: 'Search address...', fillColor: AppColors.surface),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, c) {
            final w = c.maxWidth;
            return GestureDetector(
              onPanUpdate: (d) => setState(() {
                _pin = Offset(
                  (_pin.dx + d.delta.dx / w).clamp(0.05, 0.95),
                  (_pin.dy + d.delta.dy / _h).clamp(0.05, 0.95),
                );
              }),
              onTapDown: (d) => setState(() {
                _pin = Offset(d.localPosition.dx / w, d.localPosition.dy / _h);
              }),
              child: MapGrid(
                height: _h,
                child: Stack(
                  children: [
                    Positioned(
                      left: _pin.dx * w - 18,
                      top: _pin.dy * _h - 18,
                      child: SizedBox(
                        width: 36,
                        height: 36,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.statusOrange.withValues(alpha: 0.5), width: 2),
                              ),
                            )
                                .animate(onPlay: (c) => c.repeat())
                                .scale(begin: const Offset(0.6, 0.6), end: const Offset(1.2, 1.2), duration: 1200.ms)
                                .fadeOut(duration: 1200.ms),
                            const PinDot(size: 16),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        Center(child: Text('GPS: $_lat° N, $_lng° E', style: AppText.bodyBold.copyWith(fontSize: 12))),
        const SizedBox(height: 4),
        Center(child: Text('Cairo — drag the pin to adjust', style: AppText.caption)),
        const SizedBox(height: 18),
        AppButton('Confirm Location', onTap: () => context.pop('Map pin: $_lat, $_lng')),
      ],
    );
  }
}
