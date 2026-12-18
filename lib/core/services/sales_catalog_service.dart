import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:study_library/core/models/sales_catalog_models.dart';

final salesCatalogProvider = StreamProvider<SalesCatalogConfig>((ref) {
  return FirebaseFirestore.instance
      .collection('platform_config')
      .doc('sales_catalog')
      .snapshots()
      .map((snap) => SalesCatalogConfig.fromJson(snap.data()))
      .handleError((_, _) => SalesCatalogConfig.defaultConfig());
});

final contractTemplatesProvider = StreamProvider<ContractTemplatesConfig>((ref) {
  return FirebaseFirestore.instance
      .collection('platform_config')
      .doc('contract_templates')
      .snapshots()
      .map((snap) => ContractTemplatesConfig.fromJson(snap.data()))
      .handleError((_, _) => ContractTemplatesConfig.defaultConfig());
});

class SalesCatalogService {
  SalesCatalogService._();

  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Future<String> submitLeadAndContract({
    required String libraryName,
    required String ownerName,
    required String phone,
    String email = '',
    String city = '',
    required String selectedPlanId,
    required String selectedPlanName,
    required String billingTerm,
    required double totalPayable,
    required int seatsRequested,
    required int branchesRequested,
    required List<String> modulesSelected,
    required String contractTemplateId,
    required String contractId,
    bool contractAccepted = false,
    String notes = '',
  }) async {
    final doc = _db.collection('sales_leads').doc();
    await doc.set({
      'id': doc.id,
      'libraryName': libraryName.trim(),
      'ownerName': ownerName.trim(),
      'phone': phone.trim(),
      'email': email.trim(),
      'city': city.trim(),
      'selectedPlanId': selectedPlanId,
      'selectedPlanName': selectedPlanName,
      'billingTerm': billingTerm,
      'totalPayable': totalPayable,
      'seatsRequested': seatsRequested,
      'branchesRequested': branchesRequested,
      'modulesSelected': modulesSelected,
      'contractTemplateId': contractTemplateId,
      'contractId': contractId,
      'contractAccepted': contractAccepted,
      'status': contractAccepted ? 'contract_sent' : 'new',
      'notes': notes.trim(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    return doc.id;
  }

  static String _asciiSafe(String s) {
    return s
        .replaceAll('₹', 'Rs. ')
        .replaceAll('•', '-')
        .replaceAll('—', '-')
        .replaceAll('–', '-')
        .replaceAll('×', 'x');
  }

  static Future<Uint8List> generateContractPdfBytes({
    required String contractId,
    required String title,
    required String subtitle,
    required String renderedBody,
    required DynamicSalesContact contact,
    String clientLibraryName = '',
    String clientOwnerName = '',
    String clientPhone = '',
    String clientEmail = '',
    String clientCity = '',
    String planName = '',
    String billingTermLabel = '',
    String seatLimit = '',
    String studentLimit = '',
    String branchLimit = '',
    String totalPayable = '',
    String effectiveDate = '',
    String expiryDate = '',
    List<String> includedModules = const [],
    List<String> highlights = const [],
  }) async {
    pw.Font? regularFont;
    pw.Font? boldFont;
    try {
      regularFont = await PdfGoogleFonts.notoSansRegular();
      boldFont = await PdfGoogleFonts.notoSansBold();
    } catch (_) {
      regularFont = null;
      boldFont = null;
    }

    final hasUnicodeFont = regularFont != null && boldFont != null;
    String t(String input) => hasUnicodeFont ? input : _asciiSafe(input);

    final doc = pw.Document(
      theme: hasUnicodeFont
          ? pw.ThemeData.withFont(base: regularFont, bold: boldFont)
          : null,
    );

    final lines = renderedBody
        .split('\n')
        .map((e) => e.trimRight())
        .where((e) => e.isNotEmpty)
        .toList();

    pw.Widget tableRow(String k, String v, {bool shaded = false}) {
      return pw.Container(
        color: shaded ? PdfColor.fromHex('#F8FAFC') : PdfColors.white,
        padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.SizedBox(
              width: 145,
              child: pw.Text(t(k), style: pw.TextStyle(fontSize: 9.5, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#334155'))),
            ),
            pw.Expanded(
              child: pw.Text(t(v), style: pw.TextStyle(fontSize: 9.5, color: PdfColor.fromHex('#0F172A'))),
            ),
          ],
        ),
      );
    }

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(28),
        build: (ctx) => [
          // Executive Header
          pw.Container(
            padding: const pw.EdgeInsets.all(14),
            decoration: pw.BoxDecoration(
              color: PdfColor.fromHex('#0F172A'),
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'STUDYHUB DIGITAL AGREEMENT',
                        style: pw.TextStyle(color: PdfColors.white, fontSize: 15, fontWeight: pw.FontWeight.bold),
                      ),
                      pw.SizedBox(height: 3),
                      pw.Text(
                        t(subtitle.isEmpty ? title : subtitle),
                        style: pw.TextStyle(color: PdfColor.fromHex('#CBD5E1'), fontSize: 9.5),
                      ),
                    ],
                  ),
                ),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Container(
                      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: pw.BoxDecoration(
                        color: PdfColor.fromHex('#0F766E'),
                        borderRadius: pw.BorderRadius.circular(4),
                      ),
                      child: pw.Text(
                        'PENDING SUPER-ADMIN REVIEW',
                        style: pw.TextStyle(color: PdfColors.white, fontSize: 7.5, fontWeight: pw.FontWeight.bold),
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      contractId,
                      style: pw.TextStyle(color: PdfColor.fromHex('#5EEAD4'), fontSize: 10, fontWeight: pw.FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 12),

          // 2-Column Parties Summary
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.all(10),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColor.fromHex('#CBD5E1')),
                    borderRadius: pw.BorderRadius.circular(6),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('PROVIDER / LICENSOR', style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F766E'))),
                      pw.SizedBox(height: 3),
                      pw.Text(t(contact.ownerName), style: pw.TextStyle(fontSize: 10.5, fontWeight: pw.FontWeight.bold)),
                      pw.Text(t('${contact.ownerTitle} • StudyHub'), style: const pw.TextStyle(fontSize: 8.5)),
                      pw.Text(t('${contact.email} • +91 ${contact.cleanPhone}'), style: const pw.TextStyle(fontSize: 8.5)),
                    ],
                  ),
                ),
              ),
              pw.SizedBox(width: 10),
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.all(10),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColor.fromHex('#CBD5E1')),
                    borderRadius: pw.BorderRadius.circular(6),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('CLIENT / LICENSEE', style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F766E'))),
                      pw.SizedBox(height: 3),
                      pw.Text(
                        t(clientLibraryName.isEmpty ? 'Prospect Library (Draft Quote)' : clientLibraryName),
                        style: pw.TextStyle(fontSize: 10.5, fontWeight: pw.FontWeight.bold),
                      ),
                      pw.Text(
                        t('${clientOwnerName.isEmpty ? "Authorised Signatory" : clientOwnerName}${clientCity.isNotEmpty ? " • $clientCity" : ""}'),
                        style: const pw.TextStyle(fontSize: 8.5),
                      ),
                      pw.Text(
                        t('${clientPhone.isEmpty ? "-" : clientPhone}${clientEmail.isNotEmpty ? " • $clientEmail" : ""}'),
                        style: const pw.TextStyle(fontSize: 8.5),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 12),

          // Commercial & Plan Schedule Table
          if (planName.isNotEmpty) ...[
            pw.Container(
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColor.fromHex('#CBD5E1')),
                borderRadius: pw.BorderRadius.circular(6),
              ),
              child: pw.Column(
                children: [
                  pw.Container(
                    width: double.infinity,
                    padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    color: PdfColor.fromHex('#F1F5F9'),
                    child: pw.Text('COMMERCIAL & PLAN SCHEDULE', style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColor.fromHex('#0F172A'))),
                  ),
                  tableRow('Subscribed Plan', '$planName ($billingTermLabel)'),
                  tableRow('Capacity Quotas', '$seatLimit Seats • $studentLimit Students • $branchLimit Branch(es)', shaded: true),
                  tableRow('Effective / Term', '$effectiveDate to $expiryDate'),
                  tableRow('Included Modules', includedModules.isEmpty ? 'Core Seat, Student & ID Pass Suite' : includedModules.join(', '), shaded: true),
                  if (highlights.isNotEmpty)
                    tableRow('Plan Features', highlights.map((h) => '• $h').join('\n')),
                  tableRow('Total Payable', totalPayable, shaded: true),
                ],
              ),
            ),
            pw.SizedBox(height: 12),
          ],

          // Dynamic Agreement Clauses
          ...lines.map((line) {
            final isHeading = RegExp(r'^\d+\.\s+[A-Z]').hasMatch(line) ||
                (line == line.toUpperCase() && line.length > 6);
            return pw.Padding(
              padding: pw.EdgeInsets.only(bottom: isHeading ? 4 : 3, top: isHeading ? 6 : 0),
              child: pw.Text(
                t(line),
                style: pw.TextStyle(
                  fontSize: isHeading ? 10 : 9.2,
                  fontWeight: isHeading ? pw.FontWeight.bold : pw.FontWeight.normal,
                  color: isHeading ? PdfColor.fromHex('#0F172A') : PdfColor.fromHex('#334155'),
                  lineSpacing: 2.0,
                ),
              ),
            );
          }),
          pw.SizedBox(height: 18),
          pw.Divider(color: PdfColor.fromHex('#CBD5E1')),
          pw.SizedBox(height: 8),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('Provider / Licensor', style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold)),
                  pw.Text(t(contact.ownerName), style: const pw.TextStyle(fontSize: 9.5)),
                  pw.Text(t('${contact.email} • +91 ${contact.cleanPhone}'), style: const pw.TextStyle(fontSize: 8)),
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                children: [
                  pw.Text('Client Authorised Acceptance', style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold)),
                  pw.Text(t(clientLibraryName.isEmpty ? 'Generated via StudyHub Portal' : clientLibraryName), style: const pw.TextStyle(fontSize: 9.5)),
                  pw.Text('Ref: $contractId', style: const pw.TextStyle(fontSize: 8)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
    return doc.save();
  }

  static Future<void> shareOrDownloadContractPdf({
    required Uint8List bytes,
    required String contractId,
  }) async {
    await Printing.sharePdf(
      bytes: bytes,
      filename: 'StudyHub_Agreement_$contractId.pdf',
    );
  }
}
