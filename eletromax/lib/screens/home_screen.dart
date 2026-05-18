import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../components/home/home_bottom_navigation_bar.dart';
import '../components/home/home_content.dart';
import '../components/home/home_error_state.dart';
import '../config/app_routes.dart';
import '../config/api_config.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List products = [];
  List promotions = [];
  int currentIndex = 0;
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });
    try {
      const headers = {
        'Cache-Control': 'no-cache, no-store, must-revalidate',
        'Pragma': 'no-cache',
      };
      final productsResponse = await http.get(
        Uri.parse('$baseUrl/products'),
        headers: headers,
      );
      final promotionsResponse = await http.get(
        Uri.parse('$baseUrl/promotions'),
        headers: headers,
      );
      if (productsResponse.statusCode == 200) {
        setState(() {
          products = json.decode(productsResponse.body);
          promotions = promotionsResponse.statusCode == 200
              ? json.decode(promotionsResponse.body)
              : [];
        });
      } else {
        setState(() => errorMessage = 'Erro ${productsResponse.statusCode}');
      }
    } catch (e) {
      setState(() => errorMessage = 'Sem conexão com a API.\n$baseUrl');
    } finally {
      setState(() => isLoading = false);
    }
  }

  Widget _buildHomeBody() {
    if (isLoading && products.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return HomeErrorState(message: errorMessage!, onRetry: fetchData);
    }

    return HomeContent(
      products: products,
      promotions: promotions,
      onRefresh: fetchData,
      onCartTap: () => setState(() => currentIndex = 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[_buildHomeBody(), const CartScreen()];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(child: pages[currentIndex]),
      bottomNavigationBar: HomeBottomNavigationBar(
        currentIndex: currentIndex,
        onDestinationSelected: (index) => setState(() => currentIndex = index),
        onAddPressed: () {
          Navigator.pushNamed(
            context,
            AppRoutes.formProduct,
          ).then((_) => fetchData());
        },
      ),
    );
  }
}
