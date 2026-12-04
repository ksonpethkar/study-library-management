import 'package:cloud_firestore/cloud_firestore.dart';

enum WalletTxType {
  adminAdjustment,
  dateAdjustmentRefund,
  renewalApplied,
  planChangeCredit,
  earlyExitRefund,
  reversal,
}

class WalletTransactionModel {
  final String id;
  final String libraryId;
  final String studentId;
  final WalletTxType type;
  final double amountDelta;
  final double balanceAfter;
  final String title;
  final String? reason;
  final String? actorName;
  final String? sourceId;
  final bool isDeleted;
  final DateTime? deletedAt;
  final DateTime? createdAt;

  const WalletTransactionModel({
    required this.id,
    required this.libraryId,
    required this.studentId,
    required this.type,
    required this.amountDelta,
    required this.balanceAfter,
    required this.title,
    this.reason,
    this.actorName,
    this.sourceId,
    this.isDeleted = false,
    this.deletedAt,
    this.createdAt,
  });

  bool get isCredit => amountDelta >= 0;
  bool get isAdminAdjusted => type == WalletTxType.adminAdjustment;

  static WalletTxType _parseType(String? raw) {
    for (final t in WalletTxType.values) {
      if (t.name == raw) return t;
    }
    return WalletTxType.adminAdjustment;
  }

  static DateTime? _parseDate(dynamic v) {
    if (v is Timestamp) return v.toDate();
    if (v is String) return DateTime.tryParse(v);
    if (v is DateTime) return v;
    return null;
  }

  factory WalletTransactionModel.fromJson(Map<String, dynamic> json, {String? docId}) {
    return WalletTransactionModel(
      id: (docId ?? json['id'] ?? '').toString(),
      libraryId: (json['libraryId'] ?? '').toString(),
      studentId: (json['studentId'] ?? '').toString(),
      type: _parseType(json['type']?.toString()),
      amountDelta: (json['amountDelta'] as num?)?.toDouble() ?? 0.0,
      balanceAfter: (json['balanceAfter'] as num?)?.toDouble() ?? 0.0,
      title: (json['title'] ?? 'Wallet Update').toString(),
      reason: json['reason']?.toString(),
      actorName: json['actorName']?.toString(),
      sourceId: json['sourceId']?.toString(),
      isDeleted: json['isDeleted'] == true,
      deletedAt: _parseDate(json['deletedAt']),
      createdAt: _parseDate(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'libraryId': libraryId,
      'studentId': studentId,
      'type': type.name,
      'amountDelta': amountDelta,
      'balanceAfter': balanceAfter,
      'title': title,
      if (reason != null && reason!.trim().isNotEmpty) 'reason': reason!.trim(),
      if (actorName != null && actorName!.trim().isNotEmpty) 'actorName': actorName!.trim(),
      if (sourceId != null && sourceId!.trim().isNotEmpty) 'sourceId': sourceId!.trim(),
      'isDeleted': isDeleted,
      if (deletedAt != null) 'deletedAt': Timestamp.fromDate(deletedAt!),
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }
}
