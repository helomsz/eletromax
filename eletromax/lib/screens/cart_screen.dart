import 'package:flutter/material.dart';

import '../components/cart/cart_empty_state.dart';
import '../components/cart/cart_item_card.dart';
import '../components/cart/cart_summary_card.dart';
import '../components/dialogs/app_decision_dialog.dart';
import '../components/dialogs/app_status_dialog.dart';
import '../config/app_routes.dart';
import '../services/cart_service.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Map<String, dynamic>> items = [];
  bool isLoading = true;

  static const primaryBlue = Color(0xFF1565C0);
  static const lightBlue = Color(0xFF42A5F5);

  double get _total => items.fold(
    0,
    (sum, item) =>
        sum + ((item['price'] as num) * ((item['quantity'] ?? 1) as int)),
  );

  int get _itemCount =>
      items.fold<int>(0, (sum, item) => sum + ((item['quantity'] ?? 1) as int));

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _load();
  }

  Future<void> _load() async {
    final data = await CartService.getItems();

    if (!mounted) return;

    setState(() {
      items = data;
      isLoading = false;
    });
  }

  Future<void> _updateQuantity(int productId, int quantity) async {
    await CartService.updateQuantity(productId, quantity);
    await _load();
  }

  Future<void> _clear() async {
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
        title: 'Limpar carrinho?',
        message: 'Todos os produtos serão removidos do seu carrinho.',
        confirmText: 'Limpar',
        confirmColor: const Color(0xFFE53935),
        confirmIcon: Icons.delete_outline_rounded,
      ),
    );

    if (confirm != true) return;

    await CartService.clear();
    await _load();

    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.45),
      builder: (_) => AppStatusDialog(
        icon: Icons.check_rounded,
        iconColor: primaryBlue,
        gradientColors: [
          lightBlue.withOpacity(0.20),
          primaryBlue.withOpacity(0.10),
        ],
        title: 'Carrinho limpo!',
        message: 'Todos os itens foram removidos com sucesso.',
        buttonColor: primaryBlue,
      ),
    );
  }

  Future<void> _checkout() async {
    await CartService.clear();
    await _load();

    if (!mounted) return;

    Navigator.pushNamed(context, AppRoutes.purchaseSuccess);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isCompact = screenWidth <= 375;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF8FBFF), Color(0xFFF4F7FC), Color(0xFFF7F9FD)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              isCompact ? 16 : 20,
              20,
              isCompact ? 16 : 20,
              10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: primaryBlue.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: const Text(
                            'Carrinho',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1565C0),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Meu Carrinho',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Seus produtos adicionados',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    if (items.isNotEmpty)
                      GestureDetector(
                        onTap: _clear,
                        child: Container(
                          width: isCompact ? 48 : 54,
                          height: isCompact ? 48 : 54,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFFFFF7F7), Color(0xFFFFE9E9)],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFFFFD7D7)),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                  0xFFE53935,
                                ).withOpacity(0.10),
                                blurRadius: 20,
                                spreadRadius: -8,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.delete_outline_rounded,
                            color: Color(0xFFE53935),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 28),
                Expanded(
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : items.isEmpty
                      ? const CartEmptyState(
                          primaryBlue: primaryBlue,
                          lightBlue: lightBlue,
                        )
                      : ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          itemCount: items.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 18),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            final quantity = (item['quantity'] ?? 1) as int;
                            final price = (item['price'] as num).toDouble();

                            return CartItemCard(
                              item: item,
                              quantity: quantity,
                              price: price,
                              onDecrease: () => _updateQuantity(
                                item['id'] as int,
                                quantity - 1,
                              ),
                              onIncrease: () => _updateQuantity(
                                item['id'] as int,
                                quantity + 1,
                              ),
                            );
                          },
                        ),
                ),
                if (items.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  CartSummaryCard(
                    itemCount: _itemCount,
                    total: _total,
                    onCheckout: _checkout,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
