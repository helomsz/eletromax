import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eletromax/main.dart';
import 'package:eletromax/screens/onboarding_screen.dart';
import 'package:eletromax/screens/splash_screen.dart';

void main() {
  testWidgets('app inicia exibindo a splash screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EletroMaxApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(SplashScreen), findsOneWidget);
  });

  testWidgets('app navega da splash para onboarding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EletroMaxApp());

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsOneWidget);
  });
}
