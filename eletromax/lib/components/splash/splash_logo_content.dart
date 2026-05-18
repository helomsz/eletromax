import 'package:flutter/material.dart';

class SplashLogoContent extends StatelessWidget {
  final Animation<double> fadeAnimation;

  const SplashLogoContent({super.key, required this.fadeAnimation});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FadeTransition(
        opacity: fadeAnimation,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.15),
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.electric_bolt_rounded,
                size: 70,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'EletroMax',
              style: TextStyle(
                color: Colors.white,
                fontSize: 38,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Tecnologia para sua casa',
              style: TextStyle(
                color: Colors.white.withOpacity(0.85),
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 50),
            SizedBox(
              width: 140,
              child: LinearProgressIndicator(
                minHeight: 5,
                borderRadius: BorderRadius.circular(30),
                backgroundColor: Colors.white.withOpacity(0.15),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
