import 'package:flutter/foundation.dart';

import '../models/phone.dart';

class CartLine {
  final Phone phone;
  int quantity;

  CartLine({required this.phone, required this.quantity});
}

class CartState extends ChangeNotifier {
  final Map<int, CartLine> _lines = {};

  List<CartLine> get lines => _lines.values.toList()
    ..sort((a, b) => a.phone.id.compareTo(b.phone.id));

  int get totalItems =>
      _lines.values.fold<int>(0, (sum, l) => sum + l.quantity);

  num get totalAmount =>
      _lines.values.fold<num>(0, (sum, l) => sum + l.quantity * l.phone.price);

  bool contains(Phone phone) => _lines.containsKey(phone.id);

  void add(Phone phone, {int quantity = 1}) {
    final existing = _lines[phone.id];
    if (existing == null) {
      _lines[phone.id] = CartLine(phone: phone, quantity: quantity);
    } else {
      existing.quantity += quantity;
    }
    notifyListeners();
  }

  void remove(Phone phone) {
    _lines.remove(phone.id);
    notifyListeners();
  }

  void clear() {
    _lines.clear();
    notifyListeners();
  }
}

