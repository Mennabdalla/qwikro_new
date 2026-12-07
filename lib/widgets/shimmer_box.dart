import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../theme/app_colors.dart';

/// Loading placeholder (we never use CircularProgressIndicator).
class ShimmerBox extends StatelessWidget {
  const ShimmerBox({super.key, this.width, this.height = 16, this.radius = 12});

  final double? width;
  final double height, radius;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Shimmer.fromColors(
      baseColor: palette.surface,
      highlightColor: palette.elevatedSurface,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}

List<Widget> shimmerCards(int n, {double height = 76}) => [
      for (var i = 0; i < n; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: ShimmerBox(height: height, width: double.infinity),
        ),
    ];
