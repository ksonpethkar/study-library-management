import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/core/utils/firestore_parse.dart';

enum ReceiptStatus { active, voided }

class ReceiptModel {
  final String id;
  final String libraryId;
  final String receiptNumber;
  final String studentId;
  final String? studentUserId;
  final String planId;
  final double amount;
  final String paymentMethod;
  final DateTime validFrom;
  final DateTime validTo;
  final String? pdfUrl;
  final Map<String, dynamic> customFields;
  final double? totalFee;
  final double? paidAmount;
  final double? remainingDue;
  final int? installmentNumber;
  final double? securityDeposit; // Refundable security deposit collected
  final bool isDepositRefunded;
  final DateTime? depositRefundedAt;
  final bool isGstInvoice;
  final String? gstin;
  final String? sacCode;
  final double? taxableAmount;
  final double? cgstAmount;
  final double? sgstAmount;
  final double? igstAmount;
  final double? gstRate;
  final ReceiptStatus status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  ReceiptModel({
    required this.id,
    required this.libraryId,
    required this.receiptNumber,
    required this.studentId,
    this.studentUserId,
    required this.planId,
    required this.amount,
    required this.paymentMethod,
    required this.validFrom,
    required this.validTo,
    this.pdfUrl,
    required this.customFields,
    this.totalFee,
    this.paidAmount,
    this.remainingDue,
    this.installmentNumber,
    this.securityDeposit,
    this.isDepositRefunded = false,
    this.depositRefundedAt,
    this.isGstInvoice = false,
    this.gstin,
    this.sacCode,
    this.taxableAmount,
    this.cgstAmount,
    this.sgstAmount,
    this.igstAmount,
    this.gstRate,
    required this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  bool get isVoided => status == ReceiptStatus.voided || deletedAt != null;

  factory ReceiptModel.fromJson(Map<String, dynamic> json) {
    return ReceiptModel(
      id: FirestoreParse.str(json['id']),
      libraryId: FirestoreParse.str(json['libraryId']),
      receiptNumber: FirestoreParse.str(json['receiptNumber']),
      studentId: FirestoreParse.str(json['studentId']),
      studentUserId: FirestoreParse.nullableStr(json['studentUserId']),
      planId: FirestoreParse.str(json['planId']),
      amount: FirestoreParse.doubleVal(json['amount']),
      totalFee: FirestoreParse.nullableDouble(json['totalFee']),
      paidAmount: FirestoreParse.nullableDouble(json['paidAmount']),
      remainingDue: FirestoreParse.nullableDouble(json['remainingDue']),
      installmentNumber: FirestoreParse.nullableInt(json['installmentNumber']),
      securityDeposit: FirestoreParse.nullableDouble(json['securityDeposit'] ?? json['securityDepositAmount']),
      isDepositRefunded: FirestoreParse.boolVal(json['isDepositRefunded']),
      depositRefundedAt: FirestoreParse.date(json['depositRefundedAt']),
      isGstInvoice: FirestoreParse.boolVal(json['isGstInvoice']) || FirestoreParse.boolVal(json['isTaxInvoice']),
      gstin: FirestoreParse.nullableStr(json['gstin']),
      sacCode: FirestoreParse.nullableStr(json['sacCode']),
      taxableAmount: FirestoreParse.nullableDouble(json['taxableAmount']),
      cgstAmount: FirestoreParse.nullableDouble(json['cgstAmount']),
      sgstAmount: FirestoreParse.nullableDouble(json['sgstAmount']),
      igstAmount: FirestoreParse.nullableDouble(json['igstAmount']),
      gstRate: FirestoreParse.nullableDouble(json['gstRate']),
      paymentMethod: json['paymentMethod'] as String? ?? '',
      validFrom: _parseDate(json['validFrom']) ?? DateTime.now(),
      validTo: _parseDate(json['validTo']) ?? DateTime.now(),
      pdfUrl: json['pdfUrl'] as String?,
      customFields: (json['customFields'] as Map<String, dynamic>?) ?? {},
      status: _parseReceiptStatus(json['status'] as String?),
      createdAt: _parseDate(json['createdAt']),
      updatedAt: _parseDate(json['updatedAt']),
      deletedAt: _parseDate(json['deletedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'libraryId': libraryId,
      'receiptNumber': receiptNumber,
      'studentId': studentId,
      if (studentUserId != null) 'studentUserId': studentUserId,
      'planId': planId,
      'amount': amount,
      if (totalFee != null) 'totalFee': totalFee,
      if (paidAmount != null) 'paidAmount': paidAmount,
      if (remainingDue != null) 'remainingDue': remainingDue,
      if (installmentNumber != null) 'installmentNumber': installmentNumber,
      if (securityDeposit != null) 'securityDeposit': securityDeposit,
      'isDepositRefunded': isDepositRefunded,
      if (depositRefundedAt != null) 'depositRefundedAt': depositRefundedAt!.toIso8601String(),
      'paymentMethod': paymentMethod,
      'isGstInvoice': isGstInvoice,
      if (gstin != null) 'gstin': gstin,
      if (sacCode != null) 'sacCode': sacCode,
      if (taxableAmount != null) 'taxableAmount': taxableAmount,
      if (cgstAmount != null) 'cgstAmount': cgstAmount,
      if (sgstAmount != null) 'sgstAmount': sgstAmount,
      if (igstAmount != null) 'igstAmount': igstAmount,
      if (gstRate != null) 'gstRate': gstRate,
      'validFrom': validFrom.toIso8601String(),
      'validTo': validTo.toIso8601String(),
      if (pdfUrl != null) 'pdfUrl': pdfUrl,
      'customFields': customFields,
      'status': status.name,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
      if (deletedAt != null) 'deletedAt': deletedAt!.toIso8601String(),
    };
  }

  ReceiptModel copyWith({
    String? id,
    String? libraryId,
    String? receiptNumber,
    String? studentId,
    String? studentUserId,
    String? planId,
    double? amount,
    double? totalFee,
    double? paidAmount,
    double? remainingDue,
    int? installmentNumber,
    double? securityDeposit,
    bool? isDepositRefunded,
    DateTime? depositRefundedAt,
    bool? isGstInvoice,
    String? gstin,
    String? sacCode,
    double? taxableAmount,
    double? cgstAmount,
    double? sgstAmount,
    double? igstAmount,
    double? gstRate,
    String? paymentMethod,
    DateTime? validFrom,
    DateTime? validTo,
    String? pdfUrl,
    Map<String, dynamic>? customFields,
    ReceiptStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) {
    return ReceiptModel(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      receiptNumber: receiptNumber ?? this.receiptNumber,
      studentId: studentId ?? this.studentId,
      studentUserId: studentUserId ?? this.studentUserId,
      planId: planId ?? this.planId,
      amount: amount ?? this.amount,
      totalFee: totalFee ?? this.totalFee,
      paidAmount: paidAmount ?? this.paidAmount,
      remainingDue: remainingDue ?? this.remainingDue,
      installmentNumber: installmentNumber ?? this.installmentNumber,
      securityDeposit: securityDeposit ?? this.securityDeposit,
      isDepositRefunded: isDepositRefunded ?? this.isDepositRefunded,
      depositRefundedAt: depositRefundedAt ?? this.depositRefundedAt,
      isGstInvoice: isGstInvoice ?? this.isGstInvoice,
      gstin: gstin ?? this.gstin,
      sacCode: sacCode ?? this.sacCode,
      taxableAmount: taxableAmount ?? this.taxableAmount,
      cgstAmount: cgstAmount ?? this.cgstAmount,
      sgstAmount: sgstAmount ?? this.sgstAmount,
      igstAmount: igstAmount ?? this.igstAmount,
      gstRate: gstRate ?? this.gstRate,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      validFrom: validFrom ?? this.validFrom,
      validTo: validTo ?? this.validTo,
      pdfUrl: pdfUrl ?? this.pdfUrl,
      customFields: customFields ?? this.customFields,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  static ReceiptStatus _parseReceiptStatus(String? s) {
    switch (s) {
      case 'voided':
        return ReceiptStatus.voided;
      case 'active':
      default:
        return ReceiptStatus.active;
    }
  }

  static DateTime? _parseDate(dynamic date) {
    if (date == null) return null;
    if (date is DateTime) return date;
    if (date is Timestamp) return date.toDate();
    if (date is int) return DateTime.fromMillisecondsSinceEpoch(date);
    if (date is String) return DateTime.tryParse(date);
    try {
      return (date as dynamic).toDate();
    } catch (_) { /* intentionally silent */ }
    return null;
  }
}
