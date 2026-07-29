import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ThemeProvider extends ChangeNotifier {
  final Box _settingsBox;
  static const _key = 'isDarkMode';

  ThemeProvider(this._settingsBox);

  bool get isDarkMode => _settingsBox.get(_key, defaultValue: false);

  ThemeMode get themeMode => isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    _settingsBox.put(_key, !isDarkMode);
    notifyListeners();
  }
}