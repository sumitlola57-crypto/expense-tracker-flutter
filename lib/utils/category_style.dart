import 'package:flutter/material.dart';

class CategoryStyle {
  static const Map<String, Color> colors = {
    'Food': Color(0xFFFF7043),
    'Travel': Color(0xFF42A5F5),
    'Bills': Color(0xFFAB47BC),
    'Shopping': Color(0xFF66BB6A),
  };

  static const Map<String, IconData> icons = {
    'Food': Icons.restaurant,
    'Travel': Icons.flight,
    'Bills': Icons.receipt_long,
    'Shopping': Icons.shopping_bag,
  };

  static Color colorFor(String category) =>
      colors[category] ?? Colors.grey;

  static IconData iconFor(String category) =>
      icons[category] ?? Icons.category;
}