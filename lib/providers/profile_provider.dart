import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ProfileProvider extends ChangeNotifier {
  final Box _settingsBox;
  static const _key = 'userName';

  ProfileProvider(this._settingsBox);

  String get userName => _settingsBox.get(_key, defaultValue: '');

  bool get hasName => userName.trim().isNotEmpty;

  void setName(String name) {
    _settingsBox.put(_key, name.trim());
    notifyListeners();
  }
}