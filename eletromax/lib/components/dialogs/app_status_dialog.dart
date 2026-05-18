import 'package:flutter/material.dart';

class AppStatusDialog extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final List<Color> gradientColors;
  final String title;
  final String message;
  final String buttonText;
  final Color buttonColor;
  final VoidCallback? onPressed;

  const AppStatusDialog({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.gradientColors,
    required this.title,
    required this.message,
    this.buttonText = 'Continuar',
    required this.buttonColor,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isCompact = screenWidth <= 375;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(isCompact ? 20 : 28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(isCompact ? 28 : 34),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: isCompact ? 74 : 90,
              height: isCompact ? 74 : 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: gradientColors),
              ),
              child: Icon(icon, color: iconColor, size: isCompact ? 38 : 48),
            ),
            SizedBox(height: isCompact ? 18 : 24),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isCompact ? 21 : 24,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF111827),
              ),
            ),
            SizedBox(height: isCompact ? 10 : 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: isCompact ? 14 : 15,
                height: 1.5,
              ),
            ),
            SizedBox(height: isCompact ? 24 : 30),
            SizedBox(
              width: double.infinity,
              height: isCompact ? 54 : 58,
              child: ElevatedButton(
                onPressed: onPressed ?? () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: buttonColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: Text(
                  buttonText,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isCompact ? 15 : 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
