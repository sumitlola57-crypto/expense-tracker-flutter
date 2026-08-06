import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'add_expense_screen.dart';
import 'summary_screen.dart';
import '../providers/expense_provider.dart';
import '../utils/category_style.dart';
import '../providers/theme_provider.dart';
import 'budget_screen.dart';
import '../providers/profile_provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';
import 'data_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final expenses = provider.expenses;
    final categories = ['All', 'Food', 'Travel', 'Bills', 'Shopping'];
    final profile = context.watch<ProfileProvider>();
    final textColor = Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF2A1B4D);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!profile.hasName) {
        _showNamePrompt(context);
      }
    });

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Expense Tracker', style: TextStyle(color: textColor)),
        iconTheme: IconThemeData(color: textColor),
        actions: [
          PopupMenuButton<SortOption>(
            tooltip: 'Sort expenses',
            icon: Icon(Icons.sort, size: 24, color: textColor),
            onSelected: (option) {
              provider.setSortOption(option);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: SortOption.dateNewest,
                child: Text('Date: Newest first'),
              ),
              const PopupMenuItem(
                value: SortOption.dateOldest,
                child: Text('Date: Oldest first'),
              ),
              const PopupMenuItem(
                value: SortOption.amountHigh,
                child: Text('Amount: High to low'),
              ),
              const PopupMenuItem(
                value: SortOption.amountLow,
                child: Text('Amount: Low to high'),
              ),
            ],
          ),
          IconButton(
            tooltip: 'Toggle theme',
            icon: Icon(
              context.watch<ThemeProvider>().isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
              size: 24,
              color: textColor,
            ),
            onPressed: () {
              context.read<ThemeProvider>().toggleTheme();
            },
          ),
          IconButton(
            tooltip: 'View & export data',
            icon: Icon(Icons.storage_outlined, size: 24, color: textColor),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DataScreen()),
              );
            },
          ),
          IconButton(
            tooltip: 'Budgets',
            icon: Icon(Icons.account_balance_wallet_outlined, size: 24, color: textColor),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const BudgetScreen()),
              );
            },
          ),
          IconButton(
            tooltip: 'Spending summary',
            icon: Icon(Icons.pie_chart_outline, size: 24, color: textColor),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SummaryScreen()),
              );
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: GradientBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            profile.hasName ? 'Hi, ${profile.userName} 👋' : 'Welcome 👋',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.person_outline, size: 24, color: textColor),
                          onPressed: () => _showNamePrompt(context),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: GlassCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                            'This Month',
                            style: TextStyle(fontSize: 14, color: textColor.withOpacity(0.85)),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '₹${provider.monthlyTotal.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 44,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      children: categories.map((cat) {
                        final isSelected = provider.filterCategory == cat;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: ChoiceChip(
                            label: Text(cat),
                            selected: isSelected,
                            onSelected: (_) => provider.setFilter(cat),
                            backgroundColor: Colors.white.withOpacity(0.25),
                            avatar: cat == 'All'
                                ? null
                                : Icon(
                              CategoryStyle.iconFor(cat),
                              size: 18,
                              color: isSelected
                                  ? Colors.white
                                  : CategoryStyle.colorFor(cat),
                            ),
                            selectedColor: CategoryStyle.colorFor(cat),
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : textColor,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: expenses.isEmpty
                        ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.receipt_long,
                            size: 64,
                            color: textColor.withOpacity(0.4),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No expenses yet.\nTap + to add one.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: textColor.withOpacity(0.7)),
                          ),
                        ],
                      ),
                    )
                        : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: expenses.length,
                      itemBuilder: (context, index) {
                        final expense = expenses[index];
                        final color = CategoryStyle.colorFor(expense.category);
                        final icon = CategoryStyle.iconFor(expense.category);

                        return Dismissible(
                          key: Key(expense.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.85),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(Icons.delete, color: Colors.white),
                          ),
                          confirmDismiss: (direction) async {
                            return await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                title: const Text('Delete Expense?'),
                                content: Text(
                                  'Are you sure you want to delete "${expense.title}"? This cannot be undone.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.of(ctx).pop(false),
                                    child: const Text('Cancel'),
                                  ),
                                  FilledButton(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: Colors.red,
                                    ),
                                    onPressed: () => Navigator.of(ctx).pop(true),
                                    child: const Text('Delete'),
                                  ),
                                ],
                              ),
                            ) ?? false;
                          },
                          onDismissed: (_) {
                            provider.deleteExpense(expense.id);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: GlassCard(
                              padding: EdgeInsets.zero,
                              borderRadius: 20,
                              child: ListTile(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => AddExpenseScreen(existingExpense: expense),
                                    ),
                                  );
                                },
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                leading: CircleAvatar(
                                  backgroundColor: color.withOpacity(0.25),
                                  child: Icon(icon, color: color),
                                ),
                                title: Text(
                                  expense.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontWeight: FontWeight.w600, color: textColor),
                                ),
                                subtitle: Text(
                                  '${expense.category} • ${expense.date.day}/${expense.date.month}/${expense.date.year}',
                                  style: TextStyle(color: textColor.withOpacity(0.75)),
                                ),
                                trailing: Text(
                                  '₹${expense.amount.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: textColor,
                                  ),
                                ),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showNamePrompt(BuildContext context) {
    final controller = TextEditingController(
      text: context.read<ProfileProvider>().userName,
    );

    showDialog(
      context: context,
      barrierDismissible: context.read<ProfileProvider>().hasName,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('What should we call you?'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.person_outline),
            labelText: 'Your name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                ctx.read<ProfileProvider>().setName(controller.text);
                Navigator.pop(ctx);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}