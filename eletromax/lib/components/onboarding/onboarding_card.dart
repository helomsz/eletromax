import 'package:flutter/material.dart';

class OnboardingCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;

  const OnboardingCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmall = screenHeight < 680 || screenWidth < 375;

    final cardHeight = screenHeight * (isSmall ? 0.54 : 0.60);
    final imageAreaHeight = screenHeight * (isSmall ? 0.30 : 0.36);
    final circleSize = screenWidth * (isSmall ? 0.5 : 0.58);
    final imageHeight = circleSize * 0.95;
    final titleSize = isSmall ? 20.0 : 24.0;
    final descSize = isSmall ? 13.0 : 17.0;
    final spacing = isSmall ? 10.0 : 16.0;

    return Center(
      child: SizedBox(
        height: cardHeight,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(35),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                height: imageAreaHeight,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFF1565C0),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                    bottomLeft: Radius.circular(45),
                    bottomRight: Radius.circular(45),
                  ),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: circleSize,
                      height: circleSize,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        shape: BoxShape.circle,
                      ),
                    ),
                    Hero(
                      tag: image,
                      child: image.startsWith('assets/')
                          ? Image.asset(
                              image,
                              height: imageHeight,
                              fit: BoxFit.contain,
                            )
                          : Image.network(
                              image,
                              height: imageHeight,
                              fit: BoxFit.contain,
                            ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: spacing),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: titleSize,
                    height: 1.2,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF111827),
                  ),
                ),
              ),
              SizedBox(height: isSmall ? 6 : 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  description,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: descSize,
                    height: 1.5,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ),
              SizedBox(height: isSmall ? 10 : 14),
            ],
          ),
        ),
      ),
    );
  }
}
