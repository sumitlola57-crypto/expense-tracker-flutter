import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import '../utils/category_style.dart';
import '../utils/export_helper.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';

class DataScreen extends StatelessWidget {
  const DataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final allExpenses = provider.expenses;
    final textColor = Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF2A1B4D);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
        title: Text('Your Data', style: TextStyle(color: textColor)),
      ),
      body: GradientBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: GlassCard(
                      child: Column(
                        children: [
                          Text(
                            '${allExpenses.length} expenses stored locally',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 12),
                          FilledButton.icon(
                            onPressed: allExpenses.isEmpty
                                ? null
                                : () => ExportHelper.exportToCsv(allExpenses),
                            icon: const Icon(Icons.download),
                            label: const Text('Export as CSV'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: allExpenses.isEmpty
                        ? Center(
                      child: Text(
                        'No data to show yet.',
                        style: TextStyle(color: textColor.withOpacity(0.7)),
                      ),
                    )
                        : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: allExpenses.length,
                      itemBuilder: (context, index) {
                        final e = allExpenses[index];
                        final color = CategoryStyle.colorFor(e.category);
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: GlassCard(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            child: ListTile(
                              dense: true,
                              leading: Icon(CategoryStyle.iconFor(e.category), color: color, size: 20),
                              title: Text(
                                e.title,
                                style: TextStyle(color: textColor, fontSize: 14),
                              ),
                              subtitle: Text(
                                'id: ${e.id}  •  ${e.date.toIso8601String().split("T").first}',
                                style: TextStyle(color: textColor.withOpacity(0.6), fontSize: 11),
                              ),
                              trailing: Text(
                                '₹${e.amount.toStringAsFixed(2)}',
                                style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}