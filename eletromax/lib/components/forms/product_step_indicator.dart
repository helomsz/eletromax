import 'package:flutter/material.dart';

class ProductStepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final Color activeColor;
  final Color activeAccentColor;

  const ProductStepIndicator({
    super.key,
    required this.currentStep,
    this.totalSteps = 3,
    required this.activeColor,
    this.activeAccentColor = const Color(0xFF42A5F5),
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        totalSteps,
        (index) => Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 8,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              gradient: index <= currentStep
                  ? LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [activeAccentColor, activeColor],
                    )
                  : null,
              color: index <= currentStep ? null : const Color(0xFFDCE6F2),
              boxShadow: index <= currentStep
                  ? [
                      BoxShadow(
                        color: activeColor.withOpacity(0.18),
                        blurRadius: 12,
                        spreadRadius: -6,
                        offset: const Offset(0, 6),
                      ),
                    ]
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
