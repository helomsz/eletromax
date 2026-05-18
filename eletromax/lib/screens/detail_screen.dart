import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../components/detail/detail_bottom_action.dart';
import '../components/detail/detail_info_sheet.dart';
import '../components/detail/detail_top_bar.dart';
import '../components/dialogs/app_decision_dialog.dart';
import '../components/dialogs/app_status_dialog.dart';
import '../config/app_routes.dart';
import '../config/api_config.dart';
import '../services/cart_service.dart';

class DetailScreen extends StatelessWidget {
  final Map product;

  const DetailScreen({super.key, required this.product});

  static const primaryBlue = Color(0xFF0D47A1);
  static const mediumBlue = Color(0xFF1565C0);
  static const lightBlue = Color(0xFF1976D2);
  static const accentBlue = Color(0xFF42A5F5);

  Future<void> _addToCart(BuildContext context) async {
    await CartService.addItem(product);

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '${product['name']} adicionado ao carrinho!',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        backgroundColor: mediumBlue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _deleteProduct(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.45),
      builder: (_) => AppDecisionDialog(
        icon: Icons.delete_rounded,
        iconColor: const Color(0xFFE53935),
        gradientColors: [
          const Color(0xFFE53935).withOpacity(0.15),
          const Color(0xFFFF5252).withOpacity(0.08),
        ],
        title: 'Excluir produto?',
        message: 'Tem certeza que deseja remover este produto da sua loja?',
        confirmText: 'Excluir',
        confirmColor: const Color(0xFFE53935),
        confirmIcon: Icons.delete_outline_rounded,
      ),
    );

    if (confirm != true) return;

    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/products/${product['id']}'),
      );

      if (!context.mounted) return;

      if (response.statusCode == 200) {
        await showDialog(
          context: context,
          barrierDismissible: false,
          barrierColor: Colors.black.withOpacity(0.45),
          builder: (_) => AppStatusDialog(
            icon: Icons.check_rounded,
            iconColor: mediumBlue,
            gradientColors: [
              accentBlue.withOpacity(0.20),
              mediumBlue.withOpacity(0.10),
            ],
            title: 'Produto excluído!',
            message: '${product['name']} foi removido com sucesso.',
            buttonColor: mediumBlue,
          ),
        );

        if (context.mounted) {
          Navigator.pop(context, true);
        }
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao excluir: ${response.statusCode}'),
          backgroundColor: const Color(0xFFE53935),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Sem conexão com a API: $e'),
          backgroundColor: const Color(0xFFE53935),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenHeight = constraints.maxHeight;
          final imageHeight = (screenHeight * 0.46).clamp(340.0, 430.0);
          final desiredOverlap = (screenHeight * 0.07).clamp(44.0, 72.0);
          final initialChildSize =
              ((screenHeight - (imageHeight - desiredOverlap)) / screenHeight)
                  .clamp(0.62, 0.72);

          return Stack(
            children: [
              SizedBox(
                height: imageHeight,
                width: double.infinity,
                child: Image.network(
                  product['image_url'] ?? '',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey.shade200,
                    child: const Icon(
                      Icons.broken_image,
                      size: 80,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              Container(
                height: imageHeight,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.2),
                      Colors.black.withOpacity(0.55),
                    ],
                  ),
                ),
              ),
              DetailTopBar(
                onBack: () => Navigator.pop(context),
                onEdit: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.formProduct,
                    arguments: product,
                  );
                },
                onDelete: () => _deleteProduct(context),
              ),
              DraggableScrollableSheet(
                initialChildSize: initialChildSize,
                minChildSize: initialChildSize,
                maxChildSize: 0.9,
                builder: (_, controller) {
                  return DetailInfoSheet(
                    product: product,
                    controller: controller,
                    primaryBlue: primaryBlue,
                    lightBlue: lightBlue,
                    accentBlue: accentBlue,
                  );
                },
              ),
              DetailBottomAction(
                accentBlue: accentBlue,
                mediumBlue: mediumBlue,
                onPressed: () => _addToCart(context),
              ),
            ],
          );
        },
      ),
    );
  }
}
