import 'package:flutter/material.dart';

class PromoBanner extends StatelessWidget {
  final List promotions;

  const PromoBanner({super.key, required this.promotions});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmall = screenWidth < 375;

    final bannerHeight = isSmall ? 160.0 : 190.0;
    final bannerWidth = screenWidth * 0.82;
    final padding = isSmall ? 16.0 : 22.0;
    final titleSize = isSmall ? 18.0 : 22.0;
    final descSize = isSmall ? 12.0 : 13.0;
    final badgeTextSize = isSmall ? 11.0 : 13.0;
    final discountSize = isSmall ? 14.0 : 16.0;
    final arrowBoxSize = isSmall ? 36.0 : 42.0;

    return SizedBox(
      height: bannerHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: promotions.length,
        itemBuilder: (context, index) {
          final promo = promotions[index];

          return Container(
            width: bannerWidth,
            margin: const EdgeInsets.only(right: 16),
            padding: EdgeInsets.all(padding),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: LinearGradient(
                colors: [
                  Color(
                    int.parse(promo['banner_color'].replaceAll('#', '0xFF')),
                  ),
                  const Color(0xFF42A5F5),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.2),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmall ? 10 : 12,
                    vertical: isSmall ? 5 : 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    promo['category'],
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: badgeTextSize,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      promo['title'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: titleSize,
                        height: 1.15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: isSmall ? 3 : 4),
                    Text(
                      promo['description'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: descSize,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      promo['discount_percent'] != 0
                          ? '${promo['discount_percent']}% OFF'
                          : 'Frete grátis',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: discountSize,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: arrowBoxSize,
                      height: arrowBoxSize,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(isSmall ? 12 : 14),
                      ),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        color: const Color(0xFF1565C0),
                        size: isSmall ? 18 : 22,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
