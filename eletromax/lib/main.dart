import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'config/app_routes.dart';

void main() => runApp(const EletroMaxApp());

class EletroMaxApp extends StatelessWidget {
  const EletroMaxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D47A1)),
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
