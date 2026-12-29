import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

enum UpiPaymentStatus {
  success,
  pending,
  failed,
  cancelled,
  unknown,
  unavailable,
}

class UpiPaymentResult {
  final UpiPaymentStatus status;
  final String rawResponse;
  final String approvalRefNo;
  final String txnId;
  final String txnRef;
  final String responseCode;

  const UpiPaymentResult({
    required this.status,
    this.rawResponse = '',
    this.approvalRefNo = '',
    this.txnId = '',
    this.txnRef = '',
    this.responseCode = '',
  });

  /// Extracts a valid 12-digit numeric NPCI UPI UTR if present in the native
  /// callback response (`ApprovalRefNo`, `txnRef`, `txnId`, or raw string).
  String? extract12DigitUtr() {
    final candidates = [approvalRefNo, txnRef, txnId, rawResponse];
    final exact12 = RegExp(r'^\d{12}$');
    final embedded12 = RegExp(r'\b\d{12}\b');
    for (final raw in candidates) {
      final cleaned = raw.trim();
      if (exact12.hasMatch(cleaned)) return cleaned;
    }
    for (final raw in candidates) {
      final match = embedded12.firstMatch(raw);
      if (match != null) return match.group(0);
    }
    return null;
  }

  factory UpiPaymentResult.fromMap(Map<dynamic, dynamic>? map) {
    if (map == null) {
      return const UpiPaymentResult(status: UpiPaymentStatus.unknown);
    }
    final statusStr = (map['status'] ?? '').toString().toLowerCase();
    final status = switch (statusStr) {
      'success' => UpiPaymentStatus.success,
      'pending' => UpiPaymentStatus.pending,
      'failed' => UpiPaymentStatus.failed,
      'cancelled' => UpiPaymentStatus.cancelled,
      'unavailable' => UpiPaymentStatus.unavailable,
      _ => UpiPaymentStatus.unknown,
    };
    return UpiPaymentResult(
      status: status,
      rawResponse: (map['rawResponse'] ?? '').toString(),
      approvalRefNo: (map['approvalRefNo'] ?? '').toString(),
      txnId: (map['txnId'] ?? '').toString(),
      txnRef: (map['txnRef'] ?? '').toString(),
      responseCode: (map['responseCode'] ?? '').toString(),
    );
  }
}

/// Launches an Android UPI Intent via `startActivityForResult` so the UPI app
/// automatically redirects back to this app with status & UTR (`ApprovalRefNo`).
///
/// On Web / non-Android platforms returns [UpiPaymentStatus.unavailable] so
/// callers cleanly fall back to external `launchUrl` + clipboard auto-detect.
class UpiIntentService {
  UpiIntentService._();

  static const MethodChannel _channel = MethodChannel('study_library/upi_intent');

  static bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<UpiPaymentResult> launch(String upiUri) async {
    if (!isSupported) {
      return const UpiPaymentResult(status: UpiPaymentStatus.unavailable);
    }
    try {
      final map = await _channel.invokeMethod<Map<dynamic, dynamic>>(
        'launchUpiIntent',
        {'uri': upiUri},
      );
      return UpiPaymentResult.fromMap(map);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[UpiIntentService] launch error: $e');
      }
      return const UpiPaymentResult(status: UpiPaymentStatus.unavailable);
    }
  }
}
