import 'package:flutter/material.dart';

class CartQuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  const CartQuantitySelector({
    super.key,
    required this.quantity,
    required this.onDecrease,
    required this.onIncrease,
  });

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.of(context).size.width <= 375;

    return Container(
      height: isCompact ? 36 : 40,
      padding: EdgeInsets.symmetric(horizontal: isCompact ? 1 : 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isCompact ? 14 : 16),
        border: Border.all(color: const Color(0xFFE5EEF9)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1565C0).withOpacity(0.06),
            blurRadius: 14,
            spreadRadius: -6,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _QuantityButton(
            icon: Icons.remove,
            onTap: onDecrease,
            size: isCompact ? 30 : 34,
            iconSize: isCompact ? 14 : 16,
            borderRadius: isCompact ? 10 : 12,
          ),
          SizedBox(
            width: isCompact ? 28 : 32,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isCompact ? 14 : 15,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF111827),
              ),
            ),
          ),
          _QuantityButton(
            icon: Icons.add,
            onTap: onIncrease,
            size: isCompact ? 30 : 34,
            iconSize: isCompact ? 14 : 16,
            borderRadius: isCompact ? 10 : 12,
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final double iconSize;
  final double borderRadius;

  const _QuantityButton({
    required this.icon,
    required this.onTap,
    required this.size,
    required this.iconSize,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF4F9FF), Color(0xFFEAF3FF)],
          ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Icon(icon, size: iconSize, color: const Color(0xFF1565C0)),
      ),
    );
  }
}
