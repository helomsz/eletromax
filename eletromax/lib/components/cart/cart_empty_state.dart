import 'package:flutter/material.dart';

class CartEmptyState extends StatelessWidget {
  final Color primaryBlue;
  final Color lightBlue;

  const CartEmptyState({
    super.key,
    required this.primaryBlue,
    required this.lightBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 130,
            height: 130,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  lightBlue.withOpacity(0.22),
                  primaryBlue.withOpacity(0.08),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: lightBlue.withOpacity(0.18),
                  blurRadius: 28,
                  spreadRadius: -8,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: Icon(
              Icons.shopping_cart,
              size: 60,
              color: primaryBlue,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Seu carrinho está vazio',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Adicione produtos incríveis\nao seu carrinho',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey.shade600,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
