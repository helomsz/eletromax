import 'package:flutter/material.dart';

import '../screens/detail_screen.dart';
import '../screens/form_product_screen.dart';
import '../screens/home_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/purchase_success_screen.dart';
import '../screens/splash_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const detail = '/detail';
  static const formProduct = '/form-product';
  static const purchaseSuccess = '/purchase-success';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
      case onboarding:
        return MaterialPageRoute(
          builder: (_) => const OnboardingScreen(),
          settings: settings,
        );
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
      case detail:
        final product = settings.arguments as Map;
        return MaterialPageRoute(
          builder: (_) => DetailScreen(product: product),
          settings: settings,
        );
      case formProduct:
        final product = settings.arguments as Map?;
        return MaterialPageRoute(
          builder: (_) => FormProductScreen(product: product),
          settings: settings,
        );
      case purchaseSuccess:
        return MaterialPageRoute(
          builder: (_) => const PurchaseSuccessScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
    }
  }
}
