import 'package:flutter/material.dart';

class SplashBackgroundBubbles extends StatelessWidget {
  const SplashBackgroundBubbles({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -80,
          left: -50,
          child: _bubble(220, Colors.white.withOpacity(0.06)),
        ),
        Positioned(
          bottom: -100,
          right: -70,
          child: _bubble(280, Colors.white.withOpacity(0.05)),
        ),
        Positioned(
          top: 180,
          right: -40,
          child: _bubble(140, Colors.white.withOpacity(0.04)),
        ),
      ],
    );
  }

  Widget _bubble(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
