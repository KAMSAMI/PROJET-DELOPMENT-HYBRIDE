// lib/services/cart_service.dart
import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartService extends ChangeNotifier {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final List<Product> _items = [];
  final int _deliveryFee = 500;

  List<Product> get items => List.unmodifiable(_items);
  int get itemCount => _items.length;
  int get totalItems => _items.fold(0, (sum, item) => sum + item.quantity);
  int get deliveryFee => _deliveryFee;

  int get subtotal => _items.fold(0, (sum, item) => sum + item.totalPrice);

  int get total => subtotal + (items.isEmpty ? 0 : _deliveryFee);

  bool isInCart(String itemName) {
    return _items.any((item) => item.name == itemName);
  }

  int getQuantity(String itemName) {
    final item = _items.firstWhere(
      (item) => item.name == itemName,
      orElse: () => Product(id: 0, name: '', price: 0, image: '', category: ''),
    );
    return item.id != 0 ? item.quantity : 0;
  }

  void addItem(Map<String, dynamic> item, {int quantity = 1}) {
    final existingIndex = _items.indexWhere((i) => i.name == item['name']);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      final product = Product.fromItem(item);
      product.quantity = quantity;
      _items.add(product);
    }

    notifyListeners();
  }

  void updateQuantity(int itemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(itemId);
      return;
    }

    final index = _items.indexWhere((item) => item.id == itemId);
    if (index >= 0) {
      _items[index].quantity = newQuantity;
      notifyListeners();
    }
  }

  void removeItem(int itemId) {
    _items.removeWhere((item) => item.id == itemId);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  Future<bool> placeOrder() async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      clearCart();
      return true;
    } catch (e) {
      debugPrint('Erreur lors de la commande: $e');
      return false;
    }
  }
}