import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  final List<Color> _colors = const [
    Colors.blue,
    Colors.orange,
    Colors.green,
    Colors.purple,
    Colors.red,
    Colors.teal,
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final categoryTotals = provider.categoryTotals;

    return Scaffold(
      appBar: AppBar(title: const Text('Spending Summary')),
      body: categoryTotals.isEmpty
          ? const Center(child: Text('No data yet. Add some expenses first.'))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'This Month: ₹${provider.monthlyTotal.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 250,
              child: PieChart(
                PieChartData(
                  sections: categoryTotals.entries.map((entry) {
                    final index = categoryTotals.keys.toList().indexOf(entry.key);
                    return PieChartSectionData(
                      value: entry.value,
                      title: '${entry.key}\n₹${entry.value.toStringAsFixed(0)}',
                      color: _colors[index % _colors.length],
                      radius: 90,
                      titleStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: categoryTotals.entries.map((entry) {
                  final index = categoryTotals.keys.toList().indexOf(entry.key);
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: _colors[index % _colors.length],
                    ),
                    title: Text(entry.key),
                    trailing: Text('₹${entry.value.toStringAsFixed(2)}'),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}