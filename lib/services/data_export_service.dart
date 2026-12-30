import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/core/utils/file_download_helper.dart';
import 'package:study_library/services/form_config_service.dart';
import 'package:study_library/core/utils/seat_helper.dart';

enum ExportDateRange {
  allTime,
  today,
  thisWeek,
  thisMonth,
  lastMonth,
  custom,
}

extension ExportDateRangeExtension on ExportDateRange {
  String get label {
    switch (this) {
      case ExportDateRange.allTime:
        return 'All Time';
      case ExportDateRange.today:
        return 'Today';
      case ExportDateRange.thisWeek:
        return 'This Week';
      case ExportDateRange.thisMonth:
        return 'This Month';
      case ExportDateRange.lastMonth:
        return 'Last Month';
      case ExportDateRange.custom:
        return 'Custom Range';
    }
  }

  DateTimeRange? getRange([DateTimeRange? customRange]) {
    final now = DateTime.now();
    switch (this) {
      case ExportDateRange.allTime:
        return null;
      case ExportDateRange.today:
        return DateTimeRange(
          start: DateTime(now.year, now.month, now.day),
          end: DateTime(now.year, now.month, now.day, 23, 59, 59, 999),
        );
      case ExportDateRange.thisWeek:
        final monday = now.subtract(Duration(days: now.weekday - 1));
        return DateTimeRange(
          start: DateTime(monday.year, monday.month, monday.day),
          end: DateTime(now.year, now.month, now.day, 23, 59, 59, 999),
        );
      case ExportDateRange.thisMonth:
        return DateTimeRange(
          start: DateTime(now.year, now.month, 1),
          end: DateTime(now.year, now.month, now.day, 23, 59, 59, 999),
        );
      case ExportDateRange.lastMonth:
        final firstDayOfLastMonth = DateTime(now.year, now.month - 1, 1);
        final lastDayOfLastMonth = DateTime(now.year, now.month, 0, 23, 59, 59, 999);
        return DateTimeRange(
          start: firstDayOfLastMonth,
          end: lastDayOfLastMonth,
        );
      case ExportDateRange.custom:
        return customRange;
    }
  }
}

class ExportResult {
  final bool success;
  final int count;
  final String fileName;
  final String? errorMessage;

  const ExportResult({
    required this.success,
    required this.count,
    required this.fileName,
    this.errorMessage,
  });
}

class ReportKpi {
  final String label;
  final String value;
  final String? subtitle;
  final IconData? icon;
  final Color? color;

  const ReportKpi({
    required this.label,
    required this.value,
    this.subtitle,
    this.icon,
    this.color,
  });
}

class ReportPreviewData {
  final String reportKey;
  final String title;
  final String subtitle;
  final String badgeText;
  final List<ReportKpi> kpis;
  final List<String> headers;
  final List<List<String>> rows;
  final int totalCount;
  final List<Map<String, dynamic>>? rowMetadata;

  const ReportPreviewData({
    required this.reportKey,
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.kpis,
    required this.headers,
    required this.rows,
    required this.totalCount,
    this.rowMetadata,
  });
}

class DataExportService {
  final FirebaseFirestore _firestore;

  DataExportService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  DateTime? _parseDate(dynamic val) {
    if (val == null) return null;
    if (val is Timestamp) return val.toDate();
    if (val is DateTime) return val;
    if (val is int) return DateTime.fromMillisecondsSinceEpoch(val);
    if (val is String) {
      try {
        return DateTime.parse(val);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  String _formatDate(dynamic val, {bool includeTime = true}) {
    final dt = _parseDate(val);
    if (dt == null) return '';
    final fmt = includeTime ? DateFormat('yyyy-MM-dd HH:mm') : DateFormat('yyyy-MM-dd');
    return fmt.format(dt);
  }

  String _escapeCsv(dynamic val) {
    if (val == null) return '';
    var str = val.toString().replaceAll('\r', ' ').replaceAll('\n', ' ');
    // Neutralize formula injection risk in spreadsheet tools
    if (str.startsWith('=') || str.startsWith('+') || str.startsWith('-') || str.startsWith('@')) {
      str = "'$str";
    }
    if (str.contains(',') || str.contains('"')) {
      return '"${str.replaceAll('"', '""')}"';
    }
    return str;
  }

  String _generateFileName(String libraryName, String reportType) {
    final libPrefix = libraryName.trim().isNotEmpty
        ? libraryName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '_')
        : 'study_library';
    final dateStr = DateFormat('yyyyMMdd_HHmm').format(DateTime.now());
    return '${libPrefix}_${reportType}_$dateStr.csv';
  }

  bool _isWithinRange(DateTime? date, DateTimeRange? range) {
    if (range == null) return true;
    if (date == null) return false;
    return (date.isAfter(range.start) || date.isAtSameMomentAs(range.start)) &&
        (date.isBefore(range.end) || date.isAtSameMomentAs(range.end));
  }

  Map<String, String> _buildHumanSeatLabelMap(List<Map<String, dynamic>> allSeats) {
    final map = <String, String>{};
    for (final d in allSeats) {
      final id = (d['id'] ?? '').toString();
      if (id.isEmpty) continue;
      final rawLabel = d['label']?.toString();
      map[id] = SeatHelper.formatSeatLabel(seatId: id, rawLabel: rawLabel);
    }
    return map;
  }

  String _formatFallbackSeat(dynamic rawSeatId, Map<String, String> seatLabels) {
    final s = (rawSeatId ?? '').toString().trim();
    if (s.isEmpty) return 'Unassigned';
    return seatLabels[s] ?? SeatHelper.formatSeatLabel(seatId: s);
  }

  /// Fetches all seats across both section subcollections (libraries/{libId}/sections/{secId}/seats)
  /// and direct seats (libraries/{libId}/seats), ensuring 100% comprehensive coverage.
  Future<List<Map<String, dynamic>>> _fetchAllSeats(String libraryId) async {
    final List<Map<String, dynamic>> allSeats = [];
    final Set<String> seenIds = {};

    // 1. Fetch from sections subcollection: libraries/{libraryId}/sections/{sectionId}/seats
    try {
      final sectionsSnap = await _firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('sections')
          .get();

      for (final secDoc in sectionsSnap.docs) {
        final secSeats = await _firestore
            .collection('libraries')
            .doc(libraryId)
            .collection('sections')
            .doc(secDoc.id)
            .collection('seats')
            .get();

        for (final seatDoc in secSeats.docs) {
          if (!seenIds.contains(seatDoc.id)) {
            seenIds.add(seatDoc.id);
            final data = seatDoc.data();
            allSeats.add({
              'id': seatDoc.id,
              ...data,
              'sectionId': data['sectionId'] ?? secDoc.id,
            });
          }
        }
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Error fetching section seats: $e');
    }

    // 2. Fetch from direct library seats (fallback/legacy): libraries/{libraryId}/seats
    try {
      final directSeats = await _firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('seats')
          .get();

      for (final seatDoc in directSeats.docs) {
        if (!seenIds.contains(seatDoc.id)) {
          seenIds.add(seatDoc.id);
          allSeats.add({
            'id': seatDoc.id,
            ...seatDoc.data(),
          });
        }
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Error fetching direct seats: $e');
    }

    // Natural sequential sort: 1, 2, ... 10, 11, 12, A1, A2, B1...
    allSeats.sort(SeatHelper.compareSeatMaps);

    return allSeats;
  }

  // ──────────────────────────────────────────────────────────────────────────
  // 1. STUDENTS DIRECTORY EXPORT
  // ──────────────────────────────────────────────────────────────────────────
  Future<ExportResult> exportStudents({
    required String libraryId,
    required String libraryName,
    String statusFilter = 'all',
    DateTimeRange? dateRange,
  }) async {
    try {
      // 1. Auxiliary maps for seats, sections, and plans
      final allSeats = await _fetchAllSeats(libraryId);
      final seatLabels = _buildHumanSeatLabelMap(allSeats);

      final sectionsSnap = await _firestore.collection('libraries').doc(libraryId).collection('sections').get();
      final sectionNames = {for (var d in sectionsSnap.docs) d.id: d.data()['name'] as String? ?? 'General'};

      final plansSnap = await _firestore.collection('libraries').doc(libraryId).collection('plans').get();
      final planNames = {for (var d in plansSnap.docs) d.id: d.data()['name'] as String? ?? 'Custom Plan'};

      // 2. Fetch students
      final snap = await _firestore.collection('libraries').doc(libraryId).collection('students').get();

      final filteredDocs = snap.docs.where((doc) {
        final d = doc.data();
        if (statusFilter != 'all') {
          final status = (d['membershipStatus'] as String?)?.toLowerCase() ?? '';
          if (status != statusFilter.toLowerCase()) return false;
        }
        if (dateRange != null) {
          final created = _parseDate(d['createdAt']);
          if (!_isWithinRange(created, dateRange)) return false;
        }
        return true;
      }).toList();

      // Fetch form configuration via unified normalizer (supports both builtin:false+id and legacy isCustom+key)
      List<Map<String, dynamic>> configuredFields = List<Map<String, dynamic>>.from(FormConfigService.defaultBuiltinFields);
      List<Map<String, dynamic>> customFieldConfigs = [];
      try {
        configuredFields = await FormConfigService.fetchFormConfig(libraryId);
        customFieldConfigs = FormConfigService.getExportCustomFields(configuredFields);
      } catch (_) {}

      // Fallback: Scan student docs for any unconfigured customKeys
      final dynamicKeys = <String>{};
      final configuredCustomIds = customFieldConfigs
          .map((f) => (f['id'] ?? f['key'] ?? '').toString())
          .where((id) => id.isNotEmpty)
          .toSet();
      for (final doc in filteredDocs) {
        final cf = doc.data()['customFields'] as Map<String, dynamic>?;
        if (cf != null) {
          for (final k in cf.keys) {
            if (!FormConfigService.isInternalKey(k) && !configuredCustomIds.contains(k)) {
              dynamicKeys.add(k);
            }
          }
        }
      }
      for (final orphanKey in dynamicKeys) {
        customFieldConfigs.add({
          'id': orphanKey,
          'key': orphanKey,
          'label': FormConfigService.formatFieldKey(orphanKey),
        });
      }

      String headerLabel(String id, String fallback) =>
          FormConfigService.getFieldLabel(configuredFields, id, fallback);
      bool exportVisible(String id) =>
          FormConfigService.isFieldVisibleOnSurface(configuredFields, id, export: true);

      final columns = <({String header, dynamic Function(Map<String, dynamic> d, Map<String, dynamic> customMap) value})>[
        (header: 'Membership ID', value: (d, _) => d['membershipNumber'] ?? ''),
        if (exportVisible('name'))
          (header: headerLabel('name', 'Student Name'), value: (d, _) => d['name'] ?? ''),
        if (exportVisible('phone'))
          (header: headerLabel('phone', 'Phone Number'), value: (d, _) => d['phone'] ?? ''),
        if (exportVisible('email'))
          (header: headerLabel('email', 'Email Address'), value: (d, _) => d['email'] ?? ''),
        if (exportVisible('gender'))
          (header: headerLabel('gender', 'Gender'), value: (d, _) => d['gender'] ?? ''),
        (header: 'Membership Status', value: (d, _) => d['membershipStatus'] ?? ''),
        (header: 'Assigned Seat', value: (d, _) => _formatFallbackSeat(d['seatId'], seatLabels)),
        (header: 'Hall / Section', value: (d, _) => sectionNames[d['sectionId']] ?? 'General'),
        (header: 'Current Plan', value: (d, _) => planNames[d['planId']] ?? d['customPlanName'] ?? 'Custom / Archived Plan'),
        (header: 'Plan Start Date', value: (d, _) => _formatDate(d['planStartDate'], includeTime: false)),
        (header: 'Plan End Date', value: (d, _) => _formatDate(d['planEndDate'], includeTime: false)),
        (header: 'Grace End Date', value: (d, _) => _formatDate(d['graceEndDate'], includeTime: false)),
        (header: 'Pending Due (₹)', value: (d, _) => (d['pendingDueBalance'] as num?)?.toDouble() ?? 0.0),
        if (exportVisible('fatherName'))
          (header: headerLabel('fatherName', 'Father / Guardian Name'), value: (d, _) => d['fatherName'] ?? ''),
        if (exportVisible('emergencyContact'))
          (header: headerLabel('emergencyContact', 'Emergency Contact'), value: (d, _) => d['emergencyContact'] ?? ''),
        if (exportVisible('bloodGroup'))
          (header: headerLabel('bloodGroup', 'Blood Group'), value: (d, _) => d['bloodGroup'] ?? ''),
        if (exportVisible('dob'))
          (header: headerLabel('dob', 'Date of Birth'), value: (d, _) => _formatDate(d['dob'], includeTime: false)),
        if (exportVisible('govId')) ...[
          (header: 'Gov ID Type', value: (d, _) => d['govIdType'] ?? ''),
          (
            header: headerLabel('govId', 'Gov ID Number'),
            value: (d, _) {
              final raw = (d['govIdNumber'] ?? '').toString().trim();
              if (raw.isEmpty) return '';
              // UIDAI masking: never export raw/ciphertext Aadhaar/ID strings in plaintext CSV
              final digitsOnly = raw.replaceAll(RegExp(r'\s+'), '');
              if (digitsOnly.length >= 4 && !raw.contains(':') && !raw.startsWith('enc_')) {
                return 'XXXX-XXXX-${digitsOnly.substring(digitsOnly.length - 4)}';
              }
              return 'XXXX-XXXX-****';
            },
          ),
        ],
        if (exportVisible('prep'))
          (header: headerLabel('prep', 'Target Exam / Goal'), value: (d, cm) => d['targetExamName'] ?? cm['prep'] ?? ''),
        if (exportVisible('college'))
          (header: headerLabel('college', 'College / Institution'), value: (d, _) => d['college'] ?? ''),
        if (exportVisible('course'))
          (header: headerLabel('course', 'Course'), value: (d, _) => d['course'] ?? ''),
        if (exportVisible('year'))
          (header: headerLabel('year', 'Academic Year'), value: (d, _) => d['year'] ?? ''),
        if (exportVisible('rollNumber'))
          (header: headerLabel('rollNumber', 'Roll / Enroll Number'), value: (d, cm) => d['rollNumber'] ?? cm['rollNumber'] ?? ''),
        if (exportVisible('address'))
          (header: headerLabel('address', 'Address'), value: (d, _) => d['address'] ?? ''),
        if (exportVisible('pincode'))
          (header: headerLabel('pincode', 'Pincode'), value: (d, _) => d['pincode'] ?? ''),
        (header: 'Joined Date', value: (d, _) => _formatDate(d['createdAt'])),
        (header: 'Notes / Remarks', value: (d, _) => d['notes'] ?? ''),
        for (final f in customFieldConfigs)
          (
            header: (f['label'] ?? f['id'] ?? f['key']).toString(),
            value: (_, cm) {
              final fid = (f['id'] ?? f['key'] ?? '').toString();
              final legacyKey = (f['key'] ?? '').toString();
              return cm[fid] ?? (legacyKey.isNotEmpty ? cm[legacyKey] : null) ?? '';
            },
          ),
      ];

      final buf = StringBuffer();
      buf.writeln(columns.map((c) => _escapeCsv(c.header)).join(','));

      for (final doc in filteredDocs) {
        final d = doc.data();
        final customMap = (d['customFields'] as Map<String, dynamic>?) ?? {};
        final row = columns.map((c) => c.value(d, customMap)).toList();
        buf.writeln(row.map(_escapeCsv).join(','));
      }

      final fileName = _generateFileName(libraryName, 'students');
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(buf.toString())];

      await FileDownloadHelper.downloadFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );

      AuditLogger().log(
        action: AuditAction.exported,
        entityType: AuditEntity.student,
        libraryId: libraryId,
        details: {'type': 'students_csv', 'count': filteredDocs.length, 'fileName': fileName},
      ).ignore();

      return ExportResult(success: true, count: filteredDocs.length, fileName: fileName);
    } catch (e) {
      return ExportResult(success: false, count: 0, fileName: '', errorMessage: e.toString());
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // 2. PAYMENTS & COLLECTIONS LEDGER EXPORT
  // ──────────────────────────────────────────────────────────────────────────
  Future<ExportResult> exportPayments({
    required String libraryId,
    required String libraryName,
    DateTimeRange? dateRange,
    String? methodFilter,
  }) async {
    try {
      // 1. Auxiliary maps for student and receipt info
      final studentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('students').get();
      final studentMap = {
        for (var d in studentsSnap.docs)
          d.id: {
            'name': d.data()['name'] as String? ?? 'Unknown',
            'phone': d.data()['phone'] as String? ?? '',
            'memNo': d.data()['membershipNumber'] as String? ?? '',
          }
      };

      final receiptsSnap = await _firestore.collection('libraries').doc(libraryId).collection('receipts').get();
      final receiptMap = {
        for (var d in receiptsSnap.docs)
          d.id: {
            'receiptNumber': (d.data()['receiptNumber'] ?? '').toString(),
            'validFrom': _formatDate(d.data()['validFrom'], includeTime: false),
            'validTo': _formatDate(d.data()['validTo'], includeTime: false),
          }
      };

      // 2. Fetch payments
      final paymentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('payments').get();

      final filteredDocs = paymentsSnap.docs.where((doc) {
        final d = doc.data();
        final pDate = _parseDate(d['date'] ?? d['createdAt']);
        if (!_isWithinRange(pDate, dateRange)) return false;

        if (methodFilter != null && methodFilter != 'all') {
          final m = (d['paymentMethod'] ?? d['method'] as String?)?.toLowerCase() ?? '';
          if (m != methodFilter.toLowerCase()) return false;
        }
        return true;
      }).toList();

      // Sort by date descending
      filteredDocs.sort((a, b) {
        final da = _parseDate(a.data()['date'] ?? a.data()['createdAt']) ?? DateTime(1970);
        final db = _parseDate(b.data()['date'] ?? b.data()['createdAt']) ?? DateTime(1970);
        return db.compareTo(da);
      });

      final buf = StringBuffer();
      buf.writeln([
        'Payment #',
        'Entry Type',
        'Dr/Cr',
        'Student Name',
        'Membership Number',
        'Phone Number',
        'Credit (₹)',
        'Debit (₹)',
        'Amount Paid (₹)',
        'Payment Method',
        'Method Details',
        'Payment Status',
        'Payment Date',
        'Plan Period',
        'Total Plan Fee (₹)',
        'Remaining Due (₹)',
        'Installment #',
        'Reference / UTR',
        'Receipt #',
        'Notes / Remarks',
      ].map(_escapeCsv).join(','));

      double totalAmount = 0.0;
      double totalCredit = 0.0;
      double totalDebit = 0.0;

      for (int idx = 0; idx < filteredDocs.length; idx++) {
        final doc = filteredDocs[idx];
        final d = doc.data();
        final sId = d['studentId'] as String? ?? '';
        final sInfo = studentMap[sId] ?? {'name': 'Unknown Student', 'phone': '', 'memNo': ''};
        final rId = (d['receiptId'] ?? '').toString();
        final rInfo = receiptMap[rId];
        final rawRecNo = (d['receiptNumber'] ?? rInfo?['receiptNumber'] ?? '').toString().trim();
        final humanReceiptNo = rawRecNo.isNotEmpty ? rawRecNo : (rId.isNotEmpty ? 'REC-${(idx + 1).toString().padLeft(4, '0')}' : '—');
        final humanPayId = 'PAY-${(idx + 1).toString().padLeft(4, '0')}';
        final vf = rInfo?['validFrom'] ?? '';
        final vt = rInfo?['validTo'] ?? '';
        final planPeriod = (vf.isNotEmpty && vt.isNotEmpty) ? '$vf to $vt' : '';
        final rawMethod = (d['paymentMethod'] ?? d['method'] ?? 'Cash').toString().trim();
        final methodDetails = (d['methodDetails'] ?? '').toString().trim();
        final displayMethod = rawMethod.toLowerCase() == 'cash' && methodDetails.isEmpty
            ? 'Cash (Reception/Desk)'
            : rawMethod;
        final amt = (d['amount'] as num?)?.toDouble() ?? 0.0;
        final statusLower = (d['status'] ?? 'paid').toString().toLowerCase();
        final isRefund = statusLower == 'refunded' || amt < 0;
        final entryType = isRefund ? 'DEBIT' : 'CREDIT';
        final drCr = isRefund ? 'DR' : 'CR';
        final creditAmt = isRefund ? 0.0 : amt.abs();
        final debitAmt = isRefund ? amt.abs() : 0.0;
        totalCredit += creditAmt;
        totalDebit += debitAmt;
        totalAmount += _netPaymentAmount(d);

        buf.writeln([
          humanPayId,
          entryType,
          drCr,
          sInfo['name'],
          sInfo['memNo'],
          sInfo['phone'],
          creditAmt > 0 ? creditAmt : '',
          debitAmt > 0 ? debitAmt : '',
          amt,
          displayMethod,
          methodDetails,
          (d['status'] ?? 'paid').toString().toUpperCase(),
          _formatDate(d['date'] ?? d['createdAt']),
          planPeriod,
          (d['totalPlanFee'] as num?)?.toDouble() ?? '',
          (d['remainingDue'] as num?)?.toDouble() ?? '',
          d['installmentNumber'] ?? '',
          d['referenceNumber'] ?? '',
          humanReceiptNo,
          d['notes'] ?? '',
        ].map(_escapeCsv).join(','));
      }

      // Summary row
      buf.writeln([
        'TOTAL SUMMARY',
        'NET',
        totalCredit >= totalDebit ? 'CR' : 'DR',
        'Total Payments: ${filteredDocs.length}',
        '',
        '',
        totalCredit,
        totalDebit,
        totalAmount,
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
      ].map(_escapeCsv).join(','));

      final fileName = _generateFileName(libraryName, 'payments_ledger');
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(buf.toString())];

      await FileDownloadHelper.downloadFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );

      AuditLogger().log(
        action: AuditAction.exported,
        entityType: AuditEntity.payment,
        libraryId: libraryId,
        details: {'type': 'payments_csv', 'count': filteredDocs.length, 'totalAmount': totalAmount, 'fileName': fileName},
      ).ignore();

      return ExportResult(success: true, count: filteredDocs.length, fileName: fileName);
    } catch (e) {
      return ExportResult(success: false, count: 0, fileName: '', errorMessage: e.toString());
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // 3. FEE DEFAULTERS & OVERDUE BALANCES EXPORT
  // ──────────────────────────────────────────────────────────────────────────
  Future<ExportResult> exportFeeDefaulters({
    required String libraryId,
    required String libraryName,
  }) async {
    try {
      final allSeats = await _fetchAllSeats(libraryId);
      final seatLabels = _buildHumanSeatLabelMap(allSeats);

      final sectionsSnap = await _firestore.collection('libraries').doc(libraryId).collection('sections').get();
      final sectionNames = {for (var d in sectionsSnap.docs) d.id: d.data()['name'] as String? ?? 'General'};

      final plansSnap = await _firestore.collection('libraries').doc(libraryId).collection('plans').get();
      final planNames = {for (var d in plansSnap.docs) d.id: d.data()['name'] as String? ?? 'Custom Plan'};

      final studentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('students').get();
      final now = DateTime.now();

      final defaulters = studentsSnap.docs.where((doc) {
        final d = doc.data();
        final dueBalance = (d['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;
        final status = (d['membershipStatus'] as String?)?.toLowerCase() ?? '';
        final endDate = _parseDate(d['planEndDate']);

        final isOverdueByBalance = dueBalance > 0;
        final isOverdueByStatus = status == 'expired' || status == 'grace';
        final isOverdueByDate = endDate != null && endDate.isBefore(now);

        return isOverdueByBalance || isOverdueByStatus || isOverdueByDate;
      }).toList();

      final buf = StringBuffer();
      buf.writeln([
        'Membership ID',
        'Student Name',
        'Phone Number',
        'Emergency Phone',
        'Assigned Seat',
        'Section / Hall',
        'Current Plan',
        'Membership Status',
        'Plan Expiry Date',
        'Days Overdue',
        'Pending Due Balance (₹)',
        'Father / Guardian Name',
        'Notes',
      ].map(_escapeCsv).join(','));

      double totalDues = 0.0;

      for (final doc in defaulters) {
        final d = doc.data();
        final due = (d['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;
        totalDues += due;

        final endDate = _parseDate(d['planEndDate']);
        int daysOverdue = 0;
        if (endDate != null && endDate.isBefore(now)) {
          daysOverdue = now.difference(endDate).inDays;
        }

        buf.writeln([
          d['membershipNumber'] ?? '',
          d['name'] ?? '',
          d['phone'] ?? '',
          d['emergencyContact'] ?? '',
          _formatFallbackSeat(d['seatId'], seatLabels),
          sectionNames[d['sectionId']] ?? 'General',
          planNames[d['planId']] ?? d['customPlanName'] ?? 'Custom / Archived Plan',
          d['membershipStatus'] ?? '',
          _formatDate(d['planEndDate'], includeTime: false),
          daysOverdue > 0 ? '$daysOverdue days' : 'Current',
          due,
          d['fatherName'] ?? '',
          d['notes'] ?? '',
        ].map(_escapeCsv).join(','));
      }

      // Summary row
      buf.writeln([
        'TOTAL SUMMARY',
        'Total Overdue Students: ${defaulters.length}',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        'Total Pending Dues:',
        totalDues,
        '',
        '',
      ].map(_escapeCsv).join(','));

      final fileName = _generateFileName(libraryName, 'defaulters_and_dues');
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(buf.toString())];

      await FileDownloadHelper.downloadFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );

      AuditLogger().log(
        action: AuditAction.exported,
        entityType: AuditEntity.student,
        libraryId: libraryId,
        details: {'type': 'fee_defaulters_csv', 'count': defaulters.length, 'totalDues': totalDues, 'fileName': fileName},
      ).ignore();

      return ExportResult(success: true, count: defaulters.length, fileName: fileName);
    } catch (e) {
      return ExportResult(success: false, count: 0, fileName: '', errorMessage: e.toString());
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // 4. EXPENSES & OUTFLOWS EXPORT
  // ──────────────────────────────────────────────────────────────────────────
  Future<ExportResult> exportExpenses({
    required String libraryId,
    required String libraryName,
    DateTimeRange? dateRange,
    String? categoryFilter,
  }) async {
    try {
      final snap = await _firestore.collection('libraries').doc(libraryId).collection('expenses').get();

      final filteredDocs = snap.docs.where((doc) {
        final d = doc.data();
        if (d['isDeleted'] == true) return false;

        final eDate = _parseDate(d['date'] ?? d['createdAt']);
        if (!_isWithinRange(eDate, dateRange)) return false;

        if (categoryFilter != null && categoryFilter != 'all') {
          final cat = (d['category'] as String?)?.toLowerCase() ?? '';
          if (cat != categoryFilter.toLowerCase()) return false;
        }
        return true;
      }).toList();

      filteredDocs.sort((a, b) {
        final da = _parseDate(a.data()['date'] ?? a.data()['createdAt']) ?? DateTime(1970);
        final db = _parseDate(b.data()['date'] ?? b.data()['createdAt']) ?? DateTime(1970);
        return db.compareTo(da);
      });

      final buf = StringBuffer();
      buf.writeln([
        'Expense ID',
        'Entry Type',
        'Dr/Cr',
        'Title / Description',
        'Category',
        'Debit (₹)',
        'Credit (₹)',
        'Amount (₹)',
        'Expense Date',
        'Payment Mode',
        'Paid To (Vendor/Person)',
        'Created By',
        'Notes',
      ].map(_escapeCsv).join(','));

      double totalExpenses = 0.0;

      for (int idx = 0; idx < filteredDocs.length; idx++) {
        final doc = filteredDocs[idx];
        final d = doc.data();
        final amt = (d['amount'] as num?)?.toDouble() ?? 0.0;
        totalExpenses += amt;
        final rawMethod = (d['paymentMethod'] ?? 'Cash').toString().trim();
        final displayMethod = rawMethod.toLowerCase() == 'cash' ? 'Cash (Reception/Desk)' : rawMethod;

        buf.writeln([
          'EXP-${(idx + 1).toString().padLeft(4, '0')}',
          'DEBIT',
          'DR',
          d['title'] ?? '',
          d['category'] ?? '',
          amt,
          '',
          amt,
          _formatDate(d['date'] ?? d['createdAt']),
          displayMethod,
          d['paidTo'] ?? '',
          d['createdBy'] ?? '',
          d['notes'] ?? '',
        ].map(_escapeCsv).join(','));
      }

      buf.writeln([
        'TOTAL SUMMARY',
        'DEBIT TOTAL',
        'DR',
        'Total Records: ${filteredDocs.length}',
        '',
        totalExpenses,
        0,
        totalExpenses,
        '',
        '',
        '',
        '',
        '',
      ].map(_escapeCsv).join(','));

      final fileName = _generateFileName(libraryName, 'expenses_ledger');
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(buf.toString())];

      await FileDownloadHelper.downloadFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );

      AuditLogger().log(
        action: AuditAction.exported,
        entityType: AuditEntity.settings,
        libraryId: libraryId,
        details: {'type': 'expenses_csv', 'count': filteredDocs.length, 'totalExpenses': totalExpenses, 'fileName': fileName},
      ).ignore();

      return ExportResult(success: true, count: filteredDocs.length, fileName: fileName);
    } catch (e) {
      return ExportResult(success: false, count: 0, fileName: '', errorMessage: e.toString());
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // 5. SEAT ALLOCATIONS & OCCUPANCY MATRIX EXPORT
  // ──────────────────────────────────────────────────────────────────────────
  Future<ExportResult> exportSeatsAndOccupancy({
    required String libraryId,
    required String libraryName,
  }) async {
    try {
      final sectionsSnap = await _firestore.collection('libraries').doc(libraryId).collection('sections').get();
      final sectionMap = {for (var d in sectionsSnap.docs) d.id: d.data()['name'] as String? ?? 'General'};

      final studentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('students').get();
      final studentMap = {
        for (var d in studentsSnap.docs)
          d.id: {
            'name': d.data()['name'] as String? ?? '',
            'phone': d.data()['phone'] as String? ?? '',
            'memNo': d.data()['membershipNumber'] as String? ?? '',
            'endDate': _formatDate(d.data()['planEndDate'], includeTime: false),
            'status': d.data()['membershipStatus'] as String? ?? '',
          }
      };

      final allSeats = await _fetchAllSeats(libraryId);

      final buf = StringBuffer();
      buf.writeln([
        'Seat Label',
        'Section / Hall Name',
        'Row',
        'Column',
        'Seat Status',
        'Gender Restriction',
        'Occupying Student Name',
        'Student Phone',
        'Membership ID',
        'Plan Expiry Date',
        'Student Status',
      ].map(_escapeCsv).join(','));

      int occupied = 0;
      int available = 0;

      for (final d in allSeats) {
        final sId = d['studentId'] as String?;
        final sInfo = (sId != null && sId.isNotEmpty) ? studentMap[sId] : null;
        final status = (d['status'] as String?)?.toLowerCase() ?? 'available';

        if (status == 'occupied' || sInfo != null) {
          occupied++;
        } else {
          available++;
        }

        final secId = d['sectionId'] as String? ?? '';

        buf.writeln([
          d['label'] ?? d['id'] ?? '',
          sectionMap[secId] ?? (secId.isNotEmpty ? secId : 'General'),
          d['row'] ?? '',
          d['col'] ?? '',
          d['status'] ?? 'available',
          d['genderRestriction'] ?? 'any',
          sInfo?['name'] ?? '',
          sInfo?['phone'] ?? '',
          sInfo?['memNo'] ?? '',
          sInfo?['endDate'] ?? '',
          sInfo?['status'] ?? '',
        ].map(_escapeCsv).join(','));
      }

      final rate = allSeats.isNotEmpty ? ((occupied / allSeats.length) * 100).toStringAsFixed(1) : '0';
      buf.writeln([
        'SUMMARY',
        'Total Seats: ${allSeats.length}',
        'Occupied: $occupied',
        'Available: $available',
        'Occupancy Rate: $rate%',
        '',
        '',
        '',
        '',
        '',
        '',
      ].map(_escapeCsv).join(','));

      final fileName = _generateFileName(libraryName, 'seat_occupancy');
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(buf.toString())];

      await FileDownloadHelper.downloadFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );

      AuditLogger().log(
        action: AuditAction.exported,
        entityType: AuditEntity.seat,
        libraryId: libraryId,
        details: {'type': 'seats_csv', 'count': allSeats.length, 'occupied': occupied, 'fileName': fileName},
      ).ignore();

      return ExportResult(success: true, count: allSeats.length, fileName: fileName);
    } catch (e) {
      return ExportResult(success: false, count: 0, fileName: '', errorMessage: e.toString());
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // 6. WAITING LIST QUEUE EXPORT
  // ──────────────────────────────────────────────────────────────────────────
  Future<ExportResult> exportWaitingList({
    required String libraryId,
    required String libraryName,
  }) async {
    try {
      final sectionsSnap = await _firestore.collection('libraries').doc(libraryId).collection('sections').get();
      final sectionMap = {for (var d in sectionsSnap.docs) d.id: d.data()['name'] as String? ?? 'Any'};

      final snap = await _firestore.collection('libraries').doc(libraryId).collection('waiting_list').get();
      final docs = snap.docs;

      docs.sort((a, b) {
        final posA = (a.data()['position'] as num?)?.toInt() ?? 0;
        final posB = (b.data()['position'] as num?)?.toInt() ?? 0;
        return posA.compareTo(posB);
      });

      final buf = StringBuffer();
      buf.writeln([
        'Queue Position',
        'Student Name',
        'Phone Number',
        'Preferred Section',
        'Gender Preference',
        'Registration Date',
        'Notified Date',
        'Suggested Seat',
        'Notes',
      ].map(_escapeCsv).join(','));

      for (final doc in docs) {
        final d = doc.data();
        buf.writeln([
          d['position'] ?? '',
          d['studentName'] ?? '',
          d['studentPhone'] ?? '',
          sectionMap[d['preferredSectionId']] ?? d['preferredSectionId'] ?? 'Any',
          d['genderPreference'] ?? 'none',
          _formatDate(d['createdAt']),
          _formatDate(d['notifiedAt']),
          d['suggestedSeatLabel'] ?? d['suggestedSeatId'] ?? '',
          d['notes'] ?? '',
        ].map(_escapeCsv).join(','));
      }

      final fileName = _generateFileName(libraryName, 'waiting_list');
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(buf.toString())];

      await FileDownloadHelper.downloadFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );

      AuditLogger().log(
        action: AuditAction.exported,
        entityType: AuditEntity.settings,
        libraryId: libraryId,
        details: {'type': 'waiting_list_csv', 'count': docs.length, 'fileName': fileName},
      ).ignore();

      return ExportResult(success: true, count: docs.length, fileName: fileName);
    } catch (e) {
      return ExportResult(success: false, count: 0, fileName: '', errorMessage: e.toString());
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // 7. FINANCIAL P&L SUMMARY EXPORT
  // ──────────────────────────────────────────────────────────────────────────
  Future<ExportResult> exportFinancialSummary({
    required String libraryId,
    required String libraryName,
    DateTimeRange? dateRange,
  }) async {
    try {
      // 1. Collections / Revenue
      final paymentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('payments').get();
      final filteredPayments = paymentsSnap.docs.where((doc) {
        final pDate = _parseDate(doc.data()['date'] ?? doc.data()['createdAt']);
        return _isWithinRange(pDate, dateRange);
      }).toList();

      double totalRevenue = 0.0;
      final Map<String, double> revenueByMethod = {};
      for (final doc in filteredPayments) {
        final d = doc.data();
        final netAmt = _netPaymentAmount(d);
        if (netAmt == 0.0) continue;
        final method = (d['paymentMethod'] ?? d['method'] as String?) ?? 'Cash';
        totalRevenue += netAmt;
        revenueByMethod[method] = (revenueByMethod[method] ?? 0) + netAmt;
      }

      // 2. Expenses
      final expensesSnap = await _firestore.collection('libraries').doc(libraryId).collection('expenses').get();
      final filteredExpenses = expensesSnap.docs.where((doc) {
        final d = doc.data();
        if (d['isDeleted'] == true) return false;
        final eDate = _parseDate(d['date'] ?? d['createdAt']);
        return _isWithinRange(eDate, dateRange);
      }).toList();

      double totalExpenses = 0.0;
      final Map<String, double> expensesByCategory = {};
      for (final doc in filteredExpenses) {
        final d = doc.data();
        final amt = (d['amount'] as num?)?.toDouble() ?? 0.0;
        final cat = (d['category'] as String?) ?? 'other';
        totalExpenses += amt;
        expensesByCategory[cat] = (expensesByCategory[cat] ?? 0) + amt;
      }

      // 3. Students & Outstanding Dues
      final studentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('students').get();
      int activeStudents = 0;
      double totalDues = 0.0;
      for (final doc in studentsSnap.docs) {
        final d = doc.data();
        final status = (d['membershipStatus'] as String?)?.toLowerCase() ?? '';
        if (status == 'active') activeStudents++;
        totalDues += (d['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;
      }

      final netProfit = totalRevenue - totalExpenses;
      final margin = totalRevenue > 0 ? ((netProfit / totalRevenue) * 100).toStringAsFixed(1) : '0';

      final dateLabel = dateRange != null
          ? '${DateFormat('dd MMM yyyy').format(dateRange.start)} - ${DateFormat('dd MMM yyyy').format(dateRange.end)}'
          : 'All Time';

      final libDoc = await _firestore.collection('libraries').doc(libraryId).get();
      final libName = (libDoc.data()?['name'] as String?)?.trim().isNotEmpty == true
          ? libDoc.data()!['name'].toString().trim().toUpperCase()
          : 'STUDY CENTRE';

      final buf = StringBuffer();
      buf.writeln(['$libName - FINANCIAL P&L SUMMARY', ''].map(_escapeCsv).join(','));
      buf.writeln(['Reporting Period', dateLabel].map(_escapeCsv).join(','));
      buf.writeln(['Generated On', DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.now())].map(_escapeCsv).join(','));
      buf.writeln(['', ''].map(_escapeCsv).join(','));

      buf.writeln(['KEY METRIC', 'VALUE'].map(_escapeCsv).join(','));
      buf.writeln(['Total Fee Collections (Revenue)', '₹${totalRevenue.toStringAsFixed(2)}'].map(_escapeCsv).join(','));
      buf.writeln(['Total Operating Expenses', '₹${totalExpenses.toStringAsFixed(2)}'].map(_escapeCsv).join(','));
      buf.writeln(['Net Operating Profit / (Loss)', '₹${netProfit.toStringAsFixed(2)}'].map(_escapeCsv).join(','));
      buf.writeln(['Operating Margin', '$margin%'].map(_escapeCsv).join(','));
      buf.writeln(['Active Students Enrolled', activeStudents].map(_escapeCsv).join(','));
      buf.writeln(['Total Outstanding Due Balances', '₹${totalDues.toStringAsFixed(2)}'].map(_escapeCsv).join(','));
      buf.writeln(['', ''].map(_escapeCsv).join(','));

      buf.writeln(['COLLECTIONS BY PAYMENT MODE', 'AMOUNT (₹)'].map(_escapeCsv).join(','));
      revenueByMethod.forEach((method, amt) {
        buf.writeln([method, '₹${amt.toStringAsFixed(2)}'].map(_escapeCsv).join(','));
      });
      buf.writeln(['', ''].map(_escapeCsv).join(','));

      buf.writeln(['EXPENSES BY CATEGORY', 'AMOUNT (₹)'].map(_escapeCsv).join(','));
      expensesByCategory.forEach((cat, amt) {
        buf.writeln([cat.toUpperCase(), '₹${amt.toStringAsFixed(2)}'].map(_escapeCsv).join(','));
      });

      final fileName = _generateFileName(libraryName, 'financial_summary_pnl');
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(buf.toString())];

      await FileDownloadHelper.downloadFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );

      AuditLogger().log(
        action: AuditAction.exported,
        entityType: AuditEntity.settings,
        libraryId: libraryId,
        details: {
          'type': 'pnl_summary_csv',
          'revenue': totalRevenue,
          'expenses': totalExpenses,
          'netProfit': netProfit,
          'fileName': fileName,
        },
      ).ignore();

      return ExportResult(success: true, count: 1, fileName: fileName);
    } catch (e) {
      return ExportResult(success: false, count: 0, fileName: '', errorMessage: e.toString());
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // PREVIEW FETCH METHODS (FOR IN-APP LIVE REPORT VIEWER)
  // ──────────────────────────────────────────────────────────────────────────

  Future<ReportPreviewData> fetchStudentsPreview({
    required String libraryId,
    String statusFilter = 'all',
    DateTimeRange? dateRange,
  }) async {
    final allSeats = await _fetchAllSeats(libraryId);
    final seatLabels = {for (var d in allSeats) (d['id'] as String): (d['label'] as String? ?? d['id'] as String)};

    final sectionsSnap = await _firestore.collection('libraries').doc(libraryId).collection('sections').get();
    final sectionNames = {for (var d in sectionsSnap.docs) d.id: d.data()['name'] as String? ?? d.id};

    final plansSnap = await _firestore.collection('libraries').doc(libraryId).collection('plans').get();
    final planNames = {for (var d in plansSnap.docs) d.id: d.data()['name'] as String? ?? d.id};

    final snap = await _firestore.collection('libraries').doc(libraryId).collection('students').get();

    final filteredDocs = snap.docs.where((doc) {
      final d = doc.data();
      if (statusFilter != 'all') {
        final status = (d['membershipStatus'] as String?)?.toLowerCase() ?? '';
        if (status != statusFilter.toLowerCase()) return false;
      }
      if (dateRange != null) {
        final created = _parseDate(d['createdAt']);
        if (!_isWithinRange(created, dateRange)) return false;
      }
      return true;
    }).toList();

    filteredDocs.sort((a, b) {
      final da = _parseDate(a.data()['createdAt']) ?? DateTime(1970);
      final db = _parseDate(b.data()['createdAt']) ?? DateTime(1970);
      return db.compareTo(da);
    });

    int activeCount = 0;
    int expiredCount = 0;
    int graceCount = 0;
    double totalDues = 0.0;

    final rows = <List<String>>[];
    final metadata = <Map<String, dynamic>>[];

    for (final doc in filteredDocs) {
      final d = doc.data();
      final status = (d['membershipStatus'] as String?)?.toLowerCase() ?? '';
      if (status == 'active') {
        activeCount++;
      } else if (status == 'expired') {
        expiredCount++;
      } else if (status == 'grace') {
        graceCount++;
      }

      final due = (d['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;
      totalDues += due;

      final phone = (d['phone'] as String?) ?? '';
      final name = (d['name'] as String?) ?? 'Student';

      rows.add([
        d['membershipNumber']?.toString() ?? '—',
        name,
        phone.isNotEmpty ? phone : '—',
        seatLabels[d['seatId']] ?? d['seatId'] ?? 'Unassigned',
        sectionNames[d['sectionId']] ?? d['sectionId'] ?? 'General',
        planNames[d['planId']] ?? d['planId'] ?? 'None',
        _formatDate(d['planEndDate'], includeTime: false),
        (d['membershipStatus'] as String?)?.toUpperCase() ?? 'ACTIVE',
        due > 0 ? '₹${due.toStringAsFixed(0)}' : '₹0',
      ]);

      metadata.add({
        'id': doc.id,
        'name': name,
        'phone': phone,
        'due': due,
      });
    }

    return ReportPreviewData(
      reportKey: 'students',
      title: 'Students Master Directory',
      subtitle: 'Profiles, assigned seats, plans, and membership statuses',
      badgeText: statusFilter.toUpperCase(),
      totalCount: filteredDocs.length,
      kpis: [
        ReportKpi(
          label: 'Total Students',
          value: '${filteredDocs.length}',
          subtitle: 'Enrolled profiles',
          icon: Icons.people_alt_rounded,
          color: Colors.blue,
        ),
        ReportKpi(
          label: 'Active Members',
          value: '$activeCount',
          subtitle: 'Currently learning',
          icon: Icons.check_circle_rounded,
          color: Colors.green,
        ),
        ReportKpi(
          label: 'Grace / Expired',
          value: '$graceCount / $expiredCount',
          subtitle: 'Overdue renewal',
          icon: Icons.schedule_rounded,
          color: Colors.amber,
        ),
        ReportKpi(
          label: 'Unpaid Dues',
          value: '₹${totalDues.toStringAsFixed(0)}',
          subtitle: 'Outstanding balance',
          icon: Icons.money_off_rounded,
          color: Colors.red,
        ),
      ],
      headers: const ['Mem #', 'Student Name', 'Phone', 'Seat', 'Section', 'Plan', 'Expiry Date', 'Status', 'Pending Due'],
      rows: rows,
      rowMetadata: metadata,
    );
  }

  Future<ReportPreviewData> fetchPaymentsPreview({
    required String libraryId,
    DateTimeRange? dateRange,
    String? methodFilter,
  }) async {
    final studentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('students').get();
    final studentMap = {
      for (var d in studentsSnap.docs)
        d.id: {
          'name': d.data()['name'] as String? ?? 'Unknown',
          'phone': d.data()['phone'] as String? ?? '',
          'memNo': d.data()['membershipNumber'] as String? ?? '',
        }
    };

    final receiptsSnap = await _firestore.collection('libraries').doc(libraryId).collection('receipts').get();
    final receiptMap = {
      for (var d in receiptsSnap.docs)
        d.id: {
          'receiptNumber': (d.data()['receiptNumber'] ?? '').toString(),
          'validFrom': _formatDate(d.data()['validFrom'], includeTime: false),
          'validTo': _formatDate(d.data()['validTo'], includeTime: false),
        }
    };

    final paymentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('payments').get();

    final filteredDocs = paymentsSnap.docs.where((doc) {
      final d = doc.data();
      final pDate = _parseDate(d['date'] ?? d['createdAt']);
      if (!_isWithinRange(pDate, dateRange)) return false;

      if (methodFilter != null && methodFilter != 'all') {
        final m = (d['paymentMethod'] ?? d['method'] as String?)?.toLowerCase() ?? '';
        if (m != methodFilter.toLowerCase()) return false;
      }
      return true;
    }).toList();

    filteredDocs.sort((a, b) {
      final da = _parseDate(a.data()['date'] ?? a.data()['createdAt']) ?? DateTime(1970);
      final db = _parseDate(b.data()['date'] ?? b.data()['createdAt']) ?? DateTime(1970);
      return db.compareTo(da);
    });

    double totalAmount = 0.0;
    double totalDue = 0.0;
    int upiCount = 0;
    int cashCount = 0;

    final rows = <List<String>>[];
    final metadata = <Map<String, dynamic>>[];

    for (int idx = 0; idx < filteredDocs.length; idx++) {
      final doc = filteredDocs[idx];
      final d = doc.data();
      final sId = d['studentId'] as String? ?? '';
      final sInfo = studentMap[sId] ?? {'name': 'Unknown Student', 'phone': '', 'memNo': ''};
      final rId = (d['receiptId'] ?? '').toString();
      final rInfo = receiptMap[rId];
      final rawRecNo = (d['receiptNumber'] ?? rInfo?['receiptNumber'] ?? '').toString().trim();
      final humanReceiptNo = rawRecNo.isNotEmpty
          ? rawRecNo
          : (rId.isNotEmpty ? 'REC-${(idx + 1).toString().padLeft(4, '0')}' : '—');
      final vf = rInfo?['validFrom'] ?? '';
      final vt = rInfo?['validTo'] ?? '';
      final planPeriod = (vf.isNotEmpty && vt.isNotEmpty) ? '$vf – $vt' : '—';
      final amt = (d['amount'] as num?)?.toDouble() ?? 0.0;
      final due = (d['remainingDue'] as num?)?.toDouble() ?? 0.0;
      final netAmt = _netPaymentAmount(d);
      totalAmount += netAmt;
      if (netAmt > 0) totalDue += due;

      final rawMethod = (d['paymentMethod'] ?? d['method'] as String?) ?? 'Cash';
      final method = rawMethod.toLowerCase() == 'cash' ? 'Cash (Reception/Desk)' : rawMethod;
      if (rawMethod.toLowerCase().contains('upi') || rawMethod.toLowerCase().contains('online')) {
        upiCount++;
      } else {
        cashCount++;
      }

      final dateStr = _formatDate(d['date'] ?? d['createdAt']);
      final status = (d['status'] as String?)?.toUpperCase() ?? 'PAID';

      rows.add([
        humanReceiptNo,
        dateStr,
        sInfo['name'] ?? '',
        planPeriod,
        method,
        '₹${amt.toStringAsFixed(0)}',
        due > 0 ? '₹${due.toStringAsFixed(0)}' : '₹0',
        status,
        d['referenceNumber']?.toString().isNotEmpty == true ? d['referenceNumber'].toString() : '—',
      ]);

      metadata.add({
        'id': doc.id,
        'name': sInfo['name'],
        'phone': sInfo['phone'],
        'amount': amt,
        'receiptId': rId,
        'receiptNumber': humanReceiptNo,
      });
    }

    return ReportPreviewData(
      reportKey: 'payments',
      title: 'Payments & Collections Ledger',
      subtitle: 'Transaction entries, payment channels, amounts, and remaining balances',
      badgeText: dateRange != null ? 'Filtered' : 'All Time',
      totalCount: filteredDocs.length,
      kpis: [
        ReportKpi(
          label: 'Total Collections',
          value: '₹${totalAmount.toStringAsFixed(0)}',
          subtitle: 'Gross revenue received',
          icon: Icons.currency_rupee_rounded,
          color: Colors.green,
        ),
        ReportKpi(
          label: 'Total Receipts',
          value: '${filteredDocs.length}',
          subtitle: 'Recorded transactions',
          icon: Icons.receipt_long_rounded,
          color: Colors.blue,
        ),
        ReportKpi(
          label: 'Payment Modes',
          value: '$upiCount UPI • $cashCount Cash',
          subtitle: 'Channel distribution',
          icon: Icons.payments_rounded,
          color: Colors.teal,
        ),
        ReportKpi(
          label: 'Remaining Dues',
          value: '₹${totalDue.toStringAsFixed(0)}',
          subtitle: 'Pending on these receipts',
          icon: Icons.warning_amber_rounded,
          color: Colors.amber,
        ),
      ],
      headers: const ['Receipt #', 'Date', 'Student Name', 'Plan Period', 'Mode', 'Amount Paid', 'Balance Due', 'Status', 'Ref / UTR'],
      rows: rows,
      rowMetadata: metadata,
    );
  }

  Future<ReportPreviewData> fetchFeeDefaultersPreview({
    required String libraryId,
  }) async {
    final allSeats = await _fetchAllSeats(libraryId);
    final seatLabels = _buildHumanSeatLabelMap(allSeats);

    final sectionsSnap = await _firestore.collection('libraries').doc(libraryId).collection('sections').get();
    final sectionNames = {for (var d in sectionsSnap.docs) d.id: d.data()['name'] as String? ?? 'General'};

    final plansSnap = await _firestore.collection('libraries').doc(libraryId).collection('plans').get();
    final planNames = {for (var d in plansSnap.docs) d.id: d.data()['name'] as String? ?? 'Custom Plan'};

    final studentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('students').get();
    final now = DateTime.now();

    final defaulters = studentsSnap.docs.where((doc) {
      final d = doc.data();
      final dueBalance = (d['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;
      final status = (d['membershipStatus'] as String?)?.toLowerCase() ?? '';
      final endDate = _parseDate(d['planEndDate']);

      final isOverdueByBalance = dueBalance > 0;
      final isOverdueByStatus = status == 'expired' || status == 'grace';
      final isOverdueByDate = endDate != null && endDate.isBefore(now);

      return isOverdueByBalance || isOverdueByStatus || isOverdueByDate;
    }).toList();

    double totalDues = 0.0;
    int criticalCount = 0;
    int graceCount = 0;

    final rows = <List<String>>[];
    final metadata = <Map<String, dynamic>>[];

    for (final doc in defaulters) {
      final d = doc.data();
      final due = (d['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;
      totalDues += due;

      final endDate = _parseDate(d['planEndDate']);
      int daysOverdue = 0;
      if (endDate != null && endDate.isBefore(now)) {
        daysOverdue = now.difference(endDate).inDays;
      }

      if (daysOverdue > 7) criticalCount++;
      if ((d['membershipStatus'] as String?)?.toLowerCase() == 'grace') graceCount++;

      final name = (d['name'] as String?) ?? 'Student';
      final phone = (d['phone'] as String?) ?? '';
      final planName = planNames[d['planId']] ?? d['customPlanName'] ?? 'General Plan';

      rows.add([
        name,
        phone.isNotEmpty ? phone : '—',
        _formatFallbackSeat(d['seatId'], seatLabels),
        sectionNames[d['sectionId']] ?? 'General',
        planName,
        _formatDate(d['planEndDate'], includeTime: false),
        daysOverdue > 0 ? '$daysOverdue Days' : 'Due Today',
        '₹${due.toStringAsFixed(0)}',
        (d['membershipStatus'] as String?)?.toUpperCase() ?? 'EXPIRED',
      ]);

      metadata.add({
        'id': doc.id,
        'name': name,
        'phone': phone,
        'due': due,
        'daysOverdue': daysOverdue,
        'planName': planName,
        'expiryDate': _formatDate(d['planEndDate'], includeTime: false),
      });
    }

    // Sort rows & metadata together by due amount descending so row clicks match exact student
    final paired = List.generate(rows.length, (i) => (row: rows[i], meta: metadata[i]));
    paired.sort((a, b) {
      final dueA = (a.meta['due'] as num?)?.toDouble() ?? 0.0;
      final dueB = (b.meta['due'] as num?)?.toDouble() ?? 0.0;
      return dueB.compareTo(dueA);
    });
    rows
      ..clear()
      ..addAll(paired.map((e) => e.row));
    metadata
      ..clear()
      ..addAll(paired.map((e) => e.meta));

    return ReportPreviewData(
      reportKey: 'defaulters',
      title: 'Fee Defaulters & Overdue Balances',
      subtitle: 'Students with unpaid dues, expired memberships, or active grace periods',
      badgeText: 'Action Required',
      totalCount: defaulters.length,
      kpis: [
        ReportKpi(
          label: 'Total Outstanding',
          value: '₹${totalDues.toStringAsFixed(0)}',
          subtitle: 'Pending fee collection',
          icon: Icons.warning_amber_rounded,
          color: Colors.red,
        ),
        ReportKpi(
          label: 'Defaulters Count',
          value: '${defaulters.length} Students',
          subtitle: 'Need payment follow-up',
          icon: Icons.person_off_rounded,
          color: Colors.amber,
        ),
        ReportKpi(
          label: 'Critical (>7 Days)',
          value: '$criticalCount Students',
          subtitle: 'Long overdue accounts',
          icon: Icons.error_outline_rounded,
          color: Colors.deepOrange,
        ),
        ReportKpi(
          label: 'In Grace Period',
          value: '$graceCount Students',
          subtitle: 'Expiring shortly',
          icon: Icons.hourglass_bottom_rounded,
          color: Colors.teal,
        ),
      ],
      headers: const ['Student Name', 'Phone', 'Seat', 'Section', 'Plan', 'Expiry Date', 'Overdue', 'Pending Due', 'Status'],
      rows: rows,
      rowMetadata: metadata,
    );
  }

  Future<ReportPreviewData> fetchExpensesPreview({
    required String libraryId,
    DateTimeRange? dateRange,
    String? categoryFilter,
  }) async {
    final snap = await _firestore.collection('libraries').doc(libraryId).collection('expenses').get();

    final filteredDocs = snap.docs.where((doc) {
      final d = doc.data();
      if (d['isDeleted'] == true) return false;

      final eDate = _parseDate(d['date'] ?? d['createdAt']);
      if (!_isWithinRange(eDate, dateRange)) return false;

      if (categoryFilter != null && categoryFilter != 'all') {
        final cat = (d['category'] as String?)?.toLowerCase() ?? '';
        if (cat != categoryFilter.toLowerCase()) return false;
      }
      return true;
    }).toList();

    filteredDocs.sort((a, b) {
      final da = _parseDate(a.data()['date'] ?? a.data()['createdAt']) ?? DateTime(1970);
      final db = _parseDate(b.data()['date'] ?? b.data()['createdAt']) ?? DateTime(1970);
      return db.compareTo(da);
    });

    double totalExpenses = 0.0;
    int cashCount = 0;
    int onlineCount = 0;
    final Map<String, double> catTotals = {};

    final rows = <List<String>>[];

    for (final doc in filteredDocs) {
      final d = doc.data();
      final amt = (d['amount'] as num?)?.toDouble() ?? 0.0;
      totalExpenses += amt;

      final cat = (d['category'] as String?) ?? 'other';
      catTotals[cat] = (catTotals[cat] ?? 0.0) + amt;

      final mode = (d['paymentMethod'] as String?) ?? 'Cash';
      if (mode.toLowerCase().contains('cash')) {
        cashCount++;
      } else {
        onlineCount++;
      }

      rows.add([
        _formatDate(d['date'] ?? d['createdAt']),
        d['title']?.toString() ?? '',
        cat.toUpperCase(),
        d['paidTo']?.toString() ?? '—',
        mode,
        '₹${amt.toStringAsFixed(0)}',
      ]);
    }

    String topCategory = 'None';
    double topCategoryAmount = 0.0;
    catTotals.forEach((cat, amt) {
      if (amt > topCategoryAmount) {
        topCategoryAmount = amt;
        topCategory = cat;
      }
    });

    return ReportPreviewData(
      reportKey: 'expenses',
      title: 'Expenses & Outflows Ledger',
      subtitle: 'Facility maintenance, utilities, salaries, and operational costs',
      badgeText: dateRange != null ? 'Filtered' : 'All Time',
      totalCount: filteredDocs.length,
      kpis: [
        ReportKpi(
          label: 'Total Outflows',
          value: '₹${totalExpenses.toStringAsFixed(0)}',
          subtitle: 'Operating expenditure',
          icon: Icons.trending_down_rounded,
          color: Colors.deepOrange,
        ),
        ReportKpi(
          label: 'Total Entries',
          value: '${filteredDocs.length}',
          subtitle: 'Logged vouchers',
          icon: Icons.format_list_bulleted_rounded,
          color: Colors.purple,
        ),
        ReportKpi(
          label: 'Top Expense',
          value: topCategory.toUpperCase(),
          subtitle: '₹${topCategoryAmount.toStringAsFixed(0)} spent',
          icon: Icons.pie_chart_outline_rounded,
          color: Colors.indigo,
        ),
        ReportKpi(
          label: 'Disbursement Mode',
          value: '$cashCount Cash • $onlineCount Online',
          subtitle: 'Payment method split',
          icon: Icons.account_balance_wallet_rounded,
          color: Colors.teal,
        ),
      ],
      headers: const ['Date', 'Title / Description', 'Category', 'Paid To (Vendor)', 'Mode', 'Amount (₹)'],
      rows: rows,
    );
  }

  Future<ReportPreviewData> fetchSeatsAndOccupancyPreview({
    required String libraryId,
  }) async {
    final sectionsSnap = await _firestore.collection('libraries').doc(libraryId).collection('sections').get();
    final sectionMap = {for (var d in sectionsSnap.docs) d.id: d.data()['name'] as String? ?? 'General'};

    final studentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('students').get();
    final studentMap = {
      for (var d in studentsSnap.docs)
        d.id: {
          'name': d.data()['name'] as String? ?? '',
          'phone': d.data()['phone'] as String? ?? '',
          'memNo': d.data()['membershipNumber'] as String? ?? '',
          'endDate': _formatDate(d.data()['planEndDate'], includeTime: false),
          'status': d.data()['membershipStatus'] as String? ?? '',
        }
    };

    final allSeats = await _fetchAllSeats(libraryId);

    int occupied = 0;
    int available = 0;

    final rows = <List<String>>[];

    for (final d in allSeats) {
      final sId = d['studentId'] as String?;
      final sInfo = (sId != null && sId.isNotEmpty) ? studentMap[sId] : null;
      final status = (d['status'] as String?)?.toLowerCase() ?? 'available';

      final isOccupied = status == 'occupied' || sInfo != null;
      if (isOccupied) {
        occupied++;
      } else {
        available++;
      }

      final label = (d['label'] ?? d['id'] ?? '').toString();
      final secId = d['sectionId'] as String? ?? '';

      rows.add([
        label,
        sectionMap[secId] ?? (secId.isNotEmpty ? secId : 'General'),
        isOccupied ? 'OCCUPIED' : 'AVAILABLE',
        sInfo?['name'] ?? '—',
        sInfo?['phone'] ?? '—',
        sInfo?['endDate'] ?? '—',
      ]);
    }

    final rate = allSeats.isNotEmpty ? ((occupied / allSeats.length) * 100).toStringAsFixed(1) : '0';

    return ReportPreviewData(
      reportKey: 'seats',
      title: 'Seat Allocation & Occupancy Matrix',
      subtitle: 'Real-time seat inventory, active occupants, and vacancy distribution',
      badgeText: 'Live Inventory',
      totalCount: allSeats.length,
      kpis: [
        ReportKpi(
          label: 'Total Capacity',
          value: '${allSeats.length} Seats',
          subtitle: 'Installed study desks',
          icon: Icons.chair_rounded,
          color: Colors.blue,
        ),
        ReportKpi(
          label: 'Occupied Desks',
          value: '$occupied Seats',
          subtitle: 'Active occupants',
          icon: Icons.airline_seat_recline_normal_rounded,
          color: Colors.teal,
        ),
        ReportKpi(
          label: 'Available / Vacant',
          value: '$available Seats',
          subtitle: 'Ready to allocate',
          icon: Icons.event_seat_rounded,
          color: Colors.green,
        ),
        ReportKpi(
          label: 'Occupancy Rate',
          value: '$rate%',
          subtitle: 'Space utilization',
          icon: Icons.pie_chart_rounded,
          color: Colors.indigo,
        ),
      ],
      headers: const ['Seat Label', 'Section / Hall', 'Status', 'Occupant Name', 'Phone', 'Plan Expiry'],
      rows: rows,
    );
  }

  Future<ReportPreviewData> fetchWaitingListPreview({
    required String libraryId,
  }) async {
    final sectionsSnap = await _firestore.collection('libraries').doc(libraryId).collection('sections').get();
    final sectionMap = {for (var d in sectionsSnap.docs) d.id: d.data()['name'] as String? ?? 'Any'};

    final snap = await _firestore.collection('libraries').doc(libraryId).collection('waiting_list').get();
    final docs = snap.docs;

    docs.sort((a, b) {
      final posA = (a.data()['position'] as num?)?.toInt() ?? 0;
      final posB = (b.data()['position'] as num?)?.toInt() ?? 0;
      return posA.compareTo(posB);
    });

    int suggestedCount = 0;
    final Map<String, int> sectionCount = {};
    final rows = <List<String>>[];
    final metadata = <Map<String, dynamic>>[];

    for (final doc in docs) {
      final d = doc.data();
      final sec = sectionMap[d['preferredSectionId']] ?? d['preferredSectionId'] ?? 'Any';
      sectionCount[sec] = (sectionCount[sec] ?? 0) + 1;

      final suggestedSeat = d['suggestedSeatLabel'] ?? d['suggestedSeatId'] ?? '';
      if (suggestedSeat.toString().isNotEmpty) suggestedCount++;

      final name = d['studentName']?.toString() ?? 'Applicant';
      final phone = d['studentPhone']?.toString() ?? '';

      rows.add([
        '#${d['position'] ?? ''}',
        name,
        phone.isNotEmpty ? phone : '—',
        sec,
        (d['genderPreference'] ?? 'Any').toString().toUpperCase(),
        _formatDate(d['createdAt'], includeTime: false),
        suggestedSeat.toString().isNotEmpty ? suggestedSeat.toString() : 'Pending',
      ]);

      metadata.add({
        'id': doc.id,
        'name': name,
        'phone': phone,
      });
    }

    String topSection = 'General';
    int maxSecCount = 0;
    sectionCount.forEach((sec, cnt) {
      if (cnt > maxSecCount) {
        maxSecCount = cnt;
        topSection = sec;
      }
    });

    return ReportPreviewData(
      reportKey: 'waiting_list',
      title: 'Waiting List Queue Register',
      subtitle: 'Candidate priority, preferred study halls, and provisional seat holds',
      badgeText: 'Waitlist',
      totalCount: docs.length,
      kpis: [
        ReportKpi(
          label: 'Queue Length',
          value: '${docs.length} Students',
          subtitle: 'Awaiting seat vacancy',
          icon: Icons.hourglass_top_rounded,
          color: Colors.indigo,
        ),
        ReportKpi(
          label: 'Seats Suggested',
          value: '$suggestedCount',
          subtitle: 'Ready for confirmation',
          icon: Icons.recommend_rounded,
          color: Colors.teal,
        ),
        ReportKpi(
          label: 'High Demand Section',
          value: topSection,
          subtitle: 'Most requested section',
          icon: Icons.place_rounded,
          color: Colors.purple,
        ),
      ],
      headers: const ['Queue #', 'Student Name', 'Phone', 'Preferred Section', 'Gender Pref', 'Registered Date', 'Suggested Desk'],
      rows: rows,
      rowMetadata: metadata,
    );
  }

  Future<ReportPreviewData> fetchFinancialSummaryPreview({
    required String libraryId,
    DateTimeRange? dateRange,
  }) async {
    final paymentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('payments').get();
    final filteredPayments = paymentsSnap.docs.where((doc) {
      final pDate = _parseDate(doc.data()['date'] ?? doc.data()['createdAt']);
      return _isWithinRange(pDate, dateRange);
    }).toList();

    double totalRevenue = 0.0;
    final Map<String, double> revenueByMethod = {};
    for (final doc in filteredPayments) {
      final d = doc.data();
      final netAmt = _netPaymentAmount(d);
      if (netAmt == 0.0) continue;
      final method = (d['paymentMethod'] ?? d['method'] as String?) ?? 'Cash';
      totalRevenue += netAmt;
      revenueByMethod[method] = (revenueByMethod[method] ?? 0) + netAmt;
    }

    final expensesSnap = await _firestore.collection('libraries').doc(libraryId).collection('expenses').get();
    final filteredExpenses = expensesSnap.docs.where((doc) {
      final d = doc.data();
      if (d['isDeleted'] == true) return false;
      final eDate = _parseDate(d['date'] ?? d['createdAt']);
      return _isWithinRange(eDate, dateRange);
    }).toList();

    double totalExpenses = 0.0;
    final Map<String, double> expensesByCategory = {};
    for (final doc in filteredExpenses) {
      final d = doc.data();
      final amt = (d['amount'] as num?)?.toDouble() ?? 0.0;
      final cat = (d['category'] as String?) ?? 'other';
      totalExpenses += amt;
      expensesByCategory[cat] = (expensesByCategory[cat] ?? 0) + amt;
    }

    final studentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('students').get();
    int activeStudents = 0;
    double totalDues = 0.0;
    for (final doc in studentsSnap.docs) {
      final d = doc.data();
      final status = (d['membershipStatus'] as String?)?.toLowerCase() ?? '';
      if (status == 'active') activeStudents++;
      totalDues += (d['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;
    }

    final netProfit = totalRevenue - totalExpenses;
    final margin = totalRevenue > 0 ? ((netProfit / totalRevenue) * 100).toStringAsFixed(1) : '0';

    final rows = <List<String>>[];

    revenueByMethod.forEach((method, amt) {
      final share = totalRevenue > 0 ? ((amt / totalRevenue) * 100).toStringAsFixed(1) : '0';
      rows.add([
        'Fee Collection ($method)',
        'REVENUE',
        '₹${amt.toStringAsFixed(0)}',
        '$share% of gross inflows',
      ]);
    });

    expensesByCategory.forEach((cat, amt) {
      final share = totalExpenses > 0 ? ((amt / totalExpenses) * 100).toStringAsFixed(1) : '0';
      rows.add([
        cat.toUpperCase(),
        'EXPENSE',
        '₹${amt.toStringAsFixed(0)}',
        '$share% of gross outflows',
      ]);
    });

    rows.add([
      'Outstanding Member Dues',
      'RECEIVABLE',
      '₹${totalDues.toStringAsFixed(0)}',
      'From $activeStudents active accounts',
    ]);

    return ReportPreviewData(
      reportKey: 'pnl',
      title: 'Financial P&L Executive Summary',
      subtitle: 'Income statement, operational costs, net margin, and asset receivables',
      badgeText: 'P&L Report',
      totalCount: rows.length,
      kpis: [
        ReportKpi(
          label: 'Fee Revenue',
          value: '₹${totalRevenue.toStringAsFixed(0)}',
          subtitle: 'Gross collections',
          icon: Icons.trending_up_rounded,
          color: Colors.green,
        ),
        ReportKpi(
          label: 'Operating Expenses',
          value: '₹${totalExpenses.toStringAsFixed(0)}',
          subtitle: 'Total library costs',
          icon: Icons.trending_down_rounded,
          color: Colors.deepOrange,
        ),
        ReportKpi(
          label: 'Net Operating Profit',
          value: '₹${netProfit.toStringAsFixed(0)}',
          subtitle: netProfit >= 0 ? 'Net Surplus' : 'Net Deficit',
          icon: Icons.account_balance_rounded,
          color: netProfit >= 0 ? Colors.green : Colors.red,
        ),
        ReportKpi(
          label: 'Operating Margin',
          value: '$margin%',
          subtitle: 'Margin profitability',
          icon: Icons.percent_rounded,
          color: netProfit >= 0 ? Colors.teal : Colors.amber,
        ),
      ],
      headers: const ['Category / Stream', 'Type', 'Amount (₹)', 'Share / Details'],
      rows: rows,
    );
  }

  static double _netPaymentAmount(Map<String, dynamic> d) {
    if (d['isDeleted'] == true) return 0.0;
    final st = (d['status'] ?? 'paid').toString().toLowerCase();
    if (st == 'voided' || st == 'cancelled') return 0.0;
    final amt = (d['amount'] as num?)?.toDouble() ?? 0.0;
    if (st == 'refunded') return -amt.abs();
    return amt;
  }

  // ──────────────────────────────────────────────────────────────────────────
  // 8. RECEIPTS & GST TAX REGISTER (PREVIEW & EXPORT)
  // ──────────────────────────────────────────────────────────────────────────
  Future<ReportPreviewData> fetchReceiptsRegisterPreview({
    required String libraryId,
    DateTimeRange? dateRange,
  }) async {
    final snap = await _firestore.collection('libraries').doc(libraryId).collection('receipts').get();
    final docs = snap.docs.where((doc) {
      final d = doc.data();
      if (d['isDeleted'] == true) return false;
      final dt = _parseDate(d['createdAt'] ?? d['issuedAt'] ?? d['paymentDate']);
      return _isWithinRange(dt, dateRange);
    }).toList()
      ..sort((a, b) {
        final da = _parseDate(a.data()['createdAt'] ?? a.data()['issuedAt']) ?? DateTime(1970);
        final db = _parseDate(b.data()['createdAt'] ?? b.data()['issuedAt']) ?? DateTime(1970);
        return db.compareTo(da);
      });

    double totalGross = 0.0;
    double totalGst = 0.0;
    int activeCount = 0;
    final rows = <List<String>>[];

    for (int idx = 0; idx < docs.length; idx++) {
      final doc = docs[idx];
      final d = doc.data();
      final status = (d['status'] ?? 'issued').toString().toLowerCase();
      final isVoid = status == 'voided' || status == 'cancelled';
      final total = (d['amount'] ?? d['totalAmount'] as num?)?.toDouble() ?? 0.0;
      final gstRate = (d['gstRate'] as num?)?.toDouble() ?? 0.0;
      final taxable = gstRate > 0 ? total / (1 + gstRate / 100.0) : total;
      final gstAmt = total - taxable;

      if (!isVoid) {
        activeCount++;
        totalGross += total;
        totalGst += gstAmt;
      }

      final rawRecNo = (d['receiptNumber'] ?? '').toString().trim();
      final humanRecNo = rawRecNo.isNotEmpty ? rawRecNo : 'REC-${(idx + 1).toString().padLeft(4, '0')}';
      final vf = _formatDate(d['validFrom'], includeTime: false);
      final vt = _formatDate(d['validTo'], includeTime: false);
      final planPeriod = (vf.isNotEmpty && vt.isNotEmpty) ? '$vf – $vt' : '—';
      final rawMethod = (d['paymentMethod'] ?? 'Cash').toString().trim();
      final displayMethod = rawMethod.toLowerCase() == 'cash' ? 'Cash (Reception/Desk)' : rawMethod;

      rows.add([
        humanRecNo,
        _formatDate(d['createdAt'] ?? d['issuedAt'] ?? d['paymentDate'], includeTime: false),
        (d['studentName'] ?? 'Student').toString(),
        planPeriod,
        displayMethod,
        '₹${taxable.toStringAsFixed(0)}',
        gstRate > 0 ? '${gstRate.toStringAsFixed(0)}% (₹${gstAmt.toStringAsFixed(0)})' : 'Exempt / ₹0',
        '₹${total.toStringAsFixed(0)}',
        status.toUpperCase(),
      ]);
    }

    return ReportPreviewData(
      reportKey: 'receipts_gst',
      title: 'Receipts & GST Tax Register',
      subtitle: 'Official receipt register with taxable value, GST split & voided status',
      badgeText: 'GST / CA Ready',
      totalCount: rows.length,
      kpis: [
        ReportKpi(
          label: 'Net Billed Total',
          value: '₹${totalGross.toStringAsFixed(0)}',
          subtitle: '$activeCount valid receipts',
          icon: Icons.receipt_long_rounded,
          color: Colors.green,
        ),
        ReportKpi(
          label: 'Total GST Collected',
          value: '₹${totalGst.toStringAsFixed(0)}',
          subtitle: 'Tax component',
          icon: Icons.account_balance_rounded,
          color: Colors.blue,
        ),
      ],
      headers: const ['Receipt #', 'Date', 'Student', 'Plan Period', 'Mode', 'Taxable', 'GST', 'Total', 'Status'],
      rows: rows,
    );
  }

  Future<ExportResult> exportReceiptsRegister({
    required String libraryId,
    required String libraryName,
    DateTimeRange? dateRange,
  }) async {
    try {
      final preview = await fetchReceiptsRegisterPreview(libraryId: libraryId, dateRange: dateRange);
      final buf = StringBuffer();
      buf.writeln(preview.headers.map(_escapeCsv).join(','));
      for (final r in preview.rows) {
        buf.writeln(r.map(_escapeCsv).join(','));
      }
      final fileName = _generateFileName(libraryName, 'receipts_gst');
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(buf.toString())];
      await FileDownloadHelper.downloadFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );
      return ExportResult(success: true, count: preview.rows.length, fileName: fileName);
    } catch (e) {
      return ExportResult(success: false, count: 0, fileName: '', errorMessage: e.toString());
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // 9. EXPIRING NEXT 7 DAYS & FROZEN PASSES (PREVIEW & EXPORT)
  // ──────────────────────────────────────────────────────────────────────────
  Future<ReportPreviewData> fetchExpiringAndFrozenPreview({
    required String libraryId,
  }) async {
    final allSeats = await _fetchAllSeats(libraryId);
    final seatLabels = _buildHumanSeatLabelMap(allSeats);
    final studentsSnap = await _firestore.collection('libraries').doc(libraryId).collection('students').get();
    final now = DateTime.now();
    final todayMid = DateTime(now.year, now.month, now.day);

    int expiringCount = 0;
    int frozenCount = 0;
    final rows = <List<String>>[];

    for (final doc in studentsSnap.docs) {
      final d = doc.data();
      final isFrozen = d['isFrozen'] == true;
      final endDate = _parseDate(d['planEndDate']);
      final status = (d['membershipStatus'] as String?)?.toLowerCase() ?? '';
      if (status == 'archived' || status == 'blocked') continue;

      int? daysLeft;
      if (endDate != null) {
        final endMid = DateTime(endDate.year, endDate.month, endDate.day);
        daysLeft = endMid.difference(todayMid).inDays;
      }

      final isExpiringSoon = daysLeft != null && daysLeft >= 0 && daysLeft <= 7;
      if (!isFrozen && !isExpiringSoon) continue;

      if (isFrozen) {
        frozenCount++;
      } else {
        expiringCount++;
      }

      rows.add([
        (d['name'] ?? 'Student').toString(),
        (d['phone'] ?? '').toString(),
        _formatFallbackSeat(d['seatId'], seatLabels),
        isFrozen ? 'FROZEN' : (daysLeft == 0 ? 'EXPIRES TODAY' : 'IN ${daysLeft}D'),
        isFrozen
            ? _formatDate(d['freezeEndDate'], includeTime: false)
            : _formatDate(d['planEndDate'], includeTime: false),
      ]);
    }

    return ReportPreviewData(
      reportKey: 'expiring_frozen',
      title: 'Expiring (7 Days) & Frozen Passes',
      subtitle: 'Upcoming renewals within 7 days and active study-leave passes',
      badgeText: 'Follow-Up',
      totalCount: rows.length,
      kpis: [
        ReportKpi(
          label: 'Expiring ≤ 7 Days',
          value: '$expiringCount',
          subtitle: 'Needs renewal nudge',
          icon: Icons.schedule_rounded,
          color: Colors.amber,
        ),
        ReportKpi(
          label: 'Frozen Passes',
          value: '$frozenCount',
          subtitle: 'On study leave',
          icon: Icons.ac_unit_rounded,
          color: Colors.lightBlue,
        ),
      ],
      headers: const ['Student Name', 'Phone', 'Desk', 'Status', 'End / Resume Date'],
      rows: rows,
    );
  }

  Future<ExportResult> exportExpiringAndFrozen({
    required String libraryId,
    required String libraryName,
  }) async {
    try {
      final preview = await fetchExpiringAndFrozenPreview(libraryId: libraryId);
      final buf = StringBuffer();
      buf.writeln(preview.headers.map(_escapeCsv).join(','));
      for (final r in preview.rows) {
        buf.writeln(r.map(_escapeCsv).join(','));
      }
      final fileName = _generateFileName(libraryName, 'expiring_frozen');
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(buf.toString())];
      await FileDownloadHelper.downloadFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );
      return ExportResult(success: true, count: preview.rows.length, fileName: fileName);
    } catch (e) {
      return ExportResult(success: false, count: 0, fileName: '', errorMessage: e.toString());
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // 10. AUDIT TRAIL & ACTIVITY LOG (PREVIEW & EXPORT)
  // ──────────────────────────────────────────────────────────────────────────
  Future<ReportPreviewData> fetchAuditLogPreview({
    required String libraryId,
    DateTimeRange? dateRange,
  }) async {
    final libRef = _firestore.collection('libraries').doc(libraryId);
    final results = await Future.wait<dynamic>([
      libRef.collection('audit_log').orderBy('timestamp', descending: true).limit(500).get(),
      libRef.collection('staff').get(),
      libRef.collection('students').get(),
      libRef.get(),
      _fetchAllSeats(libraryId),
    ]);

    final snap = results[0] as QuerySnapshot<Map<String, dynamic>>;
    final staffSnap = results[1] as QuerySnapshot<Map<String, dynamic>>;
    final studentsSnap = results[2] as QuerySnapshot<Map<String, dynamic>>;
    final libDoc = results[3] as DocumentSnapshot<Map<String, dynamic>>;
    final allSeats = results[4] as List<Map<String, dynamic>>;

    final seatLabels = _buildHumanSeatLabelMap(allSeats);
    final studentNames = <String, String>{};
    for (final sDoc in studentsSnap.docs) {
      final sName = (sDoc.data()['name'] ?? '').toString().trim();
      if (sName.isNotEmpty) studentNames[sDoc.id] = sName;
    }

    final actorNames = <String, String>{};
    final libData = libDoc.data();
    final ownerId = (libData?['ownerId'] ?? '').toString().trim();
    final ownerName = (libData?['ownerName'] ?? libData?['adminName'] ?? '').toString().trim();
    if (ownerId.isNotEmpty) {
      actorNames[ownerId] = ownerName.isNotEmpty ? '$ownerName (Owner)' : 'Library Owner';
    }
    for (final stDoc in staffSnap.docs) {
      final stData = stDoc.data();
      final uid = (stData['userId'] ?? stDoc.id).toString().trim();
      final name = (stData['name'] ?? stData['email'] ?? '').toString().trim();
      if (uid.isNotEmpty && name.isNotEmpty) actorNames[uid] = name;
    }

    bool looksLikeRawId(String val) {
      final v = val.trim();
      if (v.isEmpty) return true;
      if (v.contains('_r') && v.contains('_c')) return true;
      if (RegExp(r'^[A-Za-z0-9]{18,}$').hasMatch(v) && !v.contains(' ')) return true;
      return false;
    }

    final rows = <List<String>>[];
    for (final doc in snap.docs) {
      final d = doc.data();
      final dt = _parseDate(d['timestamp'] ?? d['createdAt']);
      if (!_isWithinRange(dt, dateRange)) continue;

      final entityType = (d['entityType'] ?? '').toString().trim();
      final entityId = (d['entityId'] ?? '').toString().trim();
      final details = d['details'] is Map ? Map<String, dynamic>.from(d['details'] as Map) : const <String, dynamic>{};
      final rawEntityName = (d['entityName'] ?? '').toString().trim();

      String target;
      if (entityType.toLowerCase() == 'seat') {
        target = seatLabels[entityId] ??
            SeatHelper.formatSeatLabel(
              seatId: entityId.isNotEmpty ? entityId : rawEntityName,
              rawLabel: rawEntityName.isNotEmpty ? rawEntityName : null,
            );
      } else if (rawEntityName.isNotEmpty && !looksLikeRawId(rawEntityName)) {
        target = rawEntityName;
      } else if ((details['studentName'] ?? '').toString().trim().isNotEmpty) {
        target = details['studentName'].toString().trim();
      } else if (studentNames.containsKey(entityId)) {
        target = studentNames[entityId]!;
      } else if (seatLabels.containsKey(entityId)) {
        target = seatLabels[entityId]!;
      } else if ((d['summary'] ?? '').toString().trim().isNotEmpty) {
        target = d['summary'].toString().trim();
      } else if (entityId.isNotEmpty && !looksLikeRawId(entityId)) {
        target = entityId;
      } else {
        target = entityType.isNotEmpty ? '${entityType[0].toUpperCase()}${entityType.substring(1)} Record' : 'System Event';
      }

      final rawUid = (d['userId'] ?? '').toString().trim();
      final rawActor = (d['actorName'] ?? d['actor'] ?? d['performedBy'] ?? '').toString().trim();
      final rawEmail = (d['userEmail'] ?? '').toString().trim();
      final actor = (rawActor.isNotEmpty && !looksLikeRawId(rawActor))
          ? rawActor
          : (actorNames[rawUid] ?? (rawEmail.isNotEmpty ? rawEmail : 'Admin'));

      rows.add([
        _formatDate(d['timestamp'] ?? d['createdAt']),
        (d['action'] ?? '').toString().toUpperCase(),
        entityType,
        target,
        actor,
      ]);
    }

    return ReportPreviewData(
      reportKey: 'audit_log',
      title: 'Audit Trail & Activity Log',
      subtitle: 'Security & operational history (seat releases, voids, refunds, restores)',
      badgeText: 'Audit Log',
      totalCount: rows.length,
      kpis: [
        ReportKpi(
          label: 'Audit Events',
          value: '${rows.length}',
          subtitle: 'Within selected period',
          icon: Icons.history_edu_rounded,
          color: Colors.purple,
        ),
      ],
      headers: const ['Timestamp', 'Action', 'Entity', 'Target', 'Actor'],
      rows: rows,
    );
  }

  Future<ExportResult> exportAuditLog({
    required String libraryId,
    required String libraryName,
    DateTimeRange? dateRange,
  }) async {
    try {
      final preview = await fetchAuditLogPreview(libraryId: libraryId, dateRange: dateRange);
      final buf = StringBuffer();
      buf.writeln(preview.headers.map(_escapeCsv).join(','));
      for (final r in preview.rows) {
        buf.writeln(r.map(_escapeCsv).join(','));
      }
      final fileName = _generateFileName(libraryName, 'audit_log');
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(buf.toString())];
      await FileDownloadHelper.downloadFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );
      return ExportResult(success: true, count: preview.rows.length, fileName: fileName);
    } catch (e) {
      return ExportResult(success: false, count: 0, fileName: '', errorMessage: e.toString());
    }
  }
}
