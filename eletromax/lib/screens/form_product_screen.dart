import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../components/forms/product_basic_info_step.dart';
import '../components/forms/product_category_step.dart';
import '../components/forms/product_details_step.dart';
import '../components/forms/product_step_indicator.dart';
import '../config/api_config.dart';

class FormProductScreen extends StatefulWidget {
  final Map? product;

  const FormProductScreen({super.key, this.product});

  @override
  State<FormProductScreen> createState() => _FormProductScreenState();
}

class _FormProductScreenState extends State<FormProductScreen> {
  final _form = GlobalKey<FormState>();

  int currentStep = 0;

  final Map<String, dynamic> _data = {};
  String? _selectedCategory;

  final List<String> categories = [
    "Televisão",
    "Refrigeração",
    "Lavanderia",
    "Climatização",
    "Cozinha",
    "Limpeza",
  ];

  static const primaryBlue = Color(0xFF0D47A1);
  static const accentBlue = Color(0xFF42A5F5);

  late final TextEditingController nameController;
  late final TextEditingController priceController;
  late final TextEditingController brandController;
  late final TextEditingController descriptionController;
  late final TextEditingController imageController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.product?['name']);

    priceController = TextEditingController(
      text: widget.product?['price']?.toString(),
    );

    brandController = TextEditingController(text: widget.product?['brand']);

    descriptionController = TextEditingController(
      text: widget.product?['description'],
    );

    imageController = TextEditingController(text: widget.product?['image_url']);

    _data['category'] = widget.product?['category'];
    _selectedCategory = widget.product?['category'];
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    brandController.dispose();
    descriptionController.dispose();
    imageController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;

    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecione uma categoria antes de salvar.'),
          backgroundColor: Color(0xFFE53935),
        ),
      );
      return;
    }

    _data['name'] = nameController.text;
    _data['price'] =
        double.tryParse(priceController.text.replaceAll(',', '.')) ?? 0;
    _data['brand'] = brandController.text;
    _data['description'] = descriptionController.text;
    _data['image_url'] = imageController.text;
    _data['category'] = _selectedCategory;
    _data['in_stock'] = true;

    try {
      final http.Response response;
      if (widget.product == null) {
        response = await http.post(
          Uri.parse('$baseUrl/products'),
          headers: {"Content-Type": "application/json"},
          body: json.encode(_data),
        );
      } else {
        response = await http.put(
          Uri.parse('$baseUrl/products/${widget.product!['id']}'),
          headers: {"Content-Type": "application/json"},
          body: json.encode(_data),
        );
      }

      if (!mounted) return;

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.product == null
                  ? 'Produto criado com sucesso!'
                  : 'Produto atualizado com sucesso!',
            ),
            backgroundColor: const Color(0xFF1565C0),
          ),
        );
        Navigator.pop(context, true); // retorna true = houve mudança
      } else {
        final body = json.decode(response.body);
        final detail = body['detail'] ?? 'Erro desconhecido';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ${response.statusCode}: $detail'),
            backgroundColor: const Color(0xFFE53935),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Sem conexão com a API: $e'),
          backgroundColor: const Color(0xFFE53935),
        ),
      );
    }
  }

  void nextStep() {
    if (currentStep < 2) {
      setState(() {
        currentStep++;
      });
    } else {
      _save();
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      setState(() {
        currentStep--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: Form(
          key: _form,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.arrow_back_ios_new),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                ProductStepIndicator(
                  currentStep: currentStep,
                  activeColor: primaryBlue,
                  activeAccentColor: accentBlue,
                ),

                const SizedBox(height: 38),

                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 350),
                    child: _buildStep(),
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [accentBlue, primaryBlue],
                      ),
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: [
                        BoxShadow(
                          color: primaryBlue.withOpacity(0.24),
                          blurRadius: 22,
                          spreadRadius: -8,
                          offset: const Offset(0, 14),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: nextStep,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: Text(
                        currentStep == 2 ? "Salvar Produto" : "Continuar",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ),
                  ),
                ),

                if (currentStep > 0) ...[
                  const SizedBox(height: 14),

                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: accentBlue.withOpacity(0.16)),
                        boxShadow: [
                          BoxShadow(
                            color: primaryBlue.withOpacity(0.06),
                            blurRadius: 16,
                            spreadRadius: -8,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: previousStep,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          elevation: 0,
                          foregroundColor: primaryBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: const Text(
                          "Voltar",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStep() {
    switch (currentStep) {
      case 0:
        return ProductBasicInfoStep(
          nameController: nameController,
          priceController: priceController,
          brandController: brandController,
        );

      case 1:
        return ProductCategoryStep(
          categories: categories,
          selectedCategory: _selectedCategory,
          onCategorySelected: (category) {
            setState(() {
              _selectedCategory = category;
              _data['category'] = category;
            });
          },
          primaryBlue: primaryBlue,
          accentBlue: accentBlue,
        );

      case 2:
        return ProductDetailsStep(
          descriptionController: descriptionController,
          imageController: imageController,
        );

      default:
        return const SizedBox();
    }
  }
}
