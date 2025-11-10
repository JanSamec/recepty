import 'package:flutter/material.dart';
import '../models/ingredient.dart';

class ShoppingListProvider extends ChangeNotifier {
  final List<Ingredient> _items = [];

  List<Ingredient> get items => _items;

  void addIngredients(List<Ingredient> ingredients) {
    for (var ing in ingredients) {
      final index = _items.indexWhere((x) => x.name == ing.name && x.unit == ing.unit);
      if (index >= 0) {
        _items[index].amount += ing.amount;
      } else {
        _items.add(Ingredient(name: ing.name, amount: ing.amount, unit: ing.unit));
      }
    }
    notifyListeners();
  }

  void addManual(String name, double amount, String unit) {
    final index = _items.indexWhere((x) => x.name == name && x.unit == unit);
    if (index >= 0) {
      _items[index].amount += amount;
    } else {
      _items.add(Ingredient(name: name, amount: amount, unit: unit));
    }
    notifyListeners();
  }

  void increment(int index) {
    _items[index].amount += 1;
    notifyListeners();
  }

  void decrement(int index) {
    if (_items[index].amount > 0) {
      _items[index].amount -= 1;
      notifyListeners();
    }
  }

  void remove(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
