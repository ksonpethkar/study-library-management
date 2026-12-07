import 'package:study_library/core/utils/firestore_parse.dart';

enum PaymentStatus { paid, partial, pending, overdue, refunded, voided, cancelled }

class PaymentModel {
  final String id;
  final String studentId;
  final String? studentUserId;
  final double amount;
  final String method;
  final String? methodDetails;
  final DateTime date;
  final String? referenceNumber;
  final String? screenshotUrl;
  final String? screenshotCompressed;
  final String? notes;
  final String? receiptId;
  final String? receiptNumber;
  final double? totalPlanFee;
  final double? powerSurchargeAmount;
  final double? remainingDue;
  final int? installmentNumber;
  final PaymentStatus status;
  final String? cancellationReason;
  final bool aggregateSyncedByClient;
  final DateTime createdAt;

  PaymentModel({
    required this.id,
    required this.studentId,
    this.studentUserId,
    required this.amount,
    required this.method,
    this.methodDetails,
    required this.date,
    this.referenceNumber,
    this.screenshotUrl,
    this.screenshotCompressed,
    this.notes,
    this.receiptId,
    this.receiptNumber,
    this.totalPlanFee,
    this.powerSurchargeAmount,
    this.remainingDue,
    this.installmentNumber,
    required this.status,
    this.cancellationReason,
    this.aggregateSyncedByClient = false,
    required this.createdAt,
  });

  bool get isVoided =>
      status == PaymentStatus.voided || status == PaymentStatus.cancelled;
  bool get isRefunded => status == PaymentStatus.refunded;
  double get netAmount {
    if (isVoided) return 0.0;
    if (isRefunded) return -amount.abs();
    return amount;
  }

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: FirestoreParse.str(json['id']),
      studentId: FirestoreParse.str(json['studentId']),
      studentUserId: FirestoreParse.nullableStr(json['studentUserId']),
      amount: FirestoreParse.doubleVal(json['amount']),
      totalPlanFee: FirestoreParse.nullableDouble(json['totalPlanFee']),
      powerSurchargeAmount: FirestoreParse.nullableDouble(json['powerSurchargeAmount']),
      remainingDue: FirestoreParse.nullableDouble(json['remainingDue']),
      installmentNumber: FirestoreParse.nullableInt(json['installmentNumber']),
      method: FirestoreParse.str(json['paymentMethod'] ?? json['method']),
      methodDetails: FirestoreParse.nullableStr(json['methodDetails']),
      date: FirestoreParse.date(json['date']) ?? DateTime.now(),
      referenceNumber: FirestoreParse.nullableStr(json['referenceNumber']),
      screenshotUrl: FirestoreParse.nullableStr(json['screenshotUrl']),
      screenshotCompressed: FirestoreParse.nullableStr(json['screenshotCompressed']),
      notes: FirestoreParse.nullableStr(json['notes']),
      receiptId: FirestoreParse.nullableStr(json['receiptId']),
      receiptNumber: FirestoreParse.nullableStr(json['receiptNumber'] ?? json['receiptNo']),
      status: _parsePaymentStatus(FirestoreParse.nullableStr(json['status'])),
      cancellationReason: FirestoreParse.nullableStr(json['cancellationReason'] ?? json['voidReason']),
      aggregateSyncedByClient: FirestoreParse.boolVal(json['aggregateSyncedByClient']),
      createdAt: FirestoreParse.date(json['createdAt']) ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'studentId': studentId,
      if (studentUserId != null) 'studentUserId': studentUserId,
      'amount': amount,
      'method': method,
      'paymentMethod': method,
      if (methodDetails != null) 'methodDetails': methodDetails,
      'date': date.toIso8601String(),
      if (referenceNumber != null) 'referenceNumber': referenceNumber,
      if (screenshotUrl != null) 'screenshotUrl': screenshotUrl,
      if (screenshotCompressed != null) 'screenshotCompressed': screenshotCompressed,
      if (notes != null) 'notes': notes,
      if (receiptId != null) 'receiptId': receiptId,
      if (receiptNumber != null) 'receiptNumber': receiptNumber,
      if (totalPlanFee != null) 'totalPlanFee': totalPlanFee,
      if (powerSurchargeAmount != null) 'powerSurchargeAmount': powerSurchargeAmount,
      if (remainingDue != null) 'remainingDue': remainingDue,
      if (installmentNumber != null) 'installmentNumber': installmentNumber,
      'status': status.name,
      if (cancellationReason != null) 'cancellationReason': cancellationReason,
      if (aggregateSyncedByClient) 'aggregateSyncedByClient': true,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  PaymentModel copyWith({
    String? id,
    String? studentId,
    String? studentUserId,
    double? amount,
    String? method,
    String? methodDetails,
    DateTime? date,
    String? referenceNumber,
    String? screenshotUrl,
    String? screenshotCompressed,
    String? notes,
    String? receiptId,
    String? receiptNumber,
    double? totalPlanFee,
    double? powerSurchargeAmount,
    double? remainingDue,
    int? installmentNumber,
    PaymentStatus? status,
    String? cancellationReason,
    bool? aggregateSyncedByClient,
    DateTime? createdAt,
  }) {
    return PaymentModel(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      studentUserId: studentUserId ?? this.studentUserId,
      amount: amount ?? this.amount,
      method: method ?? this.method,
      methodDetails: methodDetails ?? this.methodDetails,
      date: date ?? this.date,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      screenshotUrl: screenshotUrl ?? this.screenshotUrl,
      screenshotCompressed: screenshotCompressed ?? this.screenshotCompressed,
      notes: notes ?? this.notes,
      receiptId: receiptId ?? this.receiptId,
      receiptNumber: receiptNumber ?? this.receiptNumber,
      totalPlanFee: totalPlanFee ?? this.totalPlanFee,
      powerSurchargeAmount: powerSurchargeAmount ?? this.powerSurchargeAmount,
      remainingDue: remainingDue ?? this.remainingDue,
      installmentNumber: installmentNumber ?? this.installmentNumber,
      status: status ?? this.status,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      aggregateSyncedByClient: aggregateSyncedByClient ?? this.aggregateSyncedByClient,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  static PaymentStatus _parsePaymentStatus(String? s) {
    switch (s) {
      case 'partial':
        return PaymentStatus.partial;
      case 'pending':
        return PaymentStatus.pending;
      case 'overdue':
        return PaymentStatus.overdue;
      case 'voided':
        return PaymentStatus.voided;
      case 'cancelled':
        return PaymentStatus.cancelled;
      case 'refunded':
        return PaymentStatus.refunded;
      case 'paid':
      default:
        return PaymentStatus.paid;
    }
  }
}
