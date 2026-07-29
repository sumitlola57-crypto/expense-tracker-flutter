import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/budget_provider.dart';
import '../utils/category_style.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});

  final List<String> _categories = const ['Food', 'Travel', 'Bills', 'Shopping'];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BudgetProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Monthly Budgets')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final currentBudget = provider.budgetFor(category);
          final color = CategoryStyle.colorFor(category);
          final icon = CategoryStyle.iconFor(category);

          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: color.withOpacity(0.15),
                child: Icon(icon, color: color),
              ),
              title: Text(category, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(
                currentBudget > 0
                    ? 'Budget: ₹${currentBudget.toStringAsFixed(0)}'
                    : 'No budget set',
              ),
              trailing: TextButton(
                onPressed: () => _showBudgetDialog(context, category, currentBudget),
                child: Text(currentBudget > 0 ? 'Edit' : 'Set'),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showBudgetDialog(BuildContext context, String category, double current) {
    final controller = TextEditingController(
      text: current > 0 ? current.toStringAsFixed(0) : '',
    );

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('$category Budget'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          autofocus: true,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.currency_rupee),
            labelText: 'Monthly limit',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final value = double.tryParse(controller.text);
              if (value != null && value > 0) {
                ctx.read<BudgetProvider>().setBudget(category, value);
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}