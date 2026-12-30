import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';
import 'package:study_library/models/receipt_model.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/models/plan_model.dart';
import 'package:study_library/models/library_model.dart';
import 'package:study_library/models/section_model.dart';
import 'package:study_library/core/utils/student_ledger_helper.dart';
import 'package:study_library/services/id_card_pdf_service.dart';
import 'package:study_library/services/message_template_service.dart';
import 'package:study_library/services/image_transparency_service.dart';
import 'package:study_library/services/pdf_font_service.dart';
import 'package:study_library/core/constants/amenity_catalog.dart';
import 'package:study_library/services/form_config_service.dart';
import 'package:study_library/core/utils/seat_helper.dart';

class PdfService {
  /// Convert an integer number into Indian English words (e.g. 700 -> Seven Hundred)
  static String numberToIndianWords(int n) {
    if (n == 0) return 'Zero';
    final units = [
      '', 'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Nine',
      'Ten', 'Eleven', 'Twelve', 'Thirteen', 'Fourteen', 'Fifteen', 'Sixteen',
      'Seventeen', 'Eighteen', 'Nineteen'
    ];
    final tens = [
      '', '', 'Twenty', 'Thirty', 'Forty', 'Fifty', 'Sixty', 'Seventy', 'Eighty', 'Ninety'
    ];

    String convertLessThanThousand(int num) {
      if (num == 0) return '';
      if (num < 20) return units[num];
      if (num < 100) return '${tens[num ~/ 10]}${num % 10 != 0 ? " ${units[num % 10]}" : ""}';
      return '${units[num ~/ 100]} Hundred${num % 100 != 0 ? " and ${convertLessThanThousand(num % 100)}" : ""}';
    }

    int remaining = n;
    String result = '';
    if (remaining >= 10000000) {
      result += '${convertLessThanThousand(remaining ~/ 10000000)} Crore ';
      remaining %= 10000000;
    }
    if (remaining >= 100000) {
      result += '${convertLessThanThousand(remaining ~/ 100000)} Lakh ';
      remaining %= 100000;
    }
    if (remaining >= 1000) {
      result += '${convertLessThanThousand(remaining ~/ 1000)} Thousand ';
      remaining %= 1000;
    }
    if (remaining > 0) {
      result += convertLessThanThousand(remaining);
    }
    return result.trim();
  }

  /// Strip emojis and unsupported Unicode symbols so NotoSans font never chokes or creates tofu boxes
  static String sanitizePdfText(String text) {
    if (text.isEmpty) return '';
    return text
        .replaceAll(
          RegExp(
            r'[\u{1F600}-\u{1F64F}\u{1F300}-\u{1F5FF}\u{1F680}-\u{1F6FF}\u{1F700}-\u{1F77F}\u{1F780}-\u{1F7FF}\u{1F800}-\u{1F8FF}\u{1F900}-\u{1F9FF}\u{1FA00}-\u{1FA6F}\u{1FA70}-\u{1FAFF}\u{2600}-\u{26FF}\u{2700}-\u{27BF}]',
            unicode: true,
          ),
          '',
        )
        .replaceAll(RegExp(r'\s{2,}'), ' ')
        .trim();
  }

  /// In-memory cache for processed transparent images (logos, stamps, watermarks)
  static final Map<String, pw.MemoryImage> _transparentImageCache = {};

  /// Safely fetch image bytes from network or data URI and strip any opaque white paper background
  Future<pw.ImageProvider?> _loadTransparentImage(
    String url, {
    int threshold = 225,
    bool makeTransparent = true,
  }) async {
    if (url.isEmpty) return null;
    final cacheKey = '$url-$threshold-$makeTransparent';
    if (_transparentImageCache.containsKey(cacheKey)) {
      return _transparentImageCache[cacheKey];
    }

    try {
      Uint8List? rawBytes;
      if (url.startsWith('data:image')) {
        final b64 = url.contains(',') ? url.split(',')[1] : url;
        rawBytes = base64Decode(b64);
      } else {
        try {
          final bundle = NetworkAssetBundle(Uri.parse(url));
          final data = await bundle.load('').timeout(const Duration(milliseconds: 3000));
          rawBytes = data.buffer.asUint8List();
        } catch (_) {
          try {
            return await networkImage(url).timeout(const Duration(milliseconds: 3000));
          } catch (_) {
            return null;
          }
        }
      }

      if (rawBytes.isNotEmpty) {
        if (makeTransparent) {
          final cleanBytes = ImageTransparencyService.removeWhiteBackground(
            rawBytes,
            threshold: threshold,
          );
          final memImg = pw.MemoryImage(cleanBytes);
          _transparentImageCache[cacheKey] = memImg;
          return memImg;
        } else {
          final memImg = pw.MemoryImage(rawBytes);
          _transparentImageCache[cacheKey] = memImg;
          return memImg;
        }
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Error loading transparent image for PDF: $e');
    }
    return null;
  }

  /// Builds the scannable verification URL embedded in fee receipt PDF QR codes.
  static String buildReceiptVerificationUrl(ReceiptModel receipt) {
    final params = <String, String>{
      'rec': receipt.receiptNumber,
      if (receipt.id.isNotEmpty) 'id': receipt.id,
      if (receipt.libraryId.isNotEmpty) 'lib': receipt.libraryId,
      'amt': receipt.amount.toStringAsFixed(0),
      if (receipt.createdAt != null)
        'dt': receipt.createdAt!.toIso8601String().split('T').first,
      'st': receipt.status.name,
    };
    return Uri.parse('${TenantConfig.webBaseUrl}/verify')
        .replace(queryParameters: params)
        .toString();
  }

  Future<Uint8List> generateReceiptPdf(
    ReceiptModel receipt,
    StudentModel student,
    PlanModel plan,
    LibraryModel library,
    Map<String, dynamic>? template, {
    String? seatLabel,
    int? cols,
    SectionModel? section,
    String? gstin,
  }) async {
    final pdf = pw.Document();

    // ── Load GSTIN from library settings if not passed ──
    String resolvedGstin = gstin?.trim() ?? '';
    if (resolvedGstin.isEmpty) {
      if (library.enableGstBilling && library.effectiveGstin.isNotEmpty) {
        resolvedGstin = library.effectiveGstin;
      } else {
        final templateGstin = (template?['gstin'] as String?)?.trim();
        if (templateGstin != null && templateGstin.isNotEmpty) {
          resolvedGstin = templateGstin;
        } else {
          try {
            final pmDoc = await FirebaseFirestore.instance
                .collection('libraries').doc(library.id)
                .collection('settings').doc('payment_methods').get();
            if (pmDoc.exists) {
              resolvedGstin = (pmDoc.data()?['gstin'] as String?)?.trim() ?? '';
            }
          } catch (_) {}
        }
      }
    }

    final isGstInvoice = receipt.isGstInvoice || library.enableGstBilling || resolvedGstin.isNotEmpty;
    final sacCode = receipt.sacCode ?? library.effectiveSacCode;
    final gstRate = receipt.gstRate ?? library.effectiveGstRate;

    // Fast-path cached base font for Unicode & Indian Rupee symbol
    // Asynchronously resolve template from Firestore if not provided, with SharedPreferences offline fallback
    Map<String, dynamic>? effectiveTemplate = template;
    if (effectiveTemplate == null && library.id.isNotEmpty) {
      try {
        final tDoc = await FirebaseFirestore.instance
            .collection('libraries')
            .doc(library.id)
            .collection('settings')
            .doc('receipt_template')
            .get();
        if (tDoc.exists && tDoc.data() != null) {
          effectiveTemplate = tDoc.data();
          try {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString('cached_receipt_template_${library.id}', jsonEncode(effectiveTemplate));
          } catch (_) {}
        }
      } catch (_) {
        // Fallback to SharedPreferences cache during offline/network degradation
        try {
          final prefs = await SharedPreferences.getInstance();
          final raw = prefs.getString('cached_receipt_template_${library.id}');
          if (raw != null) {
            effectiveTemplate = jsonDecode(raw) as Map<String, dynamic>?;
          }
        } catch (_) {}
      }
    }

    final notoSans = await PdfFontService.getBaseFont();

    // ── Preload Transparent Images (Logo, Stamp & Watermark) concurrently ───
    final stampUrl = effectiveTemplate?['stampUrl'] as String?;
    final stampEnabled = (effectiveTemplate?['stampEnabled'] as bool?) ?? (stampUrl != null && stampUrl.isNotEmpty);

    final rawWatermarkUrl = effectiveTemplate?['watermarkUrl'] as String?;
    final watermarkUrl = (rawWatermarkUrl != null && rawWatermarkUrl.isNotEmpty) ? rawWatermarkUrl : library.logoUrl;
    final watermarkEnabled = (effectiveTemplate?['watermarkEnabled'] as bool?) ?? true;
    final rawOpacity = (effectiveTemplate?['watermarkOpacity'] as num?)?.toDouble();
    final watermarkOpacity = (rawOpacity ?? 0.08).clamp(0.02, 0.35);
    final rawScale = (effectiveTemplate?['watermarkScale'] as num?)?.toDouble();
    final watermarkScale = (rawScale ?? 0.88).clamp(0.40, 1.05);

    final imageResults = await Future.wait([
      if (library.logoUrl.isNotEmpty)
        _loadTransparentImage(library.logoUrl, threshold: 240)
      else
        Future<pw.ImageProvider?>.value(null),
      if (stampEnabled && stampUrl != null && stampUrl.isNotEmpty)
        _loadTransparentImage(stampUrl, threshold: 220)
      else
        Future<pw.ImageProvider?>.value(null),
      if (watermarkEnabled && watermarkUrl.isNotEmpty)
        _loadTransparentImage(watermarkUrl, threshold: 235)
      else
        Future<pw.ImageProvider?>.value(null),
    ]);

    final logoImage = imageResults[0];
    final stampImage = imageResults[1];
    final watermarkImage = imageResults[2];

    // Template customization settings
    final showLogo = (effectiveTemplate?['Logo'] as bool?) ?? true;
    final showOrgName = (effectiveTemplate?['Org Name'] as bool?) ?? true;
    final showAddress = (effectiveTemplate?['Address'] as bool?) ?? true;
    final showContact = (effectiveTemplate?['Contact'] as bool?) ?? true;
    final showTagline = (effectiveTemplate?['Tagline'] as bool?) ?? false;
    final showReceiptNo = (effectiveTemplate?['Receipt #'] as bool?) ?? true;
    final showDate = (effectiveTemplate?['Date'] as bool?) ?? true;
    final showStudentName = (effectiveTemplate?['Student Name'] as bool?) ?? true;
    final showTerms = (effectiveTemplate?['Terms'] as bool?) ?? true;
    final showSignature = (effectiveTemplate?['Signature'] as bool?) ?? true;
    final showSeatNumber = (effectiveTemplate?['Seat Number'] as bool?) ?? true;
    final showPlanName = (effectiveTemplate?['Plan Name'] as bool?) ?? true;
    final showValidity = (effectiveTemplate?['Valid From'] as bool?) ?? true;
    final showPaymentMethod = (effectiveTemplate?['Payment Method'] as bool?) ?? true;
    final showDeposit = (effectiveTemplate?['Security Deposit'] as bool?) ?? true;
    final showNextDueDate = (effectiveTemplate?['Next Due Date'] as bool?) ?? false;

    final headerFontSize = ((effectiveTemplate?['headerFontSize'] as num?)?.toDouble() ?? 22.0).clamp(16.0, 30.0);
    final stampRotation = ((effectiveTemplate?['stampRotation'] as num?)?.toDouble() ?? -12.0);
    final stampScale = ((effectiveTemplate?['stampScale'] as num?)?.toDouble() ?? 1.0).clamp(0.5, 1.8);
    final customTerms = effectiveTemplate?['customTerms'] as String? ?? '';

    final footerText = (effectiveTemplate?['footerText'] as String?) ?? '';
    final effectiveFooter = footerText.isNotEmpty
        ? footerText
        : library.receiptFooterText.isNotEmpty
            ? library.receiptFooterText
            : MessageTemplateService.defaultReceiptFooter;

    String resolvedFooter = MessageTemplateService.substitute(
      effectiveFooter,
      libraryName: library.name,
    );
    // Only append contact parts to footer if contact is not already visible in top header
    if (!showContact) {
      final contactParts = <String>[];
      if (library.email.isNotEmpty) contactParts.add(library.email);
      if (library.effectiveHelpline.isNotEmpty) contactParts.add('Helpline: ${library.effectiveHelpline}');
      if (contactParts.isNotEmpty) {
        resolvedFooter = '$resolvedFooter  |  ${contactParts.join('  |  ')}';
      }
    }
    resolvedFooter = sanitizePdfText(resolvedFooter);

    final cleanOrgName = sanitizePdfText(library.name);
    final cleanAddress = sanitizePdfText(library.address);
    final cleanContact = sanitizePdfText(library.contact);
    final cleanWelcome = sanitizePdfText(library.welcomeMessage);
    final cleanStudentName = sanitizePdfText(student.name);

    final pageFormat = PdfPageFormat.a4;
    final fontFamily = PdfFontService.normalizeFontFamily(effectiveTemplate?['fontFamily'] as String?);
    final primaryColorHex = (effectiveTemplate?['primaryColor'] as String?) ?? '';
    final primaryColor = primaryColorHex.isNotEmpty
        ? PdfColor.fromHex('#$primaryColorHex')
        : (library.accentColor != 0
            ? PdfColor.fromInt(library.accentColor)
            : PdfColor.fromHex('#1E3A8A'));
    final isDarkPrimary = (0.299 * primaryColor.red + 0.587 * primaryColor.green + 0.114 * primaryColor.blue) < 0.58;
    final onPrimaryColor = isDarkPrimary ? PdfColors.white : PdfColor.fromHex('#0F172A');
    final onPrimarySubColor = isDarkPrimary ? PdfColor.fromHex('#E2E8F0') : PdfColor.fromHex('#334155');
    final primarySoftBg = PdfColor(
      primaryColor.red * 0.08 + 0.92,
      primaryColor.green * 0.08 + 0.92,
      primaryColor.blue * 0.08 + 0.92,
    );
    final primaryBorder = PdfColor(
      primaryColor.red * 0.35 + 0.65,
      primaryColor.green * 0.35 + 0.65,
      primaryColor.blue * 0.35 + 0.65,
    );
    final currencyFmt = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

    final depositAmount = (receipt.securityDeposit != null && receipt.securityDeposit! > 0)
        ? receipt.securityDeposit!
        : 0.0;
    final hasDeposit = depositAmount > 0;
    final planFeeAmount = (hasDeposit && receipt.amount >= depositAmount)
        ? (receipt.amount - depositAmount)
        : receipt.amount;

    final double effectiveTaxableAmount = (receipt.taxableAmount != null && receipt.taxableAmount! > 0)
        ? receipt.taxableAmount!
        : (isGstInvoice && planFeeAmount > 0
            ? (planFeeAmount / (1 + (gstRate / 100))).roundToDouble()
            : planFeeAmount);
    final double effectiveTotalTax = isGstInvoice ? (planFeeAmount - effectiveTaxableAmount) : 0.0;
    final double effectiveCgstAmount = (receipt.cgstAmount != null && receipt.cgstAmount! >= 0)
        ? receipt.cgstAmount!
        : (isGstInvoice ? (effectiveTotalTax / 2).roundToDouble() : 0.0);
    final double effectiveSgstAmount = (receipt.sgstAmount != null && receipt.sgstAmount! >= 0)
        ? receipt.sgstAmount!
        : (isGstInvoice ? (effectiveTotalTax - effectiveCgstAmount) : 0.0);

    final dueBalance = (receipt.remainingDue ?? student.pendingDueBalance ?? 0.0);
    final isDue = dueBalance > 0.01;
    final balanceText = isDue ? '${currencyFmt.format(dueBalance)} (Due)' : '₹0.00 (Nil)';
    final balanceColor = isDue ? PdfColor.fromHex('#DC2626') : PdfColor.fromHex('#047857');

    final resolvedSeat = (seatLabel != null && seatLabel.isNotEmpty)
        ? SeatHelper.formatSeatLabel(rawLabel: seatLabel, cols: cols, includePrefix: true)
        : (student.seatId != null && student.seatId!.isNotEmpty)
            ? SeatHelper.formatSeatLabel(seatId: student.seatId, cols: cols, includePrefix: true)
            : 'Unassigned';

    final formattedDate = receipt.createdAt != null
        ? DateFormat('dd MMM yyyy').format(receipt.createdAt!)
        : DateFormat('dd MMM yyyy').format(DateTime.now());

    final resolvedValidity = StudentLedgerHelper.resolveReceiptValidity(
      receipt: receipt,
      student: student,
    );
    final effectiveValidFrom = resolvedValidity.validFrom;
    final effectiveValidTo = resolvedValidity.validTo;

    final cycleDays = (effectiveValidTo.difference(effectiveValidFrom).inDays + 1).clamp(1, 9999);
    final startValidityStr = DateFormat('dd/MM/yyyy').format(effectiveValidFrom);
    final endValidityStr = DateFormat('dd/MM/yyyy').format(effectiveValidTo);

    final paymentMode = receipt.paymentMethod.isNotEmpty ? receipt.paymentMethod.toUpperCase() : 'UPI / QR';
    final isRefund = receipt.customFields['isRefund'] == true;
    final isVoided = receipt.status == ReceiptStatus.voided;
    final isAlertState = isRefund || isVoided;

    final admissionId = (student.membershipNumber != null && student.membershipNumber!.isNotEmpty)
        ? student.membershipNumber!
        : 'CC-${student.id.length > 6 ? student.id.substring(0, 6).toUpperCase() : student.id.toUpperCase()}';

    final wordsText = receipt.amount > 0 ? '${numberToIndianWords(receipt.amount.toInt())} Rupees Only' : 'Zero Rupees';

    final customPlanName = (receipt.customFields['planName'] as String?)?.trim();
    final effectivePlanName = (customPlanName != null && customPlanName.isNotEmpty)
        ? customPlanName
        : (plan.name.isNotEmpty && plan.name != 'Monthly Study Pass' && plan.name != 'Membership'
            ? plan.name
            : (student.customPlanName?.isNotEmpty == true ? student.customPlanName! : plan.name));

    // ── Load Form Config Fields tagged for Receipt (both built-in and custom) ─
    List<Map<String, dynamic>> receiptCustomFields = [];
    try {
      final allConfigured = await FormConfigService.fetchFormConfig(library.id);
      receiptCustomFields = FormConfigService.getSurfaceFields(
        allConfigured,
        onReceipt: true,
      ).where((f) {
        final id = (f['id'] ?? '').toString();
        return id != 'name' && id != 'phone';
      }).toList();
    } catch (_) { /* intentionally silent */ }

    // ── Dynamic Resolution of Active Plan & Service Features ──────────────────
    List<String> resolvedFeatures = [];

    // Priority 1: Plan custom description entered by admin
    if (plan.description.trim().isNotEmpty) {
      final raw = plan.description.contains('•')
          ? plan.description.split('•')
          : plan.description.contains(',')
              ? plan.description.split(',')
              : [plan.description];
      resolvedFeatures = raw.map((f) => sanitizePdfText(f.trim())).where((f) => f.isNotEmpty).toList();
    }

    // Priority 2: Template custom service description configured by admin
    if (resolvedFeatures.isEmpty && template != null) {
      final customDesc = (template['defaultServiceDescription'] as String?)?.trim();
      if (customDesc != null && customDesc.isNotEmpty) {
        final raw = customDesc.contains('•')
            ? customDesc.split('•')
            : customDesc.contains(',')
                ? customDesc.split(',')
                : [customDesc];
        resolvedFeatures = raw.map((f) => sanitizePdfText(f.trim())).where((f) => f.isNotEmpty).toList();
      }
    }

    // Priority 3: Dynamically synthesize strictly from Admin-configured Library/Section amenities
    if (resolvedFeatures.isEmpty) {
      final features = <String>[];
      final effectiveAmenities = AmenityCatalog.resolveEffectiveAmenities(
        library: library,
        section: section,
      );

      // A. Hall / Study Environment (only mention AC if Admin enabled AC)
      final isAc = (section?.sectionType.toLowerCase() == 'ac') ||
          effectiveAmenities.any((a) => a.id == 'ac');
      if (isAc) {
        features.add('AC Study Hall Access');
      } else if (effectiveAmenities.any((a) => a.id == 'silence')) {
        features.add('Silent Reading Hall');
      }

      // B. Desk Allocation Status
      final hasSeat = resolvedSeat != 'Unassigned' && resolvedSeat.isNotEmpty;
      if (hasSeat) {
        features.add('Reserved Desk');
      } else {
        features.add('Flexible Desk Access');
      }

      // C. Verified canonical amenities enabled by Admin (no hardcoded fallbacks)
      for (final item in effectiveAmenities) {
        if (item.id == 'ac' || item.id == 'silence') continue;
        features.add(sanitizePdfText(item.label));
      }

      resolvedFeatures = features.toSet().toList();
    }

    final planFeatures = resolvedFeatures.take(4).toList();

    final universalTheme = await PdfFontService.getUniversalTheme(fontFamily: fontFamily);

    pdf.addPage(
      pw.Page(
        pageFormat: pageFormat,
        margin: const pw.EdgeInsets.symmetric(
          horizontal: 36,
          vertical: 32,
        ),
        theme: universalTheme,
        build: (pw.Context context) {
          final pageContentWidth = context.page.pageFormat.availableWidth;
          final pageContentHeight = context.page.pageFormat.availableHeight;

          pw.Widget dualCardRow(String label, pw.Widget valueWidget) {
            return pw.Padding(
              padding: const pw.EdgeInsets.symmetric(vertical: 2.5),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: [
                  pw.Text(label, style: pw.TextStyle(fontSize: 8.5, color: PdfColor.fromHex('#475569'))),
                  valueWidget,
                ],
              ),
            );
          }

          pw.Widget termBullet(String text) {
            return pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 2.5),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('• ', style: pw.TextStyle(color: PdfColor.fromHex('#94A3B8'), fontSize: 8)),
                  pw.Expanded(
                    child: pw.Text(
                      text,
                      style: pw.TextStyle(fontSize: 7.5, color: PdfColor.fromHex('#475569'), lineSpacing: 1.2),
                    ),
                  ),
                ],
              ),
            );
          }

          return pw.Stack(
            fit: pw.StackFit.expand,
            children: [
              // ── Watermark Layer (100% Centered on Full Page) ──
              if (watermarkEnabled && watermarkImage != null)
                pw.Positioned.fill(
                  child: pw.Center(
                    child: pw.Opacity(
                      opacity: watermarkOpacity,
                      child: pw.Image(
                        watermarkImage,
                        width: pageContentWidth * watermarkScale,
                        height: pageContentHeight * 0.65,
                        fit: pw.BoxFit.contain,
                      ),
                    ),
                  ),
                )
              else if (watermarkEnabled)
                pw.Positioned.fill(
                  child: pw.Center(
                    child: pw.Opacity(
                      opacity: 0.04,
                      child: pw.Container(
                        width: pageContentWidth * 0.70,
                        height: pageContentWidth * 0.70,
                        decoration: pw.BoxDecoration(
                          shape: pw.BoxShape.circle,
                          border: pw.Border.all(color: primaryColor, width: 3),
                        ),
                        child: pw.Center(
                          child: pw.Container(
                            width: pageContentWidth * 0.62,
                            height: pageContentWidth * 0.62,
                            decoration: pw.BoxDecoration(
                              shape: pw.BoxShape.circle,
                              border: pw.Border.all(color: primaryColor, width: 1.5, style: pw.BorderStyle.dashed),
                            ),
                            child: pw.Column(
                              mainAxisAlignment: pw.MainAxisAlignment.center,
                              children: [
                                pw.Text(
                                  cleanOrgName.isNotEmpty ? cleanOrgName.toUpperCase() : 'STUDY LIBRARY',
                                  style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold, color: primaryColor),
                                  textAlign: pw.TextAlign.center,
                                ),
                                pw.SizedBox(height: 6),
                                pw.Text(
                                  'स्वाध्यायेन ज्ञानवृद्धिः',
                                  style: pw.TextStyle(fontSize: 10, font: notoSans, color: primaryColor),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              // ── Main Receipt Content (Full A4/A5 Proportional Layout) ─────────
              pw.Container(
                height: pageContentHeight,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // ── 1. Header (Logo / Monogram + Institutional Identity + Badge) ──
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Expanded(
                          child: pw.Row(
                            crossAxisAlignment: pw.CrossAxisAlignment.center,
                            children: [
                              if (showLogo && logoImage != null)
                                pw.Container(
                                  width: 52,
                                  height: 52,
                                  margin: const pw.EdgeInsets.only(right: 14),
                                  decoration: pw.BoxDecoration(
                                    borderRadius: pw.BorderRadius.circular(12),
                                    border: pw.Border.all(color: PdfColor.fromHex('#E2E8F0'), width: 1.5),
                                  ),
                                  child: pw.ClipRRect(
                                    horizontalRadius: 10,
                                    verticalRadius: 10,
                                    child: pw.Image(logoImage, fit: pw.BoxFit.contain),
                                  ),
                                )
                              else
                                pw.Container(
                                  width: 52,
                                  height: 52,
                                  margin: const pw.EdgeInsets.only(right: 14),
                                  decoration: pw.BoxDecoration(
                                    color: primaryColor,
                                    borderRadius: pw.BorderRadius.circular(12),
                                  ),
                                  child: pw.Center(
                                    child: pw.Text(
                                      cleanOrgName.isNotEmpty
                                          ? cleanOrgName.split(' ').where((e) => e.isNotEmpty).map((e) => e[0]).take(2).join().toUpperCase()
                                          : 'CC',
                                      style: pw.TextStyle(
                                        fontSize: 18,
                                        fontWeight: pw.FontWeight.bold,
                                        color: PdfColors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              pw.Expanded(
                                child: pw.Column(
                                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                                  children: [
                                    if (showOrgName)
                                      pw.Text(
                                        cleanOrgName.toUpperCase(),
                                        style: pw.TextStyle(
                                          fontSize: headerFontSize.clamp(14.0, 24.0),
                                          fontWeight: pw.FontWeight.bold,
                                          color: primaryColor,
                                          letterSpacing: 0.3,
                                        ),
                                      ),
                                    if (showAddress && cleanAddress.isNotEmpty) ...[
                                      pw.SizedBox(height: 2.5),
                                      pw.Text(
                                        cleanAddress,
                                        style: pw.TextStyle(fontSize: 8.5, color: PdfColor.fromHex('#64748B')),
                                      ),
                                    ],
                                    if (showContact) ...[
                                      pw.SizedBox(height: 2.5),
                                      pw.Text(
                                        'Helpline: ${library.effectiveHelpline.isNotEmpty ? library.effectiveHelpline : (cleanContact.isNotEmpty ? cleanContact : "Desk Reception")}${library.email.isNotEmpty ? " • Email: ${library.email}" : ""}',
                                        style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#475569')),
                                      ),
                                    if (resolvedGstin.isNotEmpty) ...[
                                      pw.SizedBox(height: 2.0),
                                      pw.Text(
                                        '${library.gstLegalName.trim().isNotEmpty ? "${sanitizePdfText(library.gstLegalName.trim())} • " : ""}GSTIN: $resolvedGstin',
                                        style: pw.TextStyle(fontSize: 8.0, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#475569')),
                                      ),
                                    ],
                                    ],
                                    if (showTagline && (cleanWelcome.isNotEmpty || cleanOrgName.isNotEmpty)) ...[
                                      pw.SizedBox(height: 2),
                                      pw.Text(
                                        '"${cleanWelcome.isNotEmpty ? cleanWelcome : "Welcome To $cleanOrgName"}"',
                                        style: pw.TextStyle(fontSize: 7.5, fontStyle: pw.FontStyle.italic, color: PdfColor.fromHex('#94A3B8')),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        pw.SizedBox(width: 14),
                        // Payment Confirmed Badge + Original Copy
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.end,
                          children: [
                            pw.Container(
                              padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 4.5),
                              decoration: pw.BoxDecoration(
                                color: isAlertState ? PdfColor.fromHex('#FEF2F2') : primarySoftBg,
                                borderRadius: pw.BorderRadius.circular(16),
                                border: pw.Border.all(
                                  color: isAlertState ? PdfColor.fromHex('#FECACA') : primaryBorder,
                                  width: 1,
                                ),
                              ),
                              child: pw.Row(
                                mainAxisSize: pw.MainAxisSize.min,
                                children: [
                                  pw.Container(
                                    width: 5.5,
                                    height: 5.5,
                                    decoration: pw.BoxDecoration(
                                      color: isAlertState ? PdfColor.fromHex('#EF4444') : primaryColor,
                                      shape: pw.BoxShape.circle,
                                    ),
                                  ),
                                  pw.SizedBox(width: 5),
                                  pw.Text(
                                    isVoided
                                        ? 'VOID / CANCELLED'
                                        : (isRefund
                                            ? 'REFUND SETTLED'
                                            : (isGstInvoice ? 'TAX INVOICE' : 'PAYMENT CONFIRMED')),
                                    style: pw.TextStyle(
                                      fontSize: 8,
                                      fontWeight: pw.FontWeight.bold,
                                      color: isAlertState ? PdfColor.fromHex('#B91C1C') : primaryColor,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            pw.SizedBox(height: 4),
                            pw.Text(
                              isVoided
                                  ? 'CANCELLED COPY • NOT VALID'
                                  : (isRefund
                                      ? 'OFFICIAL EXIT VOUCHER'
                                      : (isGstInvoice ? 'TAX INVOICE • ORIGINAL' : 'ORIGINAL STUDENT COPY')),
                              style: pw.TextStyle(
                                fontSize: 7.5,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColor.fromHex('#94A3B8'),
                                letterSpacing: 1.0,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 10),
                    pw.Divider(thickness: 1, color: primaryBorder),
                    pw.SizedBox(height: 10),

                    // ── 2. Dual Metadata Cards (Key-Value Grid, Transparent to preserve Watermark) ──
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        // Left Card: Receipt Information
                        pw.Expanded(
                          child: pw.Container(
                            padding: const pw.EdgeInsets.all(10),
                            decoration: pw.BoxDecoration(
                              borderRadius: pw.BorderRadius.circular(8),
                              border: pw.Border.all(color: primaryBorder, width: 1),
                            ),
                            child: pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'RECEIPT INFORMATION',
                                  style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: primaryColor, letterSpacing: 0.8),
                                ),
                                pw.SizedBox(height: 6),
                                if (showReceiptNo)
                                  dualCardRow(
                                    'Receipt No:',
                                    pw.Text(receipt.receiptNumber, style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A'))),
                                  ),
                                if (showDate)
                                  dualCardRow(
                                    'Issue Date:',
                                    pw.Text(formattedDate, style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#1E293B'))),
                                  ),
                                if (showPaymentMethod)
                                  dualCardRow(
                                    'Payment Mode:',
                                    pw.Container(
                                      padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: pw.BoxDecoration(
                                        color: primarySoftBg,
                                        borderRadius: pw.BorderRadius.circular(4),
                                        border: pw.Border.all(color: primaryBorder, width: 0.8),
                                      ),
                                      child: pw.Text(paymentMode, style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: primaryColor)),
                                    ),
                                  ),
                                if (isGstInvoice && resolvedGstin.isNotEmpty)
                                  dualCardRow(
                                    'GSTIN:',
                                    pw.Text(resolvedGstin, style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A'))),
                                  ),
                                if (isGstInvoice)
                                  dualCardRow(
                                    'SAC Code:',
                                    pw.Text(sacCode, style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A'))),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        pw.SizedBox(width: 12),
                        // Right Card: Student & Allocation
                        pw.Expanded(
                          child: pw.Container(
                            padding: const pw.EdgeInsets.all(10),
                            decoration: pw.BoxDecoration(
                              borderRadius: pw.BorderRadius.circular(8),
                              border: pw.Border.all(color: primaryBorder, width: 1),
                            ),
                            child: pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text(
                                  'STUDENT & ALLOCATION',
                                  style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: primaryColor, letterSpacing: 0.8),
                                ),
                                pw.SizedBox(height: 6),
                                if (showStudentName)
                                  dualCardRow(
                                    'Student Name:',
                                    pw.Text(cleanStudentName, style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A'))),
                                  ),
                                dualCardRow(
                                  'Admission ID:',
                                  pw.Text(admissionId, style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#1E293B'))),
                                ),
                                if (showSeatNumber)
                                  dualCardRow(
                                    'Allocated Seat:',
                                    pw.Container(
                                      padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: pw.BoxDecoration(
                                        color: primarySoftBg,
                                        borderRadius: pw.BorderRadius.circular(4),
                                        border: pw.Border.all(color: primaryBorder, width: 0.8),
                                      ),
                                      child: pw.Text(resolvedSeat, style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: primaryColor)),
                                    ),
                                  ),
                                dualCardRow(
                                  'Mobile:',
                                  pw.Text(student.phone.isNotEmpty ? student.phone : '—', style: pw.TextStyle(fontSize: 8.5, color: PdfColor.fromHex('#334155'))),
                                ),
                                for (final f in receiptCustomFields)
                                  if (FormConfigService.resolveStudentFieldValue(student, (f['id'] ?? '').toString()).isNotEmpty)
                                    dualCardRow(
                                      '${f['label']?.toString() ?? (f['id'] ?? '')}:',
                                      pw.Text(
                                        sanitizePdfText(FormConfigService.resolveStudentFieldValue(student, (f['id'] ?? '').toString())),
                                        style: pw.TextStyle(fontSize: 8.5, color: PdfColor.fromHex('#334155')),
                                      ),
                                    ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 12),

                    // ── 3. Itemized Fee Table (Enterprise 3-Column Layout, Clean & Non-Redundant) ───
                    pw.Container(
                      decoration: pw.BoxDecoration(
                        borderRadius: pw.BorderRadius.circular(8),
                        border: pw.Border.all(color: PdfColor.fromHex('#E2E8F0'), width: 1),
                      ),
                      child: pw.ClipRRect(
                        horizontalRadius: 7,
                        verticalRadius: 7,
                        child: pw.Table(
                          columnWidths: {
                            0: const pw.FlexColumnWidth(5.5),
                            1: const pw.FlexColumnWidth(2.8),
                            2: const pw.FlexColumnWidth(2.0),
                          },
                          children: [
                            // Header Row (Brand Accent Color with Auto-Contrast Text)
                            pw.TableRow(
                              decoration: pw.BoxDecoration(color: primaryColor),
                              children: [
                                pw.Padding(
                                  padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                  child: pw.Text('PLAN / SERVICE DESCRIPTION', style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: onPrimaryColor, letterSpacing: 0.6)),
                                ),
                                pw.Padding(
                                  padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 7),
                                  child: pw.Text('PLAN VALIDITY PERIOD', style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: onPrimaryColor, letterSpacing: 0.6), textAlign: pw.TextAlign.center),
                                ),
                                pw.Padding(
                                  padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                  child: pw.Text('AMOUNT', style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: onPrimaryColor, letterSpacing: 0.6), textAlign: pw.TextAlign.right),
                                ),
                              ],
                            ),
                            // Data Row (Transparent Background to Preserve Watermark)
                            pw.TableRow(
                              children: [
                                pw.Padding(
                                  padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                  child: pw.Column(
                                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                                    children: [
                                      pw.Text(showPlanName ? effectivePlanName : 'Library Membership', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A'))),
                                      if (isGstInvoice) ...[
                                        pw.SizedBox(height: 3),
                                        pw.Text(
                                          'SAC: $sacCode  •  Taxable: ${currencyFmt.format(effectiveTaxableAmount)}  •  CGST (${(gstRate / 2).toStringAsFixed(1).replaceAll('.0', '')}%): ${currencyFmt.format(effectiveCgstAmount)}  •  SGST (${(gstRate / 2).toStringAsFixed(1).replaceAll('.0', '')}%): ${currencyFmt.format(effectiveSgstAmount)}',
                                          style: pw.TextStyle(
                                            fontSize: 7.0,
                                            fontWeight: pw.FontWeight.bold,
                                            color: PdfColor.fromHex('#475569'),
                                          ),
                                        ),
                                        pw.SizedBox(height: 1.5),
                                        pw.Text(
                                          'Reverse Charge Applicable: No',
                                          style: pw.TextStyle(
                                            fontSize: 6.5,
                                            color: PdfColor.fromHex('#64748B'),
                                            fontStyle: pw.FontStyle.italic,
                                          ),
                                        ),
                                      ],
                                      if (planFeatures.isNotEmpty) ...[
                                        pw.SizedBox(height: 4),
                                        pw.Wrap(
                                          spacing: 4,
                                          runSpacing: 2,
                                          children: planFeatures
                                              .map(
                                                (tag) => pw.Container(
                                                  padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 1.5),
                                                  decoration: pw.BoxDecoration(
                                                    borderRadius: pw.BorderRadius.circular(3),
                                                    border: pw.Border.all(color: PdfColor.fromHex('#CBD5E1'), width: 0.6),
                                                  ),
                                                  child: pw.Text(
                                                    tag,
                                                    style: pw.TextStyle(
                                                      fontSize: 6.5,
                                                      fontWeight: pw.FontWeight.bold,
                                                      color: PdfColor.fromHex('#475569'),
                                                    ),
                                                  ),
                                                ),
                                              )
                                              .toList(),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                pw.Padding(
                                  padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                                  child: pw.Column(
                                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                                    mainAxisAlignment: pw.MainAxisAlignment.center,
                                    children: [
                                      if (showValidity) ...[
                                        pw.Text(
                                          startValidityStr,
                                          style: pw.TextStyle(fontSize: 8.5, color: PdfColor.fromHex('#334155')),
                                        ),
                                        pw.Text('to', style: pw.TextStyle(fontSize: 7.5, color: PdfColor.fromHex('#94A3B8'))),
                                        pw.Text(
                                          endValidityStr,
                                          style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A')),
                                        ),
                                        pw.SizedBox(height: 2),
                                        pw.Text(
                                          '($cycleDays Days)',
                                          style: pw.TextStyle(
                                            fontSize: 7.0,
                                            fontWeight: pw.FontWeight.bold,
                                            color: PdfColor.fromHex('#64748B'),
                                          ),
                                        ),
                                      ] else
                                        pw.Text('—', style: pw.TextStyle(fontSize: 8.5, color: PdfColor.fromHex('#94A3B8'))),
                                    ],
                                  ),
                                ),
                                pw.Padding(
                                  padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                  child: pw.Align(
                                    alignment: pw.Alignment.centerRight,
                                    child: pw.Text(
                                      (hasDeposit ? planFeeAmount : receipt.amount) > 0
                                          ? currencyFmt.format(hasDeposit ? planFeeAmount : receipt.amount)
                                          : '—',
                                      style: pw.TextStyle(fontSize: 11.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A')),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (hasDeposit && showDeposit)
                              pw.TableRow(
                                decoration: pw.BoxDecoration(
                                  border: pw.Border(top: pw.BorderSide(color: PdfColor.fromHex('#E2E8F0'), width: 0.8)),
                                ),
                                children: [
                                  pw.Padding(
                                    padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                    child: pw.Column(
                                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                                      children: [
                                        pw.Text(
                                          'Refundable Security Deposit',
                                          style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A')),
                                        ),
                                        pw.SizedBox(height: 2),
                                        pw.Text(
                                          'Held in trust during active membership • Refundable upon seat vacation',
                                          style: pw.TextStyle(fontSize: 7, color: PdfColor.fromHex('#64748B'), fontStyle: pw.FontStyle.italic),
                                        ),
                                      ],
                                    ),
                                  ),
                                  pw.Padding(
                                    padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                                    child: pw.Center(
                                      child: pw.Text(
                                        'Active Tenure',
                                        style: pw.TextStyle(fontSize: 7.5, color: PdfColor.fromHex('#64748B')),
                                      ),
                                    ),
                                  ),
                                  pw.Padding(
                                    padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                    child: pw.Align(
                                      alignment: pw.Alignment.centerRight,
                                      child: pw.Text(
                                        currencyFmt.format(depositAmount),
                                        style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A')),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                    pw.SizedBox(height: 8),

                    // ── 4. Financial Ledger Row (Transparent Background) ──
                    pw.Container(
                      padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: pw.BoxDecoration(
                        borderRadius: pw.BorderRadius.circular(8),
                        border: pw.Border.all(color: PdfColor.fromHex('#E2E8F0'), width: 1),
                      ),
                      child: pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: pw.CrossAxisAlignment.center,
                        children: [
                          // Left: Amount in Words
                          pw.Expanded(
                            child: pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text('AMOUNT IN WORDS', style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#475569'), letterSpacing: 0.6)),
                                pw.SizedBox(height: 2),
                                pw.Text(wordsText, style: pw.TextStyle(fontSize: 8.5, fontStyle: pw.FontStyle.italic, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#1E293B'))),
                                if (isGstInvoice) ...[
                                  pw.SizedBox(height: 2),
                                  pw.Text(
                                    'Taxable: ${currencyFmt.format(effectiveTaxableAmount)}  •  Total GST (${gstRate.toStringAsFixed(0)}%): ${currencyFmt.format(effectiveTotalTax)}',
                                    style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#475569')),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          pw.SizedBox(width: 14),
                          // Right: Balance Due & Solid Emerald Total Paid Box
                          pw.Row(
                            mainAxisSize: pw.MainAxisSize.min,
                            crossAxisAlignment: pw.CrossAxisAlignment.center,
                            children: [
                              pw.Column(
                                crossAxisAlignment: pw.CrossAxisAlignment.end,
                                children: [
                                  pw.Text('BALANCE DUE', style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#475569'), letterSpacing: 0.6)),
                                  pw.SizedBox(height: 2),
                                  pw.Text(balanceText, style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: balanceColor)),
                                  if (showNextDueDate) ...[
                                    pw.SizedBox(height: 2),
                                    pw.Text(
                                      isDue && student.paymentDueSince != null
                                          ? 'Due Since: ${DateFormat('dd MMM yyyy').format(student.paymentDueSince!)}'
                                          : 'Next Due: ${DateFormat('dd MMM yyyy').format(effectiveValidTo.add(const Duration(days: 1)))}',
                                      style: pw.TextStyle(fontSize: 7.0, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#475569')),
                                    ),
                                  ],
                                ],
                              ),
                              pw.SizedBox(width: 10),
                              pw.Container(
                                padding: const pw.EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                                decoration: pw.BoxDecoration(
                                  color: isAlertState ? PdfColor.fromHex('#DC2626') : primaryColor,
                                  borderRadius: pw.BorderRadius.circular(8),
                                ),
                                child: pw.Column(
                                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                                  children: [
                                    pw.Text(
                                      isVoided
                                          ? 'VOIDED AMOUNT'
                                          : (isRefund ? 'TOTAL REFUNDED' : 'TOTAL PAID'),
                                      style: pw.TextStyle(
                                        fontSize: 7,
                                        fontWeight: pw.FontWeight.bold,
                                        color: isAlertState ? PdfColor.fromHex('#FECACA') : onPrimarySubColor,
                                        letterSpacing: 0.6,
                                      ),
                                    ),
                                    pw.SizedBox(height: 2),
                                    pw.Text(
                                      receipt.amount > 0 ? currencyFmt.format(receipt.amount) : "₹0.00",
                                      style: pw.TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: pw.FontWeight.bold,
                                        color: isAlertState ? PdfColors.white : onPrimaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // ── Proportional Spacer: Leaves Document Center Clean for Logo Watermark ──
                    pw.Spacer(),

                    // ── 5. Terms & Admission Policy (Just Above QR & Stamp) ──
                    if (showTerms) ...[
                      pw.Container(
                        width: double.infinity,
                        padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: pw.BoxDecoration(
                          borderRadius: pw.BorderRadius.circular(8),
                          border: pw.Border.all(color: PdfColor.fromHex('#E2E8F0'), width: 0.8),
                        ),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text('TERMS & ADMISSION POLICY', style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#475569'), letterSpacing: 0.6)),
                            pw.SizedBox(height: 3),
                            if (customTerms.isNotEmpty)
                              pw.Text(sanitizePdfText(customTerms), style: pw.TextStyle(fontSize: 7.2, color: PdfColor.fromHex('#475569'), lineSpacing: 1.2))
                            else ...[
                              termBullet('Fees once paid are strictly non-refundable and non-transferable under any circumstances.'),
                              termBullet('Please preserve this digital or printed fee receipt for library entry and renewal identification.'),
                              termBullet('Strict pin-drop silence and disciplined decorum must be observed inside study zones at all times.'),
                            ],
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 8),
                    ],

                    // ── 6. Bottom Verification, Stamp & Signature ──────────
                          pw.Divider(thickness: 1, color: PdfColor.fromHex('#E2E8F0')),
                          pw.SizedBox(height: 8),
                          pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: pw.CrossAxisAlignment.end,
                            children: [
                              // Left: QR Code + Ledger Verification
                              pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.center,
                                children: [
                                  pw.Container(
                                    padding: const pw.EdgeInsets.all(3.5),
                                    decoration: pw.BoxDecoration(
                                      color: PdfColors.white,
                                      borderRadius: pw.BorderRadius.circular(6),
                                      border: pw.Border.all(color: PdfColor.fromHex('#E2E8F0'), width: 1),
                                    ),
                                    child: pw.BarcodeWidget(
                                      barcode: pw.Barcode.qrCode(),
                                      data: buildReceiptVerificationUrl(receipt),
                                      width: 48,
                                      height: 48,
                                    ),
                                  ),
                                  pw.SizedBox(width: 8),
                                  pw.Column(
                                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                                    children: [
                                      pw.Text('Scan to Verify Receipt', style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A'))),
                                      pw.SizedBox(height: 1.5),
                                      pw.Text(
                                        'Official digital verification via\n${cleanOrgName.isNotEmpty ? cleanOrgName : "Study Library"} Cloud Ledger',
                                        style: pw.TextStyle(fontSize: 7, color: PdfColor.fromHex('#64748B')),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              // Right: Stamp & Signature Overlay
                              pw.Stack(
                                alignment: pw.Alignment.bottomCenter,
                                children: [
                                  if (!isVoided && stampImage != null)
                                    pw.Padding(
                                      padding: const pw.EdgeInsets.only(bottom: 12),
                                      child: pw.Transform.rotate(
                                        // Negated so PDF Y-up coordinate space matches Flutter Y-down preview
                                        angle: -stampRotation * 3.14159 / 180,
                                        child: pw.Image(
                                          stampImage,
                                          width: 62 * stampScale,
                                          height: 62 * stampScale,
                                          fit: pw.BoxFit.contain,
                                        ),
                                      ),
                                    )
                                  else if (!isVoided && stampEnabled)
                                    pw.Padding(
                                      padding: const pw.EdgeInsets.only(bottom: 12),
                                      child: pw.Container(
                                        width: 56,
                                        height: 56,
                                        decoration: pw.BoxDecoration(
                                          shape: pw.BoxShape.circle,
                                          border: pw.Border.all(color: primaryColor, width: 1.5, style: pw.BorderStyle.dashed),
                                        ),
                                        child: pw.Transform.rotate(
                                          angle: -0.1,
                                          child: pw.Column(
                                            mainAxisAlignment: pw.MainAxisAlignment.center,
                                            children: [
                                              pw.Text('• ${cleanOrgName.length > 12 ? cleanOrgName.substring(0, 12) : cleanOrgName} •'.toUpperCase(), style: pw.TextStyle(fontSize: 5, fontWeight: pw.FontWeight.bold, color: primaryColor)),
                                              pw.Text('VERIFIED', style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold, color: primaryColor)),
                                              pw.Text('OFFICIAL SEAL', style: pw.TextStyle(fontSize: 4, color: primaryColor)),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  if (showSignature)
                                    pw.Column(
                                      children: [
                                        pw.Container(width: 135, height: 1.2, color: PdfColor.fromHex('#334155')),
                                        pw.SizedBox(height: 3),
                                        pw.Text('Authorized Signatory & Seal', style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A'))),
                                      ],
                                    ),
                                ],
                              ),
                            ],
                          ),
                          pw.SizedBox(height: 8),
                          pw.Divider(thickness: 0.6, color: primaryBorder),
                          pw.SizedBox(height: 3),
                          pw.Center(
                            child: pw.Text(
                              resolvedFooter.isNotEmpty
                                  ? resolvedFooter
                                  : 'Thank you for choosing ${cleanOrgName.isNotEmpty ? cleanOrgName : "Study Library Center"} • This is an electronically generated receipt verified on our cloud ledger.',
                              style: pw.TextStyle(fontSize: 7.5, color: primaryColor),
                              textAlign: pw.TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  Future<Uint8List> generateIdCardPdf(StudentModel student, LibraryModel library) async {
    return IdCardPdfService.generateIdCard(
      student: student,
      library: library,
    );
  }
}
