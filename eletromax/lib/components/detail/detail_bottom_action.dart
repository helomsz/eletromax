import 'package:flutter/material.dart';

class DetailBottomAction extends StatelessWidget {
  final Color accentBlue;
  final Color mediumBlue;
  final VoidCallback onPressed;

  const DetailBottomAction({
    super.key,
    required this.accentBlue,
    required this.mediumBlue,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 24,
      left: 20,
      right: 20,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [accentBlue, mediumBlue],
          ),
          borderRadius: BorderRadius.circular(92),
          boxShadow: [
            BoxShadow(
              color: mediumBlue.withOpacity(0.24),
              blurRadius: 24,
              spreadRadius: -8,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(92),
            ),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Adicionar ao carrinho',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
