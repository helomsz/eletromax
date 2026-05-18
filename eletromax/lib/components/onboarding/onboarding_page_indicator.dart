import 'package:flutter/material.dart';

class OnboardingPageIndicator extends StatelessWidget {
  final int length;
  final int currentIndex;

  const OnboardingPageIndicator({
    super.key,
    required this.length,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentIndex == index ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: currentIndex == index
                ? const Color(0xFF1565C0)
                : Colors.grey.withOpacity(0.3),
            borderRadius: BorderRadius.circular(60),
          ),
        ),
      ),
    );
  }
}
