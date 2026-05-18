import 'package:flutter/material.dart';

import 'product_form_field.dart';

class ProductBasicInfoStep extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController priceController;
  final TextEditingController brandController;

  const ProductBasicInfoStep({
    super.key,
    required this.nameController,
    required this.priceController,
    required this.brandController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey(1),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Informações básicas',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Preencha as principais informações do produto.',
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 16,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 34),
        ProductFormField(
          controller: nameController,
          label: 'Nome do produto',
          icon: Icons.shopping_bag_outlined,
        ),
        const SizedBox(height: 20),
        ProductFormField(
          controller: priceController,
          label: 'Preço (ex: 299.90)',
          icon: Icons.attach_money,
          keyboard: const TextInputType.numberWithOptions(decimal: true),
          extraValidator: (value) {
            final parsed = double.tryParse(value!.replaceAll(',', '.'));
            if (parsed == null || parsed <= 0) {
              return 'Informe um preço válido maior que zero';
            }
            return null;
          },
        ),
        const SizedBox(height: 20),
        ProductFormField(
          controller: brandController,
          label: 'Marca',
          icon: Icons.workspace_premium_outlined,
        ),
      ],
    );
  }
}
