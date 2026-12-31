import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:study_library/core/utils/file_download_helper.dart';
import 'package:study_library/models/expense_model.dart';
import 'package:study_library/models/receipt_model.dart';

/// Generates a single combined Monthly GST / CA Export CSV packet
/// strictly from already-loaded in-memory lists (0 extra Firestore reads).
class CaExportService {
  CaExportService._();

  static String buildMonthlyCsv({
    required DateTime month,
    required List<ReceiptModel> receipts,
    required List<ExpenseModel> expenses,
  }) {
    final buf = StringBuffer();
    buf.writeln(
      'EntryType,Date,RefNumber,CategoryOrMethod,Amount,TaxableAmount,CGST,SGST,Status,Notes',
    );

    String esc(String? v) {
      final cleaned = (v ?? '').replaceAll('"', '""').replaceAll('\n', ' ').trim();
      return '"$cleaned"';
    }

    for (final r in receipts) {
      final d = r.createdAt;
      if (d == null || d.year != month.year || d.month != month.month) continue;
      buf.writeln([
        'CR_RECEIPT',
        DateFormat('yyyy-MM-dd').format(d),
        esc(r.receiptNumber),
        esc(r.paymentMethod),
        r.amount.toStringAsFixed(2),
        (r.taxableAmount ?? r.amount).toStringAsFixed(2),
        (r.cgstAmount ?? 0).toStringAsFixed(2),
        (r.sgstAmount ?? 0).toStringAsFixed(2),
        esc(r.status.name),
        esc(r.customFields['notes']?.toString()),
      ].join(','));
    }

    for (final e in expenses) {
      if (e.isDeleted || e.date.year != month.year || e.date.month != month.month) {
        continue;
      }
      buf.writeln([
        'DR_EXPENSE',
        DateFormat('yyyy-MM-dd').format(e.date),
        esc(e.id),
        esc(e.category.name),
        e.amount.toStringAsFixed(2),
        e.amount.toStringAsFixed(2),
        '0.00',
        '0.00',
        'paid',
        esc(e.title),
      ].join(','));
    }

    return buf.toString();
  }

  static Future<void> downloadMonthlyPacket({
    required DateTime month,
    required List<ReceiptModel> receipts,
    required List<ExpenseModel> expenses,
  }) async {
    final csv = buildMonthlyCsv(
      month: month,
      receipts: receipts,
      expenses: expenses,
    );
    final label = DateFormat('yyyy_MM').format(month);
    await FileDownloadHelper.downloadFile(
      fileName: 'ca_gst_packet_$label.csv',
      bytes: utf8.encode(csv),
      mimeType: 'text/csv',
    );
  }
}
