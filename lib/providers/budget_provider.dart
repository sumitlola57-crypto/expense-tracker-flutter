import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class BudgetProvider extends ChangeNotifier {
  final Box _settingsBox;
  static const _key = 'categoryBudgets';

  BudgetProvider(this._settingsBox);

  Map<String, double> get budgets {
    final raw = _settingsBox.get(_key, defaultValue: <dynamic, dynamic>{});
    return Map<String, double>.from(
      raw.map((key, value) => MapEntry(key.toString(), (value as num).toDouble())),
    );
  }

  double budgetFor(String category) => budgets[category] ?? 0;

  void setBudget(String category, double amount) {
    final current = budgets;
    current[category] = amount;
    _settingsBox.put(_key, current);
    notifyListeners();
  }

  void removeBudget(String category) {
    final current = budgets;
    current.remove(category);
    _settingsBox.put(_key, current);
    notifyListeners();
  }
}