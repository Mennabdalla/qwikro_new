import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Grid "map" used as the map placeholder in the design.
class MapGrid extends StatelessWidget {
  const MapGrid({super.key, this.height = 180, this.child});

  final double height;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      height: height,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: palette.elevatedSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: palette.border),
      ),
      child: CustomPaint(painter: _GridPainter(palette.border), child: child),
    );
  }
}

class _GridPainter extends CustomPainter {
  const _GridPainter(this.borderColor);
  final Color borderColor;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = borderColor
      ..strokeWidth = 1;
    for (var i = 1; i < 3; i++) {
      canvas.drawLine(Offset(size.width * i / 3, 0), Offset(size.width * i / 3, size.height), p);
      canvas.drawLine(Offset(0, size.height * i / 3), Offset(size.width, size.height * i / 3), p);
    }
  }

  @override
  bool shouldRepaint(covariant _GridPainter old) => old.borderColor != borderColor;
}

class PinDot extends StatelessWidget {
  const PinDot({super.key, this.size = 14, this.color = AppColors.statusOrange});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      );
}
