import 'package:study_library/core/utils/firestore_parse.dart';

/// Typed, schema-safe model for `libraries/{id}/settings/receipt_template`.
class ReceiptTemplateSettings {
  final String receiptStyle; // 'modern', 'classic', 'compact'
  final String pageSize; // 'a4', 'a5', 'thermal80'
  final bool showLogo;
  final bool showSeatNumber;
  final bool showPaymentMethod;
  final bool showFatherName;
  final bool showGstBreakdown;
  final bool showStamp;
  final bool showSignature;
  final String footerText;
  final String signatureTitle;
  final String? stampUrl;
  final String? signatureUrl;

  const ReceiptTemplateSettings({
    this.receiptStyle = 'modern',
    this.pageSize = 'a4',
    this.showLogo = true,
    this.showSeatNumber = true,
    this.showPaymentMethod = true,
    this.showFatherName = false,
    this.showGstBreakdown = true,
    this.showStamp = true,
    this.showSignature = true,
    this.footerText = 'Thank you for choosing our study library.',
    this.signatureTitle = 'Authorized Signatory',
    this.stampUrl,
    this.signatureUrl,
  });

  factory ReceiptTemplateSettings.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const ReceiptTemplateSettings();
    return ReceiptTemplateSettings(
      receiptStyle: FirestoreParse.str(json['receiptStyle'], 'modern'),
      pageSize: FirestoreParse.str(json['pageSize'], 'a4'),
      showLogo: FirestoreParse.boolVal(json['showLogo'], true),
      showSeatNumber: FirestoreParse.boolVal(json['showSeatNumber'], true),
      showPaymentMethod: FirestoreParse.boolVal(json['showPaymentMethod'], true),
      showFatherName: FirestoreParse.boolVal(json['showFatherName'], false),
      showGstBreakdown: FirestoreParse.boolVal(json['showGstBreakdown'], true),
      showStamp: FirestoreParse.boolVal(json['showStamp'], true),
      showSignature: FirestoreParse.boolVal(json['showSignature'], true),
      footerText: FirestoreParse.str(
        json['footerText'],
        'Thank you for choosing our study library.',
      ),
      signatureTitle: FirestoreParse.str(
        json['signatureTitle'],
        'Authorized Signatory',
      ),
      stampUrl: FirestoreParse.nullableStr(json['stampUrl']),
      signatureUrl: FirestoreParse.nullableStr(json['signatureUrl']),
    );
  }

  Map<String, dynamic> toJson() => {
        'receiptStyle': receiptStyle,
        'pageSize': pageSize,
        'showLogo': showLogo,
        'showSeatNumber': showSeatNumber,
        'showPaymentMethod': showPaymentMethod,
        'showFatherName': showFatherName,
        'showGstBreakdown': showGstBreakdown,
        'showStamp': showStamp,
        'showSignature': showSignature,
        'footerText': footerText,
        'signatureTitle': signatureTitle,
        if (stampUrl != null) 'stampUrl': stampUrl,
        if (signatureUrl != null) 'signatureUrl': signatureUrl,
      };
}
