import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Staggered entrance: each child fades + slides up, 50ms after the previous.
extension StaggeredList on List<Widget> {
  List<Widget> staggered({int baseDelayMs = 0, int stepMs = 50}) => [
        for (var i = 0; i < length; i++)
          this[i]
              .animate(delay: Duration(milliseconds: baseDelayMs + i * stepMs))
              .fadeIn(duration: 350.ms, curve: Curves.easeOut)
              .slideY(begin: 0.2, end: 0, duration: 550.ms, curve: Curves.easeOutBack),
      ];
}
