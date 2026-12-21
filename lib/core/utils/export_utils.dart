import 'dart:convert';
import 'package:study_library/core/utils/file_download_helper.dart';

/// Cross-platform (Android APK + Web) CSV & JSON export helper with Excel-safe
/// UTF-8 BOM (`0xEF 0xBB 0xBF`) so currency symbols (`₹`) render cleanly.
class ExportUtils {
  /// Exports a list of maps to a UTF-8 BOM CSV file via [FileDownloadHelper].
  static Future<void> exportToCsv(
    List<Map<String, dynamic>> data,
    String filename,
  ) async {
    if (data.isEmpty) {
      throw Exception('There is no data to export.');
    }

    final headers = data.first.keys.toList();
    final buffer = StringBuffer();

    buffer.writeln(headers.map(_escapeCsv).join(','));
    for (final item in data) {
      final row =
          headers.map((header) => _escapeCsv(item[header]?.toString() ?? '')).join(',');
      buffer.writeln(row);
    }

    final bytes = <int>[0xEF, 0xBB, 0xBF, ...utf8.encode(buffer.toString())];
    final safeName = filename.endsWith('.csv') ? filename : '$filename.csv';
    await FileDownloadHelper.downloadFile(
      fileName: safeName,
      bytes: bytes,
      mimeType: 'text/csv',
    );
  }

  /// Exports a map to a formatted JSON file via [FileDownloadHelper].
  static Future<void> exportToJson(
    Map<String, dynamic> data,
    String filename,
  ) async {
    final jsonData = const JsonEncoder.withIndent('  ').convert(data);
    final bytes = utf8.encode(jsonData);
    final safeName = filename.endsWith('.json') ? filename : '$filename.json';
    await FileDownloadHelper.downloadFile(
      fileName: safeName,
      bytes: bytes,
      mimeType: 'application/json',
    );
  }

  static String _escapeCsv(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }
}
