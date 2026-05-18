import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static const _key = 'cart_items';

  // retorna todos os itens do carrinho
  static Future<List<Map<String, dynamic>>> getItems() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw.map((e) => Map<String, dynamic>.from(json.decode(e))).toList();
  }

  // adiciona ou soma na quantidade de um produto
  static Future<void> addItem(Map product) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getItems();

    final index = items.indexWhere((e) => e['id'] == product['id']);
    // em python seria assim:
    // if index >= 0:
    //     items[index]['quantity'] = items[index].get('quantity', 1) + 1
    if (index >= 0) {
      items[index]['quantity'] = (items[index]['quantity'] ?? 1) + 1;
    } else {
      // else:
      //     item = dict(product)
      //     item['quantity'] = 1
      //     items.append(item)
      final item = Map<String, dynamic>.from(product);
      item['quantity'] = 1;
      items.add(item);
    }

    await prefs.setStringList(_key, items.map((e) => json.encode(e)).toList());
  }

  // remove um produto do carrinho
  static Future<void> removeItem(int productId) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getItems();
    items.removeWhere((e) => e['id'] == productId);
    await prefs.setStringList(_key, items.map((e) => json.encode(e)).toList());
  }

  // altera a quantidade de um item (remove se chegar a 0)
  static Future<void> updateQuantity(int productId, int quantity) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getItems();
    if (quantity <= 0) {
      items.removeWhere((e) => e['id'] == productId);
    } else {
      final index = items.indexWhere((e) => e['id'] == productId);
      if (index >= 0) items[index]['quantity'] = quantity;
    }
    await prefs.setStringList(_key, items.map((e) => json.encode(e)).toList());
  }

  // limpa o carrinho
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  // total de itens (somando quantidades)
  static Future<int> itemCount() async {
    final items = await getItems();
    return items.fold<int>(0, (sum, e) => sum + ((e['quantity'] ?? 1) as int));
  }
}
