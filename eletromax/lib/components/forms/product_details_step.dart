import 'package:flutter/material.dart';

import 'product_form_field.dart';

class ProductDetailsStep extends StatelessWidget {
  final TextEditingController descriptionController;
  final TextEditingController imageController;

  const ProductDetailsStep({
    super.key,
    required this.descriptionController,
    required this.imageController,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      key: const ValueKey(3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detalhes finais',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Adicione descrição e imagem do produto.',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 16,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 34),
          ProductFormField(
            controller: descriptionController,
            label: 'Descrição',
            maxLines: 5,
            icon: Icons.description_outlined,
          ),
          const SizedBox(height: 20),
          ProductFormField(
            controller: imageController,
            label: 'URL da imagem',
            icon: Icons.image_outlined,
          ),
          const SizedBox(height: 30),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: imageController,
            builder: (_, value, __) {
              if (value.text.isEmpty) {
                return const SizedBox.shrink();
              }

              return Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 18,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Image.network(
                    value.text,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFFF1F5F9),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.grey,
                        size: 48,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
