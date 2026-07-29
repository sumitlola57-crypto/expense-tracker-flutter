import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/expense.dart';

enum SortOption { dateNewest, dateOldest, amountHigh, amountLow }

class ExpenseProvider extends ChangeNotifier {
  final Box<Expense> _box;
  String _filterCategory = 'All';
  SortOption _sortOption = SortOption.dateNewest;

  ExpenseProvider(this._box);

  String get filterCategory => _filterCategory;
  SortOption get sortOption => _sortOption;

  List<Expense> get expenses {
    final all = _box.values.toList();
    final filtered = _filterCategory == 'All'
        ? all
        : all.where((e) => e.category == _filterCategory).toList();

    switch (_sortOption) {
      case SortOption.dateNewest:
        filtered.sort((a, b) => b.date.compareTo(a.date));
        break;
      case SortOption.dateOldest:
        filtered.sort((a, b) => a.date.compareTo(b.date));
        break;
      case SortOption.amountHigh:
        filtered.sort((a, b) => b.amount.compareTo(a.amount));
        break;
      case SortOption.amountLow:
        filtered.sort((a, b) => a.amount.compareTo(b.amount));
        break;
    }

    return filtered;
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

  void updateExpense(Expense expense) {
    _box.put(expense.id, expense);
    notifyListeners();
  }

  void setFilter(String category) {
    _filterCategory = category;
    notifyListeners();
  }

  void setSortOption(SortOption option) {
    _sortOption = option;
    notifyListeners();
  }
}