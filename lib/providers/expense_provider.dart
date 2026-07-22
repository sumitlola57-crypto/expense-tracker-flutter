import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  final Box<Expense> _box;
  String _filterCategory = 'All';

  ExpenseProvider(this._box);

  String get filterCategory => _filterCategory;

  List<Expense> get expenses {
    final all = _box.values.toList();
    if (_filterCategory == 'All') {
      return all;
    }
    return all.where((e) => e.category == _filterCategory).toList();
  }

  double get monthlyTotal {
    final now = DateTime.now();
    return _box.values
        .where((e) => e.date.month == now.month && e.date.year == now.year)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  Map<String, double> get categoryTotals {
    final Map<String, double> totals = {};
    for (var e in _box.values) {
      totals[e.category] = (totals[e.category] ?? 0) + e.amount;
    }
    return totals;
  }

  void addExpense(Expense expense) {
    _box.put(expense.id, expense);
    notifyListeners();
  }

  void deleteExpense(String id) {
    _box.delete(id);
    notifyListeners();
  }

  void setFilter(String category) {
    _filterCategory = category;
    notifyListeners();
  }
}