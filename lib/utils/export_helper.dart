import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/expense.dart';

class ExportHelper {
  static Future<void> exportToCsv(List<Expense> expenses) async {
    final buffer = StringBuffer();
    buffer.writeln('Title,Amount,Category,Date');

    for (final e in expenses) {
      final safeTitle = e.title.replaceAll(',', ' ');
      final dateStr = '${e.date.year}-${e.date.month.toString().padLeft(2, '0')}-${e.date.day.toString().padLeft(2, '0')}';
      buffer.writeln('$safeTitle,${e.amount},${e.category},$dateStr');
    }

    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/expense_tracker_export.csv');
    await file.writeAsString(buffer.toString());

    await Share.shareXFiles(
      [XFile(file.path)],
      text: 'My Expense Tracker data export',
    );
  }
}