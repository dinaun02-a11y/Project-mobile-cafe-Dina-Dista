import 'package:flutter/material.dart';
import '../models/menu_item.dart';

class CartProvider extends ChangeNotifier {
  final List<MenuItemModel> _items = [];

  List<MenuItemModel> get items => List.unmodifiable(_items);

  // Tambah item ke keranjang
  void add(MenuItemModel item) {
    // Jika item sudah ada → tambahkan quantity
    final index = _items.indexWhere((e) => e.id == item.id);
    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  // Hapus 1 item dari keranjang
  void decrease(MenuItemModel item) {
    final index = _items.indexWhere((e) => e.id == item.id);
    if (index != -1) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
    }
    notifyListeners();
  }

  // Tambahkan quantity (+1)
  void increase(MenuItemModel item) {
    final index = _items.indexWhere((e) => e.id == item.id);
    if (index != -1) {
      _items[index].quantity++;
    }
    notifyListeners();
  }

  // Hapus item langsung
  void remove(MenuItemModel item) {
    _items.removeWhere((e) => e.id == item.id);
    notifyListeners();
  }

  // Hitung total harga berdasarkan quantity
  int get total {
    int t = 0;
    for (var i in _items) {
      t += i.price * i.quantity;
    }
    return t;
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
