import 'package:flutter/material.dart';

import '../components/onboarding/onboarding_actions.dart';
import '../components/onboarding/onboarding_card.dart';
import '../components/onboarding/onboarding_page_indicator.dart';
import '../config/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();

  int paginaAtual = 0;

  final List<Map<String, String>> telas = [
    {
      "imagem": "assets/images/geladeira.png",
      "titulo": "Os melhores eletros para sua casa",
      "descricao": "Encontre geladeiras, micro-ondas e produtos incríveis.",
    },
    {
      "imagem": "assets/images/aspirador.png",
      "titulo": "Tecnologia e praticidade no seu dia",
      "descricao": "Produtos modernos com qualidade e eficiência.",
    },
    {
      "imagem": "assets/images/alexa.png",
      "titulo": "Tudo o que sua casa precisa",
      "descricao": "Compre com segurança e receba no conforto da sua casa.",
    },
  ];

  void proximaPagina() {
    if (paginaAtual < telas.length - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  void paginaAnterior() {
    if (paginaAtual == 0) return;

    controller.previousPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(),
              Expanded(
                flex: 9,
                child: PageView.builder(
                  controller: controller,
                  onPageChanged: (index) {
                    setState(() {
                      paginaAtual = index;
                    });
                  },
                  itemCount: telas.length,
                  itemBuilder: (context, index) {
                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      child: OnboardingCard(
                        key: ValueKey(index),
                        image: telas[index]["imagem"]!,
                        title: telas[index]["titulo"]!,
                        description: telas[index]["descricao"]!,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              OnboardingPageIndicator(
                length: telas.length,
                currentIndex: paginaAtual,
              ),

              const SizedBox(height: 24),

              OnboardingActions(
                canGoBack: paginaAtual > 0,
                onBack: paginaAtual > 0 ? paginaAnterior : null,
                onNext: proximaPagina,
                isLast: paginaAtual == telas.length - 1,
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
