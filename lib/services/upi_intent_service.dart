import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:study_library/services/inactivity_lock_service.dart';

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

/// Resolved Business Merchant (P2M) UPI configuration for a library tenant.
class MerchantUpiConfig {
  final String upiId;
  final String payeeName;
  final String mcc;
  final bool isValid;

  const MerchantUpiConfig({
    required this.upiId,
    required this.payeeName,
    required this.mcc,
    required this.isValid,
  });
}

/// Launches an Android UPI Intent via `startActivityForResult` so the UPI app
/// automatically redirects back to this app with status & UTR (`ApprovalRefNo`).
///
/// Also acts as the single source of truth for NPCI-compliant Business Merchant
/// (P2M) UPI URI construction across Renewal, Due-Fee, Registration, and WhatsApp.
///
/// On Web / non-Android platforms returns [UpiPaymentStatus.unavailable] so
/// callers cleanly fall back to external `launchUrl` + clipboard auto-detect.
class UpiIntentService {
  UpiIntentService._();

  static const MethodChannel _channel = MethodChannel('study_library/upi_intent');

  /// Default MCC for Educational / Coaching / Study Library Services.
  static const String defaultMcc = '8299';

  static final RegExp _vpaRegex = RegExp(r'^[a-zA-Z0-9.\-_]{2,256}@[a-zA-Z]{2,64}$');
  static final RegExp _mccRegex = RegExp(r'^\d{4}$');

  static bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Validates a UPI VPA format and rejects known fake/placeholder values
  /// (such as `library@upi` or `example@upi`).
  static bool isValidVpa(String? rawVpa) {
    final vpa = (rawVpa ?? '').trim();
    if (vpa.isEmpty) return false;
    final lower = vpa.toLowerCase();
    if (lower == 'library@upi' ||
        lower == 'example@upi' ||
        lower == 'test@upi' ||
        lower == 'yourlibrary@okbizaxis' ||
        lower == 'merchant@upi') {
      return false;
    }
    return _vpaRegex.hasMatch(vpa);
  }

  /// Sanitizes a 4-digit Merchant Category Code (falls back to `8299`).
  static String sanitizeMcc(String? rawMcc) {
    final cleaned = (rawMcc ?? '').trim();
    return _mccRegex.hasMatch(cleaned) ? cleaned : defaultMcc;
  }

  /// Sanitizes Payee Name per NPCI spec (alphanumeric + spaces, max 50 chars).
  static String sanitizePayeeName(String? rawName) {
    final cleaned = (rawName ?? '')
        .replaceAll(RegExp(r'[^a-zA-Z0-9 .\-]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (cleaned.isEmpty) return 'Study Library';
    return cleaned.length > 50 ? cleaned.substring(0, 50).trim() : cleaned;
  }

  /// Sanitizes transaction note (`tn`) per NPCI spec (max 50 chars).
  static String sanitizeNote(String? rawNote) {
    final cleaned = (rawNote ?? '')
        .replaceAll(RegExp(r'[^a-zA-Z0-9 .\-/]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (cleaned.isEmpty) return 'Library Fee Payment';
    return cleaned.length > 50 ? cleaned.substring(0, 50).trim() : cleaned;
  }

  /// Generates an NPCI-compliant alphanumeric Transaction Reference (`tr`), max 35 chars.
  static String generateTxnRef({required String prefix, String? seed}) {
    final p = prefix.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').toUpperCase();
    final ts = DateTime.now().millisecondsSinceEpoch.toString();
    final s = (seed ?? '')
        .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '')
        .toUpperCase();
    final suffix = s.length > 8 ? s.substring(s.length - 8) : s;
    final ref = '${p.isEmpty ? "LIB" : p}$ts$suffix';
    return ref.length > 35 ? ref.substring(0, 35) : ref;
  }

  /// Resolves the library's Business Merchant (P2M) UPI configuration.
  /// NEVER fabricates fake fallback VPAs (e.g. `<phone>@upi` or `library@upi`).
  static MerchantUpiConfig resolveMerchantConfig({
    Map<String, dynamic>? payData,
    String? libraryUpiId,
    String? libraryName,
  }) {
    final customUpi = (payData?['upiId'] ?? '').toString().trim();
    final libUpi = (libraryUpiId ?? '').trim();
    final upiId = customUpi.isNotEmpty ? customUpi : libUpi;
    final payeeRaw = (payData?['payeeName'] ?? '').toString().trim();
    final payeeName = sanitizePayeeName(
      payeeRaw.isNotEmpty ? payeeRaw : libraryName,
    );
    final mcc = sanitizeMcc(payData?['mcc']?.toString());
    return MerchantUpiConfig(
      upiId: upiId,
      payeeName: payeeName,
      mcc: mcc,
      isValid: isValidVpa(upiId),
    );
  }

  /// Builds an NPCI-compliant **Business Merchant (P2M)** UPI URI suitable for
  /// both `< ₹2,000` and `> ₹2,000` (up to ₹1,00,000+) payments via Paytm Business,
  /// Google Pay for Business, PhonePe Business, and any UPI app.
  ///
  /// Returns `null` if [upiId] is empty, malformed, or a placeholder.
  static String? buildMerchantPaymentUri({
    required String upiId,
    required String payeeName,
    required double amount,
    String? mcc,
    String? txnRef,
    String? note,
  }) {
    final vpa = upiId.trim();
    if (!isValidVpa(vpa)) return null;

    final safePayee = Uri.encodeComponent(sanitizePayeeName(payeeName));
    final safeMcc = sanitizeMcc(mcc);
    final safeTr = (txnRef ?? '').replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
    final trParam = safeTr.isNotEmpty
        ? '&tr=${safeTr.length > 35 ? safeTr.substring(0, 35) : safeTr}'
        : '';
    final amParam = amount > 0 ? '&am=${amount.toStringAsFixed(2)}' : '';
    final tnParam = (note != null && note.trim().isNotEmpty)
        ? '&tn=${Uri.encodeComponent(sanitizeNote(note))}'
        : '';

    return 'upi://pay?pa=$vpa&pn=$safePayee&mc=$safeMcc$trParam$amParam&cu=INR$tnParam';
  }

  /// Builds an open-amount Business Merchant UPI URI (no `am`), strictly as a
  /// manual-entry fallback if a student's bank ever refuses a pre-filled amount.
  static String? buildOpenMerchantUri({
    required String upiId,
    required String payeeName,
    String? mcc,
    String? txnRef,
  }) {
    return buildMerchantPaymentUri(
      upiId: upiId,
      payeeName: payeeName,
      amount: 0,
      mcc: mcc,
      txnRef: txnRef,
    );
  }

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

  /// Launches via native Android `startActivityForResult` when available, or
  /// falls back to `launchUrl(..., mode: LaunchMode.externalApplication)`.
  /// Automatically wraps the call with `InactivityLockService.setExternalDialogActive`.
  static Future<(UpiPaymentResult result, bool fallbackLaunched)> launchOrFallback(
    String upiUri,
  ) async {
    InactivityLockService.setExternalDialogActive(true);
    try {
      if (isSupported) {
        final result = await launch(upiUri);
        if (result.status != UpiPaymentStatus.unavailable) {
          return (result, false);
        }
      }
      final uri = Uri.parse(upiUri);
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      return (
        const UpiPaymentResult(status: UpiPaymentStatus.unavailable),
        launched,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[UpiIntentService] launchOrFallback error: $e');
      }
      return (
        const UpiPaymentResult(status: UpiPaymentStatus.unavailable),
        false,
      );
    } finally {
      InactivityLockService.setExternalDialogActive(false);
    }
  }
}
