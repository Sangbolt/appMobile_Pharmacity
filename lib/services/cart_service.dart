import 'package:flutter/foundation.dart';
import '../models/cart_models.dart';
import '../models/product_models.dart';

class CartService {
  CartService._internal();
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;

  // danh sách item & notifier để UI lắng nghe
  final ValueNotifier<List<CartItem>> itemsNotifier =
  ValueNotifier<List<CartItem>>([]);

  List<CartItem> get items => List.unmodifiable(itemsNotifier.value);

  void _update(List<CartItem> newItems) {
    itemsNotifier.value = newItems;
  }

  void addProduct(Product p, {int quantity = 1}) {
    final list = List<CartItem>.from(itemsNotifier.value);
    final index = list.indexWhere((e) => e.product.mathuoc == p.mathuoc);
    if (index >= 0) {
      list[index].quantity += quantity;
    } else {
      list.add(CartItem(product: p, quantity: quantity));
    }
    _update(list);
  }

  void changeQuantity(Product p, int delta) {
    final list = List<CartItem>.from(itemsNotifier.value);
    final index = list.indexWhere((e) => e.product.mathuoc == p.mathuoc);
    if (index < 0) return;
    list[index].quantity += delta;
    if (list[index].quantity <= 0) {
      list.removeAt(index);
    }
    _update(list);
  }

  void removeProduct(Product p) {
    final list = List<CartItem>.from(itemsNotifier.value)
      ..removeWhere((e) => e.product.mathuoc == p.mathuoc);
    _update(list);
  }

  void clear() {
    _update([]);
  }

  int get totalItems =>
      itemsNotifier.value.fold(0, (sum, e) => sum + e.quantity);

  double get subtotal =>
      itemsNotifier.value.fold(0, (sum, e) => sum + e.totalPrice);
}
