import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/utils/file_download_helper.dart';
import 'package:study_library/core/widgets/empty_state_widget.dart';
import 'package:study_library/l10n/app_localizations.dart';

class AuditLogScreen extends ConsumerStatefulWidget {
  const AuditLogScreen({super.key});

  @override
  ConsumerState<AuditLogScreen> createState() => _AuditLogScreenState();
}

class _AuditLogScreenState extends ConsumerState<AuditLogScreen> {
  static const int _pageSize = 100;

  String _selectedCategory = 'all';
  String _selectedDateRange = 'all'; // all, today, 7d, month
  String _searchQuery = '';
  int _currentLimit = _pageSize;
  final TextEditingController _searchController = TextEditingController();
  String? _streamLibraryId;
  int? _streamLimit;
  Stream<QuerySnapshot<Map<String, dynamic>>>? _auditStream;

  Stream<QuerySnapshot<Map<String, dynamic>>> _getAuditStream(String libraryId, int limit) {
    if (_streamLibraryId == libraryId && _streamLimit == limit && _auditStream != null) {
      return _auditStream!;
    }
    _streamLibraryId = libraryId;
    _streamLimit = limit;
    _auditStream = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('audit_log')
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots();
    return _auditStream!;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _getActionBadgeText(String action) {
    action = action.toLowerCase();
    if (action == 'created' || action == 'add') return 'CREATED';
    if (action == 'deleted' || action == 'remove') return 'DELETED';
    if (action == 'updated' || action == 'edit') return 'UPDATED';
    if (action == 'restored') return 'RESTORED';
    if (action == 'login') return 'LOGIN';
    if (action == 'logout') return 'LOGOUT';
    if (action == 'approved') return 'APPROVED';
    if (action == 'rejected') return 'REJECTED';
    if (action == 'voided') return 'VOIDED';
    if (action == 'exported') return 'EXPORT';
    if (action == 'imported') return 'RESTORE';
    return action.toUpperCase();
  }

  Color _getActionColor(String action, bool isDark) {
    action = action.toLowerCase();
    if (action == 'created' || action == 'add' || action == 'approved') {
      return isDark ? const Color(0xFF81C784) : const Color(0xFF2E7D32);
    }
    if (action == 'deleted' ||
        action == 'remove' ||
        action == 'rejected' ||
        action == 'voided') {
      return isDark ? const Color(0xFFE57373) : const Color(0xFFC62828);
    }
    if (action == 'updated' || action == 'edit') {
      return isDark ? const Color(0xFFFFB74D) : const Color(0xFFEF6C00);
    }
    if (action == 'restored') {
      return isDark ? const Color(0xFF4DB6AC) : const Color(0xFF00897B);
    }
    if (action == 'login' || action == 'logout') {
      return isDark ? const Color(0xFF64B5F6) : const Color(0xFF1565C0);
    }
    if (action == 'exported' || action == 'imported') {
      return isDark ? const Color(0xFFBA68C8) : const Color(0xFF6A1B9A);
    }
    return isDark ? Colors.grey.shade400 : Colors.blueGrey;
  }

  Color _getActionBgColor(String action, bool isDark) {
    final base = _getActionColor(action, isDark);
    return base.withValues(alpha: isDark ? 0.2 : 0.12);
  }

  DateTime? _parseTimestamp(dynamic rawTime) {
    if (rawTime is Timestamp) return rawTime.toDate();
    if (rawTime is String) return DateTime.tryParse(rawTime);
    if (rawTime is DateTime) return rawTime;
    return null;
  }

  String _formatActorDisplay(Map<String, dynamic> log) {
    final actorName = (log['actorName'] ?? log['userName'] ?? '').toString().trim();
    final actorRole = (log['actorRole'] ?? '').toString().trim();
    final email = (log['userEmail'] ?? '').toString().trim();
    final platform = (log['platform'] ?? '').toString().trim();

    final base = actorName.isNotEmpty
        ? (actorRole.isNotEmpty ? '$actorName ($actorRole)' : actorName)
        : (email.isNotEmpty ? email : 'Admin');
    return platform.isNotEmpty ? '$base • $platform' : base;
  }

  String _formatHeadline(Map<String, dynamic> log) {
    final summary = log['summary']?.toString().trim();
    if (summary != null && summary.isNotEmpty) return summary;

    final action = (log['action'] ?? '').toString().toLowerCase();
    final entityType = (log['entityType'] ?? '').toString().toLowerCase();
    final entityName = log['entityName']?.toString().trim();
    final details = log['details'] is Map<String, dynamic>
        ? log['details'] as Map<String, dynamic>
        : <String, dynamic>{};

    if (entityType == 'receipt') {
      final recNum = (details['receiptNumber'] ?? entityName ?? '').toString();
      final amt = details['amount'] != null ? '₹${details['amount']}' : '';
      if (action == 'voided') {
        return 'Voided Receipt #${recNum.isNotEmpty ? recNum : ""} ${amt.isNotEmpty ? "($amt)" : ""}'.trim();
      }
      if (action == 'deleted') {
        return 'Deleted Fee Receipt #${recNum.isNotEmpty ? recNum : ""} ${amt.isNotEmpty ? "($amt)" : ""}'.trim();
      }
      if (action == 'created') {
        return 'Generated Fee Receipt #${recNum.isNotEmpty ? recNum : ""} ${amt.isNotEmpty ? "($amt)" : ""}'.trim();
      }
      return 'Receipt #${recNum.isNotEmpty ? recNum : ""} ($action)'.trim();
    }

    if (entityType == 'payment') {
      final sName = (entityName ?? details['studentName'] ?? '').toString();
      final amt = details['amount'] ?? details['voidedAmount'] ?? details['deletedAmount'] ?? '';
      final amtStr = amt.toString().isNotEmpty ? '₹$amt' : '';
      final event = details['event']?.toString() ?? action;
      final forWho = sName.isNotEmpty ? ' for $sName' : '';
      if (action == 'voided' || event == 'payment_voided') {
        return 'Voided Payment $amtStr$forWho'.trim();
      }
      if (action == 'deleted') return 'Deleted Payment Record $amtStr$forWho'.trim();
      if (action == 'created') return 'Recorded Payment $amtStr$forWho'.trim();
      return 'Payment Updated $amtStr$forWho'.trim();
    }

    if (entityType == 'expense') {
      final title = (entityName ?? details['title'] ?? 'Expense').toString();
      final amt = details['amount'] != null ? ' (₹${details['amount']})' : '';
      if (action == 'created') return 'Added Expense: $title$amt';
      if (action == 'deleted') return 'Deleted Expense: $title$amt';
      return 'Updated Expense: $title$amt';
    }

    if (entityType == 'recyclebin') {
      final name = (entityName ?? details['displayName'] ?? 'Item').toString();
      return 'Permanently Deleted $name from Recycle Bin';
    }

    if (entityType == 'student') {
      final name = (entityName?.isNotEmpty == true
              ? entityName
              : details['name'] ?? details['studentName'] ?? 'Student')
          .toString();
      if (action == 'created') return 'Enrolled Student: $name';
      if (action == 'deleted') return 'Moved Student to Recycle Bin: $name';
      if (action == 'restored') return 'Restored Student from Bin: $name';
      if (details['seatAssigned'] == true) return 'Assigned Seat to $name';
      return 'Updated Student: $name';
    }

    if (entityType == 'seat' || entityType == 'section') {
      final rawLabel = (entityName ?? details['seatId'] ?? details['sectionName'] ?? '').toString().trim();
      final cleanLabel = rawLabel.replaceFirst(RegExp(r'^(Seat\s*#*|#)+', caseSensitive: false), '').trim();
      if (action == 'updated') return 'Updated Seat / Layout ${cleanLabel.isNotEmpty ? "#$cleanLabel" : ""}';
      if (action == 'created') return 'Created Seat / Section ${cleanLabel.isNotEmpty ? cleanLabel : ""}';
      return '$action Seat $cleanLabel'.trim();
    }

    if (action == 'login') {
      final email = details['email'] ?? log['userEmail'] ?? 'Admin';
      return 'Admin Login: $email';
    }

    if (entityType == 'request') {
      final sName = (entityName ?? details['studentName'] ?? 'Student').toString();
      final reqType = (details['requestType'] ?? details['type'] ?? '').toString();
      final typeTag = reqType.isNotEmpty ? ' ($reqType)' : '';
      if (action == 'approved') return 'Approved Request$typeTag for $sName';
      if (action == 'rejected') return 'Rejected Request$typeTag for $sName';
      return 'Request$typeTag: $sName ($action)';
    }

    if (action == 'exported') {
      final exportType = (details['type'] ?? 'Backup').toString();
      return 'Exported $exportType';
    }
    if (action == 'imported') return 'Restored Data from Backup File';

    final message = log['message']?.toString();
    if (message != null && message.isNotEmpty) return message;

    final capAction = action.isNotEmpty ? action[0].toUpperCase() + action.substring(1) : 'Action';
    final capEntity = entityType.isNotEmpty ? entityType[0].toUpperCase() + entityType.substring(1) : '';
    return '$capAction $capEntity ${entityName ?? ""}'.trim();
  }

  String? _resolveStudentId(Map<String, dynamic> log) {
    final action = (log['action'] ?? '').toString().toLowerCase();
    final entityType = (log['entityType'] ?? '').toString().toLowerCase();
    if (action == 'deleted' && (entityType == 'student' || entityType == 'recyclebin')) {
      return null;
    }
    final details = log['details'] is Map<String, dynamic>
        ? log['details'] as Map<String, dynamic>
        : const <String, dynamic>{};
    if (entityType == 'student' && (log['entityId']?.toString().isNotEmpty ?? false)) {
      return log['entityId'].toString();
    }
    final createdId = details['createdStudentId']?.toString();
    if (createdId != null && createdId.isNotEmpty) return createdId;
    final detailStuId = details['studentId']?.toString();
    if (detailStuId != null && detailStuId.isNotEmpty) return detailStuId;
    return null;
  }

  Future<void> _exportCsv(List<Map<String, dynamic>> logs) async {
    final l10n = AppLocalizations.of(context);
    if (logs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n?.auditNoRecords ?? 'No audit records found')),
      );
      return;
    }

    String esc(String v) => '"${v.replaceAll('"', '""')}"';
    final buffer = StringBuffer();
    buffer.writeln('Timestamp,Action,Category,Summary,Actor,Role,Email,Platform,RecordId,Reason');
    for (final log in logs) {
      final dt = _parseTimestamp(log['timestamp']);
      final ts = dt != null ? DateFormat('yyyy-MM-dd HH:mm:ss').format(dt) : '';
      final action = _getActionBadgeText((log['action'] ?? '').toString());
      final category = (log['entityType'] ?? '').toString().toUpperCase();
      final summary = _formatHeadline(log);
      final actor = (log['actorName'] ?? '').toString();
      final role = (log['actorRole'] ?? '').toString();
      final email = (log['userEmail'] ?? '').toString();
      final platform = (log['platform'] ?? '').toString();
      final recordId = (log['entityId'] ?? '').toString();
      final reason = (log['reason'] ?? log['details']?['reason'] ?? '').toString();
      buffer.writeln([
        esc(ts),
        esc(action),
        esc(category),
        esc(summary),
        esc(actor),
        esc(role),
        esc(email),
        esc(platform),
        esc(recordId),
        esc(reason),
      ].join(','));
    }

    final fileName = 'audit_log_${DateFormat('yyyyMMdd_HHmm').format(DateTime.now())}.csv';
    await FileDownloadHelper.downloadFile(
      fileName: fileName,
      bytes: utf8.encode(buffer.toString()),
      mimeType: 'text/csv',
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Exported ${logs.length} audit records ($fileName)')),
      );
    }
  }

  void _showLogDetailsSheet(BuildContext context, Map<String, dynamic> log) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final action = (log['action'] ?? '').toString();
    final badgeColor = _getActionColor(action, isDark);
    final badgeBg = _getActionBgColor(action, isDark);
    final headline = _formatHeadline(log);

    final dt = _parseTimestamp(log['timestamp']);
    final formattedTime = dt != null
        ? DateFormat('dd MMMM yyyy, hh:mm:ss a').format(dt)
        : 'Unknown date';

    final actorName = (log['actorName'] ?? '').toString().trim();
    final actorRole = (log['actorRole'] ?? '').toString().trim();
    final email = (log['userEmail'] ?? log['userName'] ?? 'Admin').toString().trim();
    final actorLine = actorName.isNotEmpty
        ? '$actorName${actorRole.isNotEmpty ? " ($actorRole)" : ""}${email.isNotEmpty ? "\n$email" : ""}'
        : email;

    final platform = (log['platform'] ?? '').toString().trim();
    final entityType = (log['entityType'] ?? '').toString();
    final entityId = (log['entityId'] ?? '').toString();
    final reason = (log['reason'] ?? log['details']?['reason'] ?? '').toString().trim();
    final changes = log['changes'] is Map
        ? Map<String, dynamic>.from(log['changes'] as Map)
        : null;
    final details = log['details'] is Map<String, dynamic>
        ? log['details'] as Map<String, dynamic>
        : null;
    final targetStudentId = _resolveStudentId(log);

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: DraggableScrollableSheet(
            initialChildSize: 0.65,
            minChildSize: 0.4,
            maxChildSize: 0.92,
            expand: false,
            builder: (_, scrollCtrl) => ListView(
              controller: scrollCtrl,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: badgeColor, width: 1.2),
                      ),
                      child: Text(
                        _getActionBadgeText(action),
                        style: TextStyle(
                          color: badgeColor,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        formattedTime,
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                    ),
                    if (platform.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white10 : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          platform,
                          style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  headline,
                  style: const TextStyle(fontSize: 17.5, fontWeight: FontWeight.bold),
                ),
                if (reason.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: badgeColor.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: badgeColor.withValues(alpha: 0.3)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.notes_rounded, size: 16, color: badgeColor),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${l10n?.auditReason ?? 'Reason / Note'}: $reason',
                            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                const Divider(),
                const SizedBox(height: 6),
                _buildDetailRow(
                  l10n?.auditPerformedBy ?? 'Performed By',
                  actorLine,
                  icon: Icons.person_outline,
                ),
                if (entityType.isNotEmpty)
                  _buildDetailRow(
                    l10n?.auditCategory ?? 'Entity Category',
                    entityType.toUpperCase(),
                    icon: Icons.category_outlined,
                  ),
                if (entityId.isNotEmpty)
                  _buildDetailRow(
                    l10n?.auditRecordId ?? 'Entity Record ID',
                    entityId,
                    icon: Icons.tag_rounded,
                  ),
                if (changes != null && changes.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    l10n?.auditChangesDiff ?? 'Changes (Before → After)',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF282828) : const Color(0xFFF7F7F7),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: isDark ? Colors.white12 : Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: changes.entries.map((entry) {
                        final diff = entry.value is Map
                            ? Map<String, dynamic>.from(entry.value as Map)
                            : const <String, dynamic>{};
                        final fromVal = _formatDiffValue(diff['from']);
                        final toVal = _formatDiffValue(diff['to']);
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _formatDetailKey(entry.key),
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Flexible(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: Colors.red.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        fromVal,
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          color: Colors.redAccent,
                                          decoration: TextDecoration.lineThrough,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 6),
                                    child: Icon(Icons.arrow_forward_rounded, size: 14, color: Colors.grey),
                                  ),
                                  Flexible(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: Colors.green.withValues(alpha: 0.14),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        toVal,
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w600,
                                          color: isDark ? Colors.greenAccent : Colors.green.shade800,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
                Builder(builder: (_) {
                  final visibleEntries = (details?.entries ??
                          const Iterable<MapEntry<String, dynamic>>.empty())
                      .where((e) =>
                          e.key != 'libraryId' &&
                          e.value != null &&
                          '${e.value}'.trim().isNotEmpty)
                      .toList();
                  if (visibleEntries.isEmpty) return const SizedBox.shrink();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      Text(
                        l10n?.auditDetailsTitle ?? 'Operation Summary & Details',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF282828) : const Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isDark ? Colors.white12 : Colors.grey.shade300,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: visibleEntries.map((e) {
                            final label = _formatDetailKey(e.key);
                            final valStr = e.value is bool
                                ? (e.value == true ? 'Yes' : 'No')
                                : '${e.value}';
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 124,
                                    child: Text(
                                      label,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      valStr,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  );
                }),
                const SizedBox(height: 20),
                if (targetStudentId != null) ...[
                  FilledButton.icon(
                    icon: const Icon(Icons.person_search_rounded, size: 18),
                    label: Text(l10n?.auditOpenStudent ?? 'Open Student Profile'),
                    onPressed: () {
                      Navigator.pop(ctx);
                      context.push('/admin/students/$targetStudentId');
                    },
                  ),
                  const SizedBox(height: 8),
                ],
                FilledButton.tonalIcon(
                  icon: const Icon(Icons.check, size: 18),
                  label: Text(l10n?.close ?? 'Close'),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDiffValue(dynamic val) {
    if (val == null) return '—';
    final str = val.toString().trim();
    if (str.isEmpty) return '—';
    final dt = DateTime.tryParse(str);
    if (dt != null && str.contains('T')) {
      return DateFormat('dd MMM yyyy').format(dt);
    }
    return str;
  }

  String _formatDetailKey(String key) {
    const known = {
      'studentName': 'Student Name',
      'studentId': 'Student ID',
      'createdStudentId': 'Student ID',
      'phone': 'Phone',
      'email': 'Email',
      'membershipNumber': 'Membership #',
      'releasedSeat': 'Released Seat',
      'seatId': 'Desk / Seat',
      'movedToRecycleBin': 'Moved to Recycle Bin',
      'permanentDelete': 'Permanent Delete',
      'amount': 'Amount (₹)',
      'voidedAmount': 'Voided Amount (₹)',
      'oldAmount': 'Previous Amount (₹)',
      'newAmount': 'New Amount (₹)',
      'receiptNumber': 'Receipt #',
      'paymentMethod': 'Payment Method',
      'method': 'Payment Method',
      'requestType': 'Request Type',
      'rejectionReason': 'Rejection Reason',
      'planName': 'Plan Name',
      'planStartDate': 'Plan Start',
      'planEndDate': 'Plan End',
      'membershipStatus': 'Status',
      'pendingDueBalance': 'Pending Dues (₹)',
      'walletBalance': 'Wallet Credit (₹)',
      'title': 'Title',
      'category': 'Category',
      'itemType': 'Item Type',
      'displayName': 'Item Name',
    };
    if (known.containsKey(key)) return known[key]!;
    final spaced = key
        .replaceAllMapped(RegExp(r'([A-Z])'), (m) => ' ${m.group(1)}')
        .replaceAll('_', ' ')
        .trim();
    if (spaced.isEmpty) return key;
    return spaced[0].toUpperCase() + spaced.substring(1);
  }

  Widget _buildDetailRow(String label, String value, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(icon, size: 16, color: Colors.grey.shade600),
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 11.5, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool _matchesDateRange(DateTime? dt) {
    if (_selectedDateRange == 'all') return true;
    if (dt == null) return false;
    final now = DateTime.now();
    if (_selectedDateRange == 'today') {
      return dt.year == now.year && dt.month == now.month && dt.day == now.day;
    }
    if (_selectedDateRange == '7d') {
      return dt.isAfter(now.subtract(const Duration(days: 7)));
    }
    if (_selectedDateRange == 'month') {
      return dt.year == now.year && dt.month == now.month;
    }
    return true;
  }

  bool _matchesCategory(Map<String, dynamic> log) {
    final action = (log['action'] ?? '').toString().toLowerCase();
    final entityType = (log['entityType'] ?? '').toString().toLowerCase();
    switch (_selectedCategory) {
      case 'student':
        return entityType == 'student' || action.contains('student');
      case 'receipt':
        return entityType == 'receipt' ||
            entityType == 'payment' ||
            entityType == 'expense' ||
            action.contains('receipt');
      case 'seat':
        return entityType == 'seat' ||
            entityType == 'section' ||
            action.contains('seat') ||
            log['details']?['seatId'] != null ||
            log['details']?['sectionId'] != null;
      case 'request':
        return entityType == 'request';
      case 'staff':
        return entityType == 'staff' || action == 'login' || action == 'logout';
      case 'system':
        return action == 'exported' ||
            action == 'imported' ||
            entityType == 'settings' ||
            entityType == 'recyclebin' ||
            entityType == 'plan' ||
            entityType == 'announcement';
      default:
        return true;
    }
  }

  bool _matchesSearch(Map<String, dynamic> log) {
    if (_searchQuery.isEmpty) return true;
    final headline = _formatHeadline(log).toLowerCase();
    final actor = _formatActorDisplay(log).toLowerCase();
    final email = (log['userEmail'] ?? '').toString().toLowerCase();
    final action = (log['action'] ?? '').toString().toLowerCase();
    final entityType = (log['entityType'] ?? '').toString().toLowerCase();
    final entityId = (log['entityId'] ?? '').toString().toLowerCase();
    final reason = (log['reason'] ?? '').toString().toLowerCase();
    final detailsStr = (log['details']?.toString() ?? '').toLowerCase();
    final changesStr = (log['changes']?.toString() ?? '').toLowerCase();

    return headline.contains(_searchQuery) ||
        actor.contains(_searchQuery) ||
        email.contains(_searchQuery) ||
        action.contains(_searchQuery) ||
        entityType.contains(_searchQuery) ||
        entityId.contains(_searchQuery) ||
        reason.contains(_searchQuery) ||
        detailsStr.contains(_searchQuery) ||
        changesStr.contains(_searchQuery);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final libraryId = ref.watch(currentLibraryIdProvider) ?? '';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (libraryId.isEmpty) {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          context.canPop() ? context.pop() : context.go(Routes.adminHome);
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Back',
              onPressed: () => context.canPop() ? context.pop() : context.go(Routes.adminHome),
            ),
            title: Text(AppLocalizations.of(context)?.auditTrailLog ?? 'Audit Trail & Activity Log'),
          ),
          body: const Center(child: Text('Library not loaded')),
        ),
      );
    }

    final stream = _getAuditStream(libraryId, _currentLimit);

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: stream,
      builder: (context, snapshot) {
        final docs = snapshot.data?.docs ?? [];
        final logs = docs.map((d) => d.data()).toList();
        final filtered = logs.where((log) {
          final dt = _parseTimestamp(log['timestamp']);
          return _matchesDateRange(dt) && _matchesCategory(log) && _matchesSearch(log);
        }).toList();

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (didPop) return;
            context.canPop() ? context.pop() : context.go(Routes.adminHome);
          },
          child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Back',
              onPressed: () => context.canPop() ? context.pop() : context.go(Routes.adminHome),
            ),
            title: Text(AppLocalizations.of(context)?.auditTrailLog ?? 'Audit Trail & Activity Log'),
            actions: [
              IconButton(
                icon: const Icon(Icons.download_rounded),
                tooltip: l10n?.auditExportCsv ?? 'Export CSV',
                onPressed: () => _exportCsv(filtered),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: l10n?.auditSearchHint ??
                        'Search student, phone, receipt, desk, or staff...',
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 18),
                            onPressed: () {
                              setState(() {
                                _searchQuery = '';
                                _searchController.clear();
                              });
                            },
                          )
                        : null,
                    isDense: true,
                    filled: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (val) => setState(() => _searchQuery = val.trim().toLowerCase()),
                ),
              ),
            ),
          ),
          body: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Row(
                  children: [
                    _buildFilterChip(l10n?.auditFilterAll ?? 'All Events', 'all'),
                    const SizedBox(width: 8),
                    _buildFilterChip(l10n?.auditFilterStudents ?? 'Students', 'student'),
                    const SizedBox(width: 8),
                    _buildFilterChip(l10n?.auditFilterFees ?? 'Receipts & Fees', 'receipt'),
                    const SizedBox(width: 8),
                    _buildFilterChip(l10n?.auditFilterSeats ?? 'Seats & Layout', 'seat'),
                    const SizedBox(width: 8),
                    _buildFilterChip(l10n?.auditFilterRequests ?? 'Requests', 'request'),
                    const SizedBox(width: 8),
                    _buildFilterChip(l10n?.auditFilterStaff ?? 'Staff & Security', 'staff'),
                    const SizedBox(width: 8),
                    _buildFilterChip(l10n?.auditFilterSystem ?? 'System & Backup', 'system'),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
                child: Row(
                  children: [
                    _buildDateChip(l10n?.auditDateAll ?? 'All Dates', 'all'),
                    const SizedBox(width: 6),
                    _buildDateChip(l10n?.auditDateToday ?? 'Today', 'today'),
                    const SizedBox(width: 6),
                    _buildDateChip(l10n?.auditDate7Days ?? 'Last 7 Days', '7d'),
                    const SizedBox(width: 6),
                    _buildDateChip(l10n?.auditDateMonth ?? 'This Month', 'month'),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: Builder(
                  builder: (_) {
                    if (snapshot.connectionState == ConnectionState.waiting && docs.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (docs.isEmpty) {
                      return EmptyStateWidget(
                        icon: Icons.fact_check_outlined,
                        title: l10n?.auditNoRecords ?? 'No audit records found',
                        message: l10n?.auditNoRecordsSub ??
                            'All administrative actions, fee receipts, expenses, and seat changes appear here in real-time.',
                      );
                    }

                    if (filtered.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Text(
                            l10n?.auditNoRecords ?? 'No matching audit records for this filter.',
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ),
                      );
                    }

                    final hasMore = docs.length >= _currentLimit;
                    return ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: filtered.length + (hasMore ? 1 : 0),
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        if (index == filtered.length) {
                          return Padding(
                            padding: const EdgeInsets.all(16),
                            child: Center(
                              child: OutlinedButton.icon(
                                icon: const Icon(Icons.history_rounded, size: 18),
                                label: Text(l10n?.auditLoadMore ?? 'Load older logs'),
                                onPressed: () => setState(() => _currentLimit += _pageSize),
                              ),
                            ),
                          );
                        }

                        final log = filtered[index];
                        final action = (log['action'] ?? '').toString();
                        final headline = _formatHeadline(log);
                        final actorLine = _formatActorDisplay(log);
                        final dt = _parseTimestamp(log['timestamp']);
                        final formattedDate = dt != null
                            ? DateFormat('dd MMM yyyy, hh:mm a').format(dt)
                            : '';

                        final badgeColor = _getActionColor(action, isDark);
                        final badgeBg = _getActionBgColor(action, isDark);

                        return InkWell(
                          onTap: () => _showLogDetailsSheet(context, log),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: badgeBg,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: badgeColor, width: 1.2),
                                  ),
                                  child: Text(
                                    _getActionBadgeText(action),
                                    style: TextStyle(
                                      color: badgeColor,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.6,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        headline,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.person_outline,
                                            size: 13,
                                            color: Colors.grey.shade600,
                                          ),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              actorLine,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                color: Colors.grey.shade600,
                                              ),
                                            ),
                                          ),
                                          if (formattedDate.isNotEmpty) ...[
                                            const SizedBox(width: 8),
                                            Text(
                                              formattedDate,
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: Colors.grey.shade500,
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        );
      },
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _selectedCategory == value;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => setState(() => _selectedCategory = value),
      visualDensity: VisualDensity.compact,
    );
  }

  Widget _buildDateChip(String label, String value) {
    final isSelected = _selectedDateRange == value;
    return FilterChip(
      label: Text(label, style: const TextStyle(fontSize: 11.5)),
      selected: isSelected,
      onSelected: (_) => setState(() => _selectedDateRange = value),
      visualDensity: VisualDensity.compact,
      showCheckmark: false,
    );
  }
}
