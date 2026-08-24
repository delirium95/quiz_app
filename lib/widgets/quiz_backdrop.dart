import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class QuizBackdrop extends StatelessWidget {
  const QuizBackdrop({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: AppColors.background),
        const Positioned(
          top: -130,
          right: -90,
          child: _DecorativeCircle(size: 290, color: Color(0x146750E8)),
        ),
        const Positioned(
          bottom: -100,
          left: -80,
          child: _DecorativeCircle(size: 240, color: Color(0x1AFFB55E)),
        ),
        child,
      ],
    );
  }
}

class _DecorativeCircle extends StatelessWidget {
  const _DecorativeCircle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
