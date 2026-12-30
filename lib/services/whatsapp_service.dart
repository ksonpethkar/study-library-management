import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/services/runtime_tenant_resolver.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/services/upi_intent_service.dart';
import 'package:study_library/core/widgets/whatsapp_preview_sheet.dart';
import 'package:study_library/services/message_template_service.dart';
import 'package:study_library/services/plan_calculator_service.dart';

/// WhatsAppService provides methods to communicate with students via WhatsApp.
/// Uses url_launcher to open the WhatsApp app with a pre-filled message.
/// When [context] is provided, an interactive preview sheet is displayed first,
/// allowing the user to review, edit, or cancel before launching WhatsApp.
class WhatsAppService {
  /// Resolves the default WhatsApp message language cleanly without mislabeling
  /// Hindi (Devanagari) templates as Marathi.
  static String detectTemplateLanguage(String? adminTemplate, {String fallback = 'en'}) {
    final t = (adminTemplate ?? '').trim();
    if (t.isEmpty) return fallback;
    if (RegExp(r'[\u0900-\u097F]').hasMatch(t)) {
      // Distinguish common Marathi markers from Hindi markers in Devanagari script.
      final hasMarathiMarker = RegExp(r'(आहे|आहोत|नाही|आपली|तुमची|आपले|अभ्यासिका|सस्नेह|करावे|राहतील|कृपया लवकरात|झाले)').hasMatch(t);
      final hasHindiMarker = RegExp(r'(है|हैं|नहीं|आपकी|आपका|कृपया|छात्र|लाइब्रेरी|सदस्यता|करें|रहेगा|धन्यवाद।)').hasMatch(t);
      if (hasHindiMarker && !hasMarathiMarker) return 'hi';
      return 'mr';
    }
    return 'en';
  }

  /// Normalizes a phone number for WhatsApp (`wa.me`) links, defaulting 10-digit
  /// Indian numbers to `91` and stripping leading `0` on 11-digit numbers.
  static String formatWhatsAppPhone(String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return '';
    if (digits.length == 10) return '91$digits';
    if (digits.length == 11 && digits.startsWith('0')) {
      return '91${digits.substring(1)}';
    }
    return digits;
  }

  /// Opens WhatsApp with the given phone number and message.
  /// If [context] is passed and mounted, displays a preview dialog first.
  Future<bool> sendMessage(
    String phone,
    String message, {
    BuildContext? context,
    String? recipientName,
    String? title,
    Map<String, String>? multilingualMessages,
    String? defaultLanguage,
  }) async {
    String enrichedMessage = message.trim();
    final baseUrl = RuntimeTenantResolver.effectiveWebBaseUrl;
    final host = baseUrl.replaceFirst(RegExp(r'^https?://'), '').replaceAll(RegExp(r'/$'), '');
    if (enrichedMessage.isNotEmpty && !enrichedMessage.contains(host)) {
      enrichedMessage = '$enrichedMessage\n\n🌐 *Student Portal:*\n$baseUrl/app/';
    }

    String finalMessage = enrichedMessage;
    if (context != null && context.mounted) {
      final confirmed = await WhatsAppPreviewSheet.show(
        context,
        phone: phone,
        message: enrichedMessage,
        recipientName: recipientName,
        title: title,
        multilingualMessages: multilingualMessages,
        defaultLanguage: defaultLanguage,
      );
      if (confirmed == null) return false;
      finalMessage = confirmed;
    }

    final withCode = formatWhatsAppPhone(phone);
    if (withCode.isEmpty) return false;
    
    // Construct clean URI with UTF-8 encoding for emojis.
    // On Web/Windows, use api.whatsapp.com/send directly to avoid wa.me redirect mangling 4-byte emojis.
    final uri = kIsWeb
        ? Uri.https('api.whatsapp.com', '/send', {'phone': withCode, 'text': finalMessage})
        : Uri.https('wa.me', '/$withCode', {'text': finalMessage});

    if (await canLaunchUrl(uri)) {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    }

    // Fallback to whatsapp:// protocol for installed mobile apps
    final appUri = Uri.parse('whatsapp://send?phone=$withCode&text=${Uri.encodeComponent(finalMessage)}');
    if (await canLaunchUrl(appUri)) {
      return await launchUrl(appUri, mode: LaunchMode.externalApplication);
    }
    return false;
  }

  /// Sends a polite, itemized payment receipt confirmation to the student.
  /// Backward compatible with positional arguments (phone, studentName, libraryName, amount, receiptNumber).
  Future<bool> sendPaymentConfirmation(
    String phone,
    String studentName,
    String libraryName,
    double amount,
    String receiptNumber, {
    String? planName,
    String? seatLabel,
    String? validFromDate,
    String? expiryDate,
    String? paymentMethod,
    double? remainingDue,
    String? receiptUrl,
    String? libraryHelpline,
    String? paymentDate,
    String? adminTemplate,
    BuildContext? context,
  }) async {
    final formattedDate = paymentDate ?? DateFormat('dd MMM yyyy').format(DateTime.now());

    final enMsg = MessageTemplateService.substitute(
      MessageTemplateService.defaultPaymentReceiptTemplate,
      studentName: studentName,
      libraryName: libraryName,
      amount: amount.toStringAsFixed(0),
      receiptNumber: receiptNumber,
      planName: planName,
      seatLabel: seatLabel,
      validFromDate: validFromDate,
      expiryDate: expiryDate,
      paymentMethod: paymentMethod,
      dueAmount: remainingDue?.toStringAsFixed(0) ?? '0',
      receiptUrl: receiptUrl,
      libraryHelpline: libraryHelpline,
      paymentDate: formattedDate,
    );

    final mrMsg = MessageTemplateService.substitute(
      MessageTemplateService.paymentReceiptMarathi,
      studentName: studentName,
      libraryName: libraryName,
      amount: amount.toStringAsFixed(0),
      receiptNumber: receiptNumber,
      planName: planName,
      seatLabel: seatLabel,
      validFromDate: validFromDate,
      expiryDate: expiryDate,
      paymentMethod: paymentMethod,
      dueAmount: remainingDue?.toStringAsFixed(0) ?? '0',
      receiptUrl: receiptUrl,
      libraryHelpline: libraryHelpline,
      paymentDate: formattedDate,
    );

    final hiMsg = MessageTemplateService.substitute(
      MessageTemplateService.paymentReceiptHindi,
      studentName: studentName,
      libraryName: libraryName,
      amount: amount.toStringAsFixed(0),
      receiptNumber: receiptNumber,
      planName: planName,
      seatLabel: seatLabel,
      validFromDate: validFromDate,
      expiryDate: expiryDate,
      paymentMethod: paymentMethod,
      dueAmount: remainingDue?.toStringAsFixed(0) ?? '0',
      receiptUrl: receiptUrl,
      libraryHelpline: libraryHelpline,
      paymentDate: formattedDate,
    );

    final multi = {'en': enMsg, 'mr': mrMsg, 'hi': hiMsg};
    final defaultLang = detectTemplateLanguage(adminTemplate);
    final defaultMsg = multi[defaultLang] ?? enMsg;

    return await sendMessage(
      phone,
      defaultMsg,
      context: context,
      recipientName: studentName,
      title: 'Fee Receipt Preview',
      multilingualMessages: multi,
      defaultLanguage: defaultLang,
    );
  }

  /// Sends a courteous dues balance reminder with UPI payment information.
  Future<bool> sendDueReminder({
    required String phone,
    required String studentName,
    required String libraryName,
    required double dueAmount,
    String? planName,
    String? seatLabel,
    String? dueDate,
    String? membershipId,
    String? libraryHelpline,
    String? libraryUpiId,
    String? adminTemplate,
    BuildContext? context,
  }) async {
    final enMsg = MessageTemplateService.substitute(
      MessageTemplateService.defaultDueReminderTemplate,
      studentName: studentName,
      libraryName: libraryName,
      dueAmount: dueAmount.toStringAsFixed(0),
      planName: planName,
      seatLabel: seatLabel,
      dueDate: dueDate,
      membershipId: membershipId,
      libraryHelpline: libraryHelpline,
      libraryUpiId: libraryUpiId,
    );

    final mrMsg = MessageTemplateService.substitute(
      MessageTemplateService.dueReminderMarathi,
      studentName: studentName,
      libraryName: libraryName,
      dueAmount: dueAmount.toStringAsFixed(0),
      planName: planName,
      seatLabel: seatLabel,
      dueDate: dueDate,
      membershipId: membershipId,
      libraryHelpline: libraryHelpline,
      libraryUpiId: libraryUpiId,
    );

    final hiMsg = MessageTemplateService.substitute(
      MessageTemplateService.dueReminderHindi,
      studentName: studentName,
      libraryName: libraryName,
      dueAmount: dueAmount.toStringAsFixed(0),
      planName: planName,
      seatLabel: seatLabel,
      dueDate: dueDate,
      membershipId: membershipId,
      libraryHelpline: libraryHelpline,
      libraryUpiId: libraryUpiId,
    );

    final multi = {'en': enMsg, 'mr': mrMsg, 'hi': hiMsg};
    final defaultLang = detectTemplateLanguage(adminTemplate);
    final defaultMsg = multi[defaultLang] ?? enMsg;

    return await sendMessage(
      phone,
      defaultMsg,
      context: context,
      recipientName: studentName,
      title: 'Fee Due Reminder Preview',
      multilingualMessages: multi,
      defaultLanguage: defaultLang,
    );
  }

  /// Sends a receipt URL to the student.
  Future<bool> sendReceipt(
    String phone,
    String receiptUrl, {
    String libraryName = '',
    String? studentName,
    BuildContext? context,
  }) async {
    final libStr = libraryName.isNotEmpty ? ' from $libraryName' : '';
    final message = 'Hi! Here is your payment receipt$libStr:\n$receiptUrl\n\nThank you!';
    return await sendMessage(
      phone,
      message,
      context: context,
      recipientName: studentName,
      title: 'Payment Receipt Link Preview',
    );
  }

  /// Sends a welcome message to a newly registered student.
  /// If [adminTemplate] is provided (library.whatsappWelcomeTemplate), it is used
  /// with full variable substitution via MessageTemplateService.
  Future<bool> sendWelcomeMessage(
    String phone,
    String studentName,
    String libraryName, {
    String adminTemplate = '',
    String membershipId = '',
    String planName = '',
    String seatLabel = '',
    String expiryDate = '',
    String validFromDate = '',
    String amount = '',
    String dueAmount = '',
    String libraryUpiId = '',
    String paymentMethod = '',
    String libraryAddress = '',
    String libraryHelpline = '',
    String shiftTiming = '',
    String shiftName = '',
    BuildContext? context,
  }) async {
    final enTemplate = MessageTemplateService.defaultWelcomeTemplate;
    final mrTemplate = MessageTemplateService.welcomeMarathi;
    final hiTemplate = MessageTemplateService.welcomeHindi;

    final enMsg = MessageTemplateService.substitute(
      (adminTemplate.isNotEmpty && !RegExp(r'[\u0900-\u097F]').hasMatch(adminTemplate)) ? adminTemplate : enTemplate,
      studentName: studentName,
      libraryName: libraryName,
      membershipId: membershipId,
      planName: planName,
      seatLabel: seatLabel,
      expiryDate: expiryDate,
      validFromDate: validFromDate,
      amount: amount,
      dueAmount: dueAmount,
      libraryUpiId: libraryUpiId,
      paymentMethod: paymentMethod,
      libraryAddress: libraryAddress,
      libraryHelpline: libraryHelpline,
      shiftTiming: shiftTiming,
      shiftName: shiftName,
    );

    final mrMsg = MessageTemplateService.substitute(
      (adminTemplate.isNotEmpty && RegExp(r'[\u0900-\u097F]').hasMatch(adminTemplate)) ? adminTemplate : mrTemplate,
      studentName: studentName,
      libraryName: libraryName,
      membershipId: membershipId,
      planName: planName,
      seatLabel: seatLabel,
      expiryDate: expiryDate,
      validFromDate: validFromDate,
      amount: amount,
      dueAmount: dueAmount,
      libraryUpiId: libraryUpiId,
      paymentMethod: paymentMethod,
      libraryAddress: libraryAddress,
      libraryHelpline: libraryHelpline,
      shiftTiming: shiftTiming,
      shiftName: shiftName,
    );

    final hiMsg = MessageTemplateService.substitute(
      hiTemplate,
      studentName: studentName,
      libraryName: libraryName,
      membershipId: membershipId,
      planName: planName,
      seatLabel: seatLabel,
      expiryDate: expiryDate,
      validFromDate: validFromDate,
      amount: amount,
      dueAmount: dueAmount,
      libraryUpiId: libraryUpiId,
      paymentMethod: paymentMethod,
      libraryAddress: libraryAddress,
      libraryHelpline: libraryHelpline,
      shiftTiming: shiftTiming,
      shiftName: shiftName,
    );

    final multi = {'en': enMsg, 'mr': mrMsg, 'hi': hiMsg};
    final defaultLang = detectTemplateLanguage(adminTemplate);
    final defaultMsg = multi[defaultLang] ?? enMsg;

    return await sendMessage(
      phone,
      defaultMsg,
      context: context,
      recipientName: studentName,
      title: 'Welcome Message Preview',
      multilingualMessages: multi,
      defaultLanguage: defaultLang,
    );
  }

  /// Sends a courteous, encouraging renewal reminder for upcoming or past expiry.
  Future<bool> sendExpiryReminder(
    String phone,
    String studentName,
    int daysRemaining, {
    String libraryName = '',
    String seatLabel = '',
    String? expiryDate,
    String? libraryHelpline,
    String? libraryUpiId,
    String? adminTemplate,
    BuildContext? context,
  }) async {
    final libName = libraryName.isNotEmpty ? libraryName : 'Study Library';

    final enMsg = MessageTemplateService.substitute(
      MessageTemplateService.defaultExpiryReminderTemplate,
      studentName: studentName,
      libraryName: libName,
      seatLabel: seatLabel,
      expiryDate: expiryDate,
      libraryHelpline: libraryHelpline,
      libraryUpiId: libraryUpiId,
      daysRemaining: daysRemaining.toString(),
    );

    final mrMsg = MessageTemplateService.substitute(
      MessageTemplateService.expiryReminderMarathi,
      studentName: studentName,
      libraryName: libName,
      seatLabel: seatLabel,
      expiryDate: expiryDate,
      libraryHelpline: libraryHelpline,
      libraryUpiId: libraryUpiId,
      daysRemaining: daysRemaining.toString(),
    );

    final hiMsg = MessageTemplateService.substitute(
      MessageTemplateService.expiryReminderHindi,
      studentName: studentName,
      libraryName: libName,
      seatLabel: seatLabel,
      expiryDate: expiryDate,
      libraryHelpline: libraryHelpline,
      libraryUpiId: libraryUpiId,
      daysRemaining: daysRemaining.toString(),
    );

    final multi = {'en': enMsg, 'mr': mrMsg, 'hi': hiMsg};
    final defaultLang = detectTemplateLanguage(adminTemplate);
    final defaultMsg = multi[defaultLang] ?? enMsg;

    return await sendMessage(
      phone,
      defaultMsg,
      context: context,
      recipientName: studentName,
      title: 'Plan Renewal Reminder Preview',
      multilingualMessages: multi,
      defaultLanguage: defaultLang,
    );
  }

  /// Sends multi-stage renewal reminder (T-3, T-0, T+2) with dynamic UPI pay-link
  Future<bool> sendStageRenewalReminder(
    String phone,
    String studentName,
    String stage, {
    String libraryName = '',
    String seatLabel = '',
    String? expiryDate,
    String? libraryHelpline,
    String? libraryUpiId,
    double? renewalAmount,
    BuildContext? context,
  }) async {
    final libName = libraryName.isNotEmpty ? libraryName : TenantConfig.appName;
    final seatText = seatLabel.trim().isNotEmpty
        ? SeatHelper.formatDeskLabel(seatId: seatLabel, rawLabel: seatLabel)
        : 'your allocated desk';
    final amtText = renewalAmount != null && renewalAmount > 0 ? '₹${renewalAmount.toStringAsFixed(0)}' : 'your membership fee';
    // Business Merchant (P2M) UPI link: includes MCC 8299, unique txn ref, and exact amount for both < ₹2,000 and > ₹2,000
    final upiLink = (libraryUpiId != null && UpiIntentService.isValidVpa(libraryUpiId))
        ? UpiIntentService.buildMerchantPaymentUri(
            upiId: libraryUpiId,
            payeeName: libName,
            amount: renewalAmount ?? 0,
            txnRef: UpiIntentService.generateTxnRef(prefix: 'WAREN', seed: studentName),
            note: 'Renewal $studentName',
          )
        : null;

    final buffer = StringBuffer();
    if (stage == 'T-3') {
      buffer
        ..writeln('📅 *Upcoming Renewal in 3 Days — $libName*')
        ..writeln()
        ..writeln('Dear *$studentName*,')
        ..writeln('Your study desk subscription for *$seatText* completes in *3 days* (Valid till: *${expiryDate ?? "soon"}*).')
        ..writeln()
        ..writeln('To ensure uninterrupted study hours and retain your dedicated seat, please renew before expiration.')
        ..writeln()
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('💳 *RENEWAL PAYMENT*')
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('💰 Amount: *$amtText*');
      if (libraryUpiId != null && libraryUpiId.isNotEmpty) {
        buffer.writeln('📲 UPI ID: `$libraryUpiId`');
        if (upiLink != null) {
          buffer.writeln('🔗 Tap to Pay via UPI: $upiLink');
        }
      }
    } else if (stage == 'T-0') {
      buffer
        ..writeln('⚠️ *Membership Expires Today! — $libName*')
        ..writeln()
        ..writeln('Dear *$studentName*,')
        ..writeln('Today is the *final day* of your active pass for *$seatText*.')
        ..writeln()
        ..writeln('Kindly settle your renewal today to avoid entering the grace queue and retain your desk.')
        ..writeln()
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('💳 *INSTANT RENEWAL*')
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('💰 Amount: *$amtText*');
      if (libraryUpiId != null && libraryUpiId.isNotEmpty) {
        buffer.writeln('📲 UPI ID: `$libraryUpiId`');
        if (upiLink != null) {
          buffer.writeln('🔗 Tap to Pay via UPI: $upiLink');
        }
      }
    } else {
      buffer
        ..writeln('🚨 *Final Grace Period Notice — Desk Auto-Release Tomorrow*')
        ..writeln()
        ..writeln('Dear *$studentName*,')
        ..writeln('Your grace period for *$seatText* at *$libName* ends *tomorrow*.')
        ..writeln()
        ..writeln('As per study center policy, unrenewed desks are automatically released to the waiting list. Settle today to prevent desk reassignment.')
        ..writeln()
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('💳 *URGENT SETTLEMENT*')
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('💰 Amount: *$amtText*');
      if (libraryUpiId != null && libraryUpiId.isNotEmpty) {
        buffer.writeln('📲 UPI ID: `$libraryUpiId`');
        if (upiLink != null) {
          buffer.writeln('🔗 Tap to Pay via UPI: $upiLink');
        }
      }
    }

    if (libraryHelpline != null && libraryHelpline.isNotEmpty) {
      buffer.writeln('\n📞 Reception Helpline: $libraryHelpline');
    }
    buffer.writeln('\nThank you for studying with us! 🙏');

    final stageType = stage == 'T-3'
        ? 'stage_renewal_t3'
        : (stage == 'T-0' ? 'stage_renewal_t0' : 'stage_renewal_grace');
    final multi = MessageTemplateService.buildMultilingualMessages(
      type: stageType,
      studentName: studentName,
      libraryName: libName,
      seatLabel: seatText,
      expiryDate: expiryDate ?? 'soon',
      amount: renewalAmount != null && renewalAmount > 0 ? renewalAmount.toStringAsFixed(0) : '0',
      libraryUpiId: libraryUpiId ?? '',
      libraryHelpline: libraryHelpline ?? '',
    );

    return await sendMessage(
      phone,
      buffer.toString(),
      context: context,
      recipientName: studentName,
      title: 'Renewal Reminder ($stage)',
      multilingualMessages: multi,
    );
  }

  /// Sends a 2-hour waitlist reservation offer message with hold countdown
  Future<bool> sendWaitlistHoldOffer(
    String phone,
    String studentName,
    String seatLabel, {
    String libraryName = '',
    String sectionName = '',
    int holdHours = 2,
    String? libraryHelpline,
    String? adminTemplate,
    BuildContext? context,
  }) async {
    final libName = libraryName.isNotEmpty ? libraryName : TenantConfig.appName;
    String finalMessage;
    if (adminTemplate != null && adminTemplate.trim().isNotEmpty) {
      finalMessage = MessageTemplateService.substitute(
        adminTemplate,
        studentName: studentName,
        libraryName: libName,
        seatLabel: seatLabel,
        libraryHelpline: libraryHelpline,
      );
    } else {
      final buffer = StringBuffer()
        ..writeln('🎉 *Seat Opportunity Alert — $libName*')
        ..writeln()
        ..writeln('Dear *$studentName*,')
        ..writeln('Good news! A desk has just been vacated and you are *#1 on our Waiting List*! 🌟')
        ..writeln()
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('💺 *RESERVED DESK DETAILS*')
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('📍 Section: *${sectionName.isNotEmpty ? sectionName : "Main Hall"}*')
        ..writeln('💺 Desk: *Seat #$seatLabel*')
        ..writeln('⏳ Hold Timer: *Priority $holdHours-Hour Reservation*')
        ..writeln('━━━━━━━━━━━━━━━━━━━━━\n')
        ..writeln('We are holding this desk exclusively for you for the next *$holdHours hours*. Please visit the reception desk or reply to confirm your admission before the timer expires.\n');

      if (libraryHelpline != null && libraryHelpline.isNotEmpty) {
        buffer.writeln('📞 Reception Helpline: $libraryHelpline');
      }
      buffer.writeln('\nWe look forward to welcoming you! 📚✨');
      finalMessage = buffer.toString();
    }

    return await sendMessage(
      phone,
      finalMessage,
      context: context,
      recipientName: studentName,
      title: 'Waitlist Priority Hold Offer',
    );
  }

  /// Sends a seat assignment confirmation.
  Future<bool> sendSeatAssigned(
    String phone,
    String studentName,
    String seatLabel,
    String sectionName, {
    String libraryName = '',
    String? shiftName,
    String? shiftTiming,
    String? libraryHelpline,
    BuildContext? context,
  }) async {
    final libStr = libraryName.isNotEmpty ? ' at *$libraryName*' : '';
    final buffer = StringBuffer()
      ..writeln('💺 *Seat Allocation Update*')
      ..writeln()
      ..writeln('Dear *$studentName*,')
      ..writeln('Your seating arrangement$libStr has been confirmed:')
      ..writeln()
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('📍 *ASSIGNMENT DETAILS*')
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('🏛️ *Section:* $sectionName')
      ..writeln('💺 *Assigned Seat:* *$seatLabel*');

    if (shiftName != null && shiftName.isNotEmpty) {
      final timeStr = (shiftTiming != null && shiftTiming.isNotEmpty) ? ' ($shiftTiming)' : '';
      buffer.writeln('⏰ *Shift:* $shiftName$timeStr');
    }

    buffer
      ..writeln()
      ..writeln('Please occupy your designated seat during your next visit. We appreciate your cooperation in maintaining study hall decorum!');

    if (libraryHelpline != null && libraryHelpline.isNotEmpty) {
      buffer.writeln('📞 *Helpline:* $libraryHelpline');
    }

    buffer
      ..writeln()
      ..writeln('Warm regards,')
      ..writeln('*Administration Team*');

    return await sendMessage(
      phone,
      buffer.toString(),
      context: context,
      recipientName: studentName,
      title: 'Seat Allocation Preview',
    );
  }

  /// Sends a seat shift/change confirmation when student moves to a new seat.
  Future<bool> sendSeatChanged({
    required String phone,
    required String studentName,
    required String libraryName,
    required String newSeatLabel,
    required String newSectionName,
    String? previousSeatLabel,
    String? shiftName,
    String? shiftTiming,
    BuildContext? context,
  }) async {
    final prevText = (previousSeatLabel != null && previousSeatLabel.isNotEmpty)
        ? ' from *$previousSeatLabel*'
        : '';
    final buffer = StringBuffer()
      ..writeln('🔄 *Seat Shift Confirmation — $libraryName*')
      ..writeln()
      ..writeln('Dear *$studentName*,')
      ..writeln('Your request to shift seats$prevText has been approved and updated.')
      ..writeln()
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('🆕 *NEW SEATING DETAILS*')
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('🏛️ *New Section:* $newSectionName')
      ..writeln('💺 *New Seat Number:* *$newSeatLabel*');

    if (shiftName != null && shiftName.isNotEmpty) {
      final timeStr = (shiftTiming != null && shiftTiming.isNotEmpty) ? ' ($shiftTiming)' : '';
      buffer.writeln('⏰ *Shift:* $shiftName$timeStr');
    }

    buffer
      ..writeln()
      ..writeln('Your records have been synchronized on the library system. Happy studying! 📖✨')
      ..writeln()
      ..writeln('Warm regards,')
      ..writeln('*$libraryName Admin Desk*');

    return await sendMessage(
      phone,
      buffer.toString(),
      context: context,
      recipientName: studentName,
      title: 'Seat Shift Confirmation Preview',
    );
  }

  /// Sends a notification when a seat opens up for a waitlisted student.
  /// Supports custom admin templates with variable substitutions via MessageTemplateService.
  Future<bool> sendWaitingListPromotion({
    required String phone,
    required String studentName,
    required String libraryName,
    required String seatLabel,
    required String sectionName,
    String? planName,
    String? libraryHelpline,
    String? libraryAddress,
    String? libraryUpiId,
    String? adminTemplate,
    int holdHours = 24,
    BuildContext? context,
  }) async {
    // Guard: never leak raw Firestore numeric/timestamp IDs into customer messages
    final safeSectionName = (sectionName.trim().isEmpty || RegExp(r'^\d{10,}$').hasMatch(sectionName.trim()))
        ? 'Main Hall'
        : sectionName.trim();

    String finalMessage;
    if (adminTemplate != null && adminTemplate.trim().isNotEmpty) {
      final isDevanagari = RegExp(r'[\u0900-\u097F]').hasMatch(adminTemplate);
      final localizedSeatLabel = (seatLabel == 'Available Desk' && isDevanagari)
          ? 'उपलब्ध सीट'
          : seatLabel;
      finalMessage = MessageTemplateService.substitute(
        adminTemplate,
        studentName: studentName,
        libraryName: libraryName,
        seatLabel: localizedSeatLabel,
        planName: planName ?? safeSectionName,
        libraryAddress: libraryAddress,
        libraryHelpline: libraryHelpline,
        libraryUpiId: libraryUpiId,
        holdingHours: holdHours.toString(),
      );
    } else {
      final buffer = StringBuffer()
        ..writeln('🎉 *Good News! Seat Available at $libraryName*')
        ..writeln()
        ..writeln('Dear *$studentName*,')
        ..writeln('A study seat has become available for your preferred subscription!')
        ..writeln()
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('💺 *RESERVED SEAT OFFER*')
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('🏛️ *Section:* $safeSectionName')
        ..writeln('💺 *Seat:* *$seatLabel*');

      if (planName != null && planName.isNotEmpty) {
        buffer.writeln('📦 *Plan:* $planName');
      }

      buffer
        ..writeln()
        ..writeln('This seat is reserved for you for the next $holdHours hours. Kindly visit reception or confirm your admission to secure it.');

      if (libraryAddress != null && libraryAddress.isNotEmpty) {
        buffer.writeln('📍 *Address:* $libraryAddress');
      }

      if (libraryHelpline != null && libraryHelpline.isNotEmpty) {
        buffer.writeln('📞 *Helpline / WhatsApp:* $libraryHelpline');
      }

      buffer
        ..writeln()
        ..writeln('— *Team $libraryName*');

      finalMessage = buffer.toString();
    }

    return await sendMessage(
      phone,
      finalMessage,
      context: context,
      recipientName: studentName,
      title: 'Waiting List Seat Offer Preview',
    );
  }

  /// Sends an official early exit pro-rata settlement confirmation & refund voucher to the student.
  Future<bool> sendEarlyExitSettlement({
    required String phone,
    required String studentName,
    required String libraryName,
    required String voucherNumber,
    required int usedDays,
    required int totalDays,
    required double fairUsageFee,
    required double processingFee,
    required double netRefund,
    required String refundMethod,
    String? referenceNumber,
    String? seatLabel,
    String? libraryHelpline,
    BuildContext? context,
  }) async {
    final buffer = StringBuffer()
      ..writeln('🚪 *Membership Early Exit & Settlement Confirmation*')
      ..writeln()
      ..writeln('Dear *$studentName*,')
      ..writeln('Your early exit and account settlement has been successfully processed at *$libraryName*.')
      ..writeln()
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('🧾 *SETTLEMENT SUMMARY*')
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('🧾 *Voucher Number:* $voucherNumber')
      ..writeln('📅 *Cycle Days Used:* $usedDays of $totalDays days');

    if (seatLabel != null && seatLabel.isNotEmpty) {
      buffer.writeln('💺 *Seat Vacated:* Seat #$seatLabel');
    }

    buffer
      ..writeln('📊 *Fair Usage Charge:* ₹${fairUsageFee.toStringAsFixed(0)}')
      ..writeln('✂️ *Early Cancellation Fee:* ₹${processingFee.toStringAsFixed(0)}');

    if (netRefund > 0) {
      buffer.writeln('💵 *Net Refund Issued:* *₹${netRefund.toStringAsFixed(0)}* ($refundMethod)');
      if (referenceNumber != null && referenceNumber.isNotEmpty) {
        buffer.writeln('🔖 *Reference / UTR:* $referenceNumber');
      }
    } else {
      buffer.writeln('💵 *Net Balance:* ₹0.00 (Account Fully Closed)');
    }

    buffer
      ..writeln()
      ..writeln('Your desk has been vacated and your membership account marked as settled.')
      ..writeln('Thank you for being part of our community. We wish you immense success in your academic and career goals! 🎓🌟');

    if (libraryHelpline != null && libraryHelpline.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln('📞 *Helpline / Admin Desk:* $libraryHelpline');
    }

    buffer
      ..writeln()
      ..writeln('— *Management, $libraryName*');

    return await sendMessage(
      phone,
      buffer.toString(),
      context: context,
      recipientName: studentName,
      title: 'Exit Settlement Preview',
    );
  }

  /// Sends an official Plan Change (Upgrade, Downgrade, or Switch) confirmation to the student.
  Future<bool> sendPlanChangeConfirmation({
    required String phone,
    required String studentName,
    required String libraryName,
    required PlanTransitionType transitionType,
    required String oldPlanName,
    required String newPlanName,
    required String receiptNumber,
    required double unusedCredit,
    required double netPaid,
    required double surplusCredit,
    required String paymentMethod,
    required DateTime newStartDate,
    required DateTime newExpiryDate,
    String? referenceNumber,
    String? libraryHelpline,
    BuildContext? context,
  }) async {
    final isUpgrade = transitionType == PlanTransitionType.upgrade;
    final isDowngrade = transitionType == PlanTransitionType.downgrade;

    final String titleHeader = isUpgrade
        ? '🚀 *Membership Plan Upgrade Confirmation*'
        : (isDowngrade
            ? '📋 *Membership Plan Downgrade & Credit Confirmation*'
            : '🔄 *Membership Plan / Shift Switch Confirmation*');

    final String actionLabel = isUpgrade
        ? 'Plan Upgrade'
        : (isDowngrade ? 'Plan Downgrade' : 'Plan Switch');

    final buffer = StringBuffer()
      ..writeln(titleHeader)
      ..writeln()
      ..writeln('Dear *$studentName*,')
      ..writeln('Your study membership plan at *$libraryName* has been successfully updated!')
      ..writeln()
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('📦 *PLAN DETAILS*')
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('🔄 *$actionLabel:* $oldPlanName ➔ *$newPlanName*')
      ..writeln('🧾 *Receipt Voucher:* $receiptNumber')
      ..writeln('📅 *Validity Period:* ${DateFormat('dd/MM/yyyy').format(newStartDate)} to *${DateFormat('dd/MM/yyyy').format(newExpiryDate)}*');

    if (unusedCredit > 0) {
      buffer.writeln('💳 *Unused Credit Adjusted:* ₹${unusedCredit.toStringAsFixed(0)}');
    }

    if (isUpgrade) {
      if (netPaid > 0) {
        buffer.writeln('💵 *Net Upgrade Surcharge Paid:* *₹${netPaid.toStringAsFixed(0)}* ($paymentMethod)');
        if (referenceNumber != null && referenceNumber.isNotEmpty) {
          buffer.writeln('🔖 *Reference / UTR:* $referenceNumber');
        }
      } else {
        buffer.writeln('💵 *Net Surcharge Paid:* ₹0 (Fully Covered by Unused Credit)');
      }
    } else if (isDowngrade) {
      if (surplusCredit > 0) {
        buffer.writeln('💰 *Surplus Credit Stored in Student Wallet:* *₹${surplusCredit.toStringAsFixed(0)}* (Applied to future renewals)');
      }
    }

    buffer
      ..writeln()
      ..writeln('Your digital student pass in the app has been updated with your new validity.')
      ..writeln('Have a focused and disciplined study journey! 📚✨');

    if (libraryHelpline != null && libraryHelpline.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln('📞 *Helpline / Admin Desk:* $libraryHelpline');
    }

    buffer
      ..writeln()
      ..writeln('— *Management, $libraryName*');

    return await sendMessage(
      phone,
      buffer.toString(),
      context: context,
      recipientName: studentName,
      title: 'Plan Update Confirmation Preview',
    );
  }

  /// Sends an official Mid-Cycle Plan Upgrade / Tier Change confirmation to the student.
  Future<bool> sendPlanUpgradeConfirmation({
    required String phone,
    required String studentName,
    required String libraryName,
    required String oldPlanName,
    required String newPlanName,
    required String receiptNumber,
    required int remainingDays,
    required double unusedCredit,
    required double newProratedFee,
    required double netPaid,
    required String paymentMethod,
    required DateTime newExpiryDate,
    String? referenceNumber,
    String? libraryHelpline,
    BuildContext? context,
  }) async {
    final buffer = StringBuffer()
      ..writeln('🚀 *Membership Plan Upgrade Confirmation*')
      ..writeln()
      ..writeln('Dear *$studentName*,')
      ..writeln('Your study membership tier at *$libraryName* has been successfully upgraded!')
      ..writeln()
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('📦 *PLAN UPGRADE DETAILS*')
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('🔄 *Upgrade:* $oldPlanName ➔ *$newPlanName*')
      ..writeln('🧾 *Receipt Voucher:* $receiptNumber')
      ..writeln('⏳ *Remaining Cycle:* $remainingDays days');

    if (unusedCredit > 0) {
      buffer.writeln('💳 *Unused Credit Applied:* -₹${unusedCredit.toStringAsFixed(0)}');
    }

    if (netPaid > 0) {
      buffer.writeln('💵 *Net Upgrade Surcharge Paid:* *₹${netPaid.toStringAsFixed(0)}* ($paymentMethod)');
      if (referenceNumber != null && referenceNumber.isNotEmpty) {
        buffer.writeln('🔖 *Reference / UTR:* $referenceNumber');
      }
    } else {
      buffer.writeln('💵 *Net Surcharge Paid:* ₹0 (Fully Covered by Unused Credit)');
    }

    final formattedExpiry = '${newExpiryDate.day.toString().padLeft(2, '0')}/${newExpiryDate.month.toString().padLeft(2, '0')}/${newExpiryDate.year}';
    buffer
      ..writeln('📅 *Valid Through:* *$formattedExpiry*')
      ..writeln()
      ..writeln('Your upgraded amenities, timings, and privileges are active immediately. Have a productive study session! 📚⚡');

    if (libraryHelpline != null && libraryHelpline.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln('📞 *Helpline / Admin Desk:* $libraryHelpline');
    }

    buffer
      ..writeln()
      ..writeln('— *Management, $libraryName*');

    return await sendMessage(
      phone,
      buffer.toString(),
      context: context,
      recipientName: studentName,
      title: 'Plan Upgrade Confirmation Preview',
    );
  }

  /// Sends an official Study Vacation / Membership Freeze confirmation to the student.
  Future<bool> sendMembershipFreezeNotice({
    required String phone,
    required String studentName,
    required String libraryName,
    required int freezeDays,
    required DateTime freezeStartDate,
    required DateTime freezeEndDate,
    required DateTime newExpiryDate,
    String? seatLabel,
    String? reason,
    String? libraryHelpline,
    BuildContext? context,
  }) async {
    final startStr = DateFormat('dd MMM yyyy').format(freezeStartDate);
    final endStr = DateFormat('dd MMM yyyy').format(freezeEndDate);
    final resumeDateStr = DateFormat('dd MMM yyyy').format(freezeEndDate.add(const Duration(days: 1)));
    final newExpiryStr = DateFormat('dd MMM yyyy').format(newExpiryDate);

    final buffer = StringBuffer()
      ..writeln('❄️ *Study Vacation / Pass Freeze Approved*')
      ..writeln()
      ..writeln('Namaste *$studentName*,')
      ..writeln('Your study vacation / membership freeze request at *$libraryName* has been approved.')
      ..writeln()
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('📅 *FREEZE & VALIDITY SCHEDULE*')
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('⏸️ *Freeze Period:* $startStr to $endStr (*$freezeDays days*)');

    if (seatLabel != null && seatLabel.isNotEmpty) {
      buffer.writeln('🪑 *Reserved Desk:* $seatLabel (Held & protected for you)');
    }

    if (reason != null && reason.trim().isNotEmpty) {
      buffer.writeln('📝 *Reason / Purpose:* $reason');
    }

    buffer
      ..writeln('⏳ *Extended Plan Expiry:* *$newExpiryStr*')
      ..writeln('🔄 *Access Resumes On:* *$resumeDateStr*')
      ..writeln()
      ..writeln('Your assigned desk will remain reserved and protected throughout your leave.')
      ..writeln('Best wishes for your exams / practicals! See you back at the library soon. 📚✨');

    if (libraryHelpline != null && libraryHelpline.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln('📞 *Helpline / Admin Desk:* $libraryHelpline');
    }

    buffer
      ..writeln()
      ..writeln('— *Management, $libraryName*');

    return await sendMessage(
      phone,
      buffer.toString(),
      context: context,
      recipientName: studentName,
      title: 'Study Leave Freeze Preview',
    );
  }

  /// Sends an official Unfreeze / Return from Study Leave confirmation to the student.
  Future<bool> sendMembershipUnfreezeNotice({
    required String phone,
    required String studentName,
    required String libraryName,
    required DateTime resumeDate,
    required DateTime expiryDate,
    String? seatLabel,
    String? libraryHelpline,
    BuildContext? context,
  }) async {
    final resumeStr = DateFormat('dd MMM yyyy').format(resumeDate);
    final expiryStr = DateFormat('dd MMM yyyy').format(expiryDate);

    final buffer = StringBuffer()
      ..writeln('☀️ *Welcome Back! Digital Pass Reactivated*')
      ..writeln()
      ..writeln('Namaste *$studentName*,')
      ..writeln('Welcome back to *$libraryName*! Your study vacation has concluded and your Digital Pass has been reactivated.')
      ..writeln()
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('📋 *MEMBERSHIP STATUS*')
      ..writeln('━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('🟢 *Pass Status:* ACTIVE')
      ..writeln('📅 *Resumed On:* $resumeStr');

    if (seatLabel != null && seatLabel.isNotEmpty) {
      buffer.writeln('🪑 *Assigned Desk:* $seatLabel');
    }

    buffer
      ..writeln('⏳ *Valid Through:* *$expiryStr*')
      ..writeln()
      ..writeln('Your desk is ready and waiting for you. Have a productive and focused study session! 📖⚡');

    if (libraryHelpline != null && libraryHelpline.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln('📞 *Helpline / Admin Desk:* $libraryHelpline');
    }

    buffer
      ..writeln()
      ..writeln('— *Management, $libraryName*');

    final multi = MessageTemplateService.buildMultilingualMessages(
      type: 'membership_unfreeze',
      studentName: studentName,
      libraryName: libraryName,
      seatLabel: seatLabel ?? 'your desk',
      expiryDate: expiryStr,
      libraryHelpline: libraryHelpline ?? '',
    );

    return await sendMessage(
      phone,
      buffer.toString(),
      context: context,
      recipientName: studentName,
      title: 'Pass Reactivation Preview',
      multilingualMessages: multi,
    );
  }

  /// Sends immediate application acknowledgement when student registers.
  Future<bool> sendRegistrationReceived({
    required String phone,
    required String studentName,
    required String libraryName,
    String? planName,
    String? seatLabel,
    String? libraryHelpline,
    String? libraryAddress,
    String? language,
    BuildContext? context,
  }) async {
    final template = MessageTemplateService.getTemplate(
      type: 'registration_received',
      language: language ?? 'en',
    );

    final finalMessage = MessageTemplateService.substitute(
      template,
      studentName: studentName,
      libraryName: libraryName,
      planName: planName ?? 'Requested Plan',
      seatLabel: seatLabel ?? 'Auto-Assign',
      libraryHelpline: libraryHelpline ?? '',
      libraryAddress: libraryAddress ?? '',
    );

    final multi = MessageTemplateService.buildMultilingualMessages(
      type: 'registration_received',
      studentName: studentName,
      libraryName: libraryName,
      planName: planName ?? 'Requested Plan',
      seatLabel: seatLabel ?? 'Auto-Assign',
      libraryHelpline: libraryHelpline ?? '',
      libraryAddress: libraryAddress ?? '',
    );

    return await sendMessage(
      phone,
      finalMessage,
      context: context,
      recipientName: studentName,
      title: 'Registration Acknowledgement',
      multilingualMessages: multi,
      defaultLanguage: language,
    );
  }

  /// Sends an official Seat Reassignment notice to student.
  Future<bool> sendSeatReassigned({
    required String phone,
    required String studentName,
    required String libraryName,
    required String newSeatLabel,
    required String membershipId,
    String? planName,
    String? libraryHelpline,
    String? language,
    BuildContext? context,
  }) async {
    final template = MessageTemplateService.getTemplate(
      type: 'seat_reassignment',
      language: language ?? 'en',
    );

    final finalMessage = MessageTemplateService.substitute(
      template,
      studentName: studentName,
      libraryName: libraryName,
      seatLabel: newSeatLabel,
      membershipId: membershipId,
      planName: planName ?? '',
      libraryHelpline: libraryHelpline ?? '',
    );

    final multi = MessageTemplateService.buildMultilingualMessages(
      type: 'seat_reassignment',
      studentName: studentName,
      libraryName: libraryName,
      seatLabel: newSeatLabel,
      membershipId: membershipId,
      planName: planName ?? '',
      libraryHelpline: libraryHelpline ?? '',
    );

    return await sendMessage(
      phone,
      finalMessage,
      context: context,
      recipientName: studentName,
      title: 'Seat Reassignment Notice',
      multilingualMessages: multi,
      defaultLanguage: language,
    );
  }

  /// Sends a proactive 7-day expiry warning to protect the student's seat reservation.
  Future<bool> send7DayExpiryWarning({
    required String phone,
    required String studentName,
    required String libraryName,
    required String expiryDate,
    required int daysRemaining,
    String? seatLabel,
    String? planName,
    String? libraryUpiId,
    String? libraryHelpline,
    String? language,
    BuildContext? context,
  }) async {
    final template = MessageTemplateService.getTemplate(
      type: 'expiry_warning_7days',
      language: language ?? 'en',
    );

    final finalMessage = MessageTemplateService.substitute(
      template,
      studentName: studentName,
      libraryName: libraryName,
      expiryDate: expiryDate,
      daysRemaining: daysRemaining.toString(),
      seatLabel: seatLabel ?? '',
      planName: planName ?? '',
      libraryUpiId: libraryUpiId ?? '',
      libraryHelpline: libraryHelpline ?? '',
    );

    final multi = MessageTemplateService.buildMultilingualMessages(
      type: 'expiry_warning_7days',
      studentName: studentName,
      libraryName: libraryName,
      expiryDate: expiryDate,
      daysRemaining: daysRemaining.toString(),
      seatLabel: seatLabel ?? '',
      planName: planName ?? '',
      libraryUpiId: libraryUpiId ?? '',
      libraryHelpline: libraryHelpline ?? '',
    );

    return await sendMessage(
      phone,
      finalMessage,
      context: context,
      recipientName: studentName,
      title: '7-Day Expiry Alert Preview',
      multilingualMessages: multi,
      defaultLanguage: language,
    );
  }

  /// Sends a digital ID card ready alert to the student.
  Future<bool> sendIdCardReady({
    required String phone,
    required String studentName,
    required String libraryName,
    required String membershipId,
    String? seatLabel,
    String? expiryDate,
    String? libraryHelpline,
    String? language,
    BuildContext? context,
  }) async {
    final template = MessageTemplateService.getTemplate(
      type: 'id_card_ready',
      language: language ?? 'en',
    );

    final finalMessage = MessageTemplateService.substitute(
      template,
      studentName: studentName,
      libraryName: libraryName,
      membershipId: membershipId,
      seatLabel: seatLabel ?? '',
      expiryDate: expiryDate ?? '',
      libraryHelpline: libraryHelpline ?? '',
    );

    final multi = MessageTemplateService.buildMultilingualMessages(
      type: 'id_card_ready',
      studentName: studentName,
      libraryName: libraryName,
      membershipId: membershipId,
      seatLabel: seatLabel ?? '',
      expiryDate: expiryDate ?? '',
      libraryHelpline: libraryHelpline ?? '',
    );

    return await sendMessage(
      phone,
      finalMessage,
      context: context,
      recipientName: studentName,
      title: 'Digital ID Card Ready',
      multilingualMessages: multi,
      defaultLanguage: language,
    );
  }

  /// Sends a warm multilingual birthday wish to the student via WhatsApp.
  Future<bool> sendBirthdayWish({
    required String phone,
    required String studentName,
    required String libraryName,
    String? seatLabel,
    String? language,
    String? customTemplate,
    BuildContext? context,
  }) async {
    final defaultLang = language ?? 'en';
    final template = (customTemplate != null && customTemplate.trim().isNotEmpty)
        ? customTemplate.trim()
        : MessageTemplateService.getTemplate(
            type: 'birthday_wish',
            language: defaultLang,
          );

    final finalMessage = MessageTemplateService.substitute(
      template,
      studentName: studentName,
      libraryName: libraryName,
      seatLabel: seatLabel ?? '',
    );

    final multi = MessageTemplateService.buildMultilingualMessages(
      type: 'birthday_wish',
      studentName: studentName,
      libraryName: libraryName,
      seatLabel: seatLabel ?? '',
    );

    return await sendMessage(
      phone,
      finalMessage,
      context: context,
      recipientName: studentName,
      title: 'Send Birthday Wish',
      multilingualMessages: multi,
      defaultLanguage: defaultLang,
    );
  }

  /// Sends a polite notice when an admission/renewal/seat request is declined.
  Future<bool> sendRequestRejected({
    required String phone,
    required String studentName,
    required String libraryName,
    required String requestType,
    String? reason,
    String? libraryHelpline,
    String? language,
    BuildContext? context,
  }) async {
    final name = MessageTemplateService.toTitleCase(studentName);
    final reasonText = (reason != null && reason.trim().isNotEmpty)
        ? reason.trim()
        : 'Please contact reception for details.';
    final helplineLine = (libraryHelpline != null && libraryHelpline.trim().isNotEmpty)
        ? '\n📞 *Helpline:* $libraryHelpline'
        : '';

    final en = '❌ *Request Update — $libraryName*\n\n'
        'Dear $name,\n'
        'Your *$requestType* request could not be approved at this time.\n\n'
        '📝 *Reason:* $reasonText$helplineLine\n\n'
        'You can re-submit your request anytime from your Student Portal.';

    final mr = '❌ *विनंती अद्यतन — $libraryName*\n\n'
        'सस्नेह नमस्कार $name,\n'
        'आपली *$requestType* विनंती सध्या मंजूर होऊ शकली नाही.\n\n'
        '📝 *कारण:* $reasonText$helplineLine\n\n'
        'कृपया आवश्यक दुरुस्तीसह स्टुडंट पोर्टलवरून पुन्हा विनंती पाठवा.';

    final hi = '❌ *अनुरोध अपडेट — $libraryName*\n\n'
        'नमस्ते $name,\n'
        'आपका *$requestType* अनुरोध अभी स्वीकृत नहीं किया जा सका।\n\n'
        '📝 *कारण:* $reasonText$helplineLine\n\n'
        'आप अपने स्टूडेंट पोर्टल से दोबारा अनुरोध भेज सकते हैं।';

    final multi = {'en': en, 'mr': mr, 'hi': hi};
    final defaultLang = language ?? 'en';
    return await sendMessage(
      phone,
      multi[defaultLang] ?? en,
      context: context,
      recipientName: studentName,
      title: 'Send Request Update',
      multilingualMessages: multi,
      defaultLanguage: defaultLang,
    );
  }

  /// Sends a notice when a receipt/payment is voided or cancelled.
  Future<bool> sendReceiptVoided({
    required String phone,
    required String studentName,
    required String libraryName,
    required String receiptNumber,
    double? amount,
    String? reason,
    String? libraryHelpline,
    String? language,
    BuildContext? context,
  }) async {
    final name = MessageTemplateService.toTitleCase(studentName);
    final amtLine = amount != null ? ' (₹${amount.toStringAsFixed(0)})' : '';
    final reasonLine = (reason != null && reason.trim().isNotEmpty)
        ? '\n📝 *Reason:* ${reason.trim()}'
        : '';
    final helplineLine = (libraryHelpline != null && libraryHelpline.trim().isNotEmpty)
        ? '\n📞 *Helpline:* $libraryHelpline'
        : '';

    final en = '🚫 *Receipt Cancelled / Voided — $libraryName*\n\n'
        'Dear $name,\n'
        'Receipt *$receiptNumber*$amtLine has been marked *VOID / CANCELLED* in our Cloud Ledger.$reasonLine$helplineLine\n\n'
        'Please check your updated receipts in the Student Portal.';

    final mr = '🚫 *पावती रद्द केली आहे — $libraryName*\n\n'
        'सस्नेह नमस्कार $name,\n'
        'पावती क्रमांक *$receiptNumber*$amtLine क्लाउड लेजरमध्ये *रद्द (VOID)* करण्यात आली आहे.$reasonLine$helplineLine\n\n'
        'कृपया आपल्या स्टुडंट पोर्टलमध्ये अद्ययावत पावती तपासा.';

    final hi = '🚫 *रसीद रद्द की गई — $libraryName*\n\n'
        'नमस्ते $name,\n'
        'रसीद क्रमांक *$receiptNumber*$amtLine क्लाउड लेजर में *रद्द (VOID)* कर दी गई है।$reasonLine$helplineLine\n\n'
        'कृपया अपने स्टूडेंट पोर्टल में अपडेटेड रसीद देखें।';

    final multi = {'en': en, 'mr': mr, 'hi': hi};
    final defaultLang = language ?? 'en';
    return await sendMessage(
      phone,
      multi[defaultLang] ?? en,
      context: context,
      recipientName: studentName,
      title: 'Notify Voided Receipt',
      multilingualMessages: multi,
      defaultLanguage: defaultLang,
    );
  }

  /// Sends a holiday / closure announcement to a student via WhatsApp.
  Future<bool> sendHolidayNotice({
    required String phone,
    required String studentName,
    required String libraryName,
    required String holidayName,
    required String holidayDate,
    String? reason,
    String? libraryHelpline,
    String? language,
    BuildContext? context,
  }) async {
    final name = MessageTemplateService.toTitleCase(studentName);
    final reasonLine = (reason != null && reason.trim().isNotEmpty) ? '\n📝 *Note:* ${reason.trim()}' : '';
    final helplineLine = (libraryHelpline != null && libraryHelpline.trim().isNotEmpty)
        ? '\n📞 *Helpline:* $libraryHelpline'
        : '';

    final en = '📅 *Holiday / Closure Notice — $libraryName*\n\n'
        'Dear $name,\n'
        'Please note that *$libraryName* will remain closed on *$holidayDate* for *$holidayName*.$reasonLine$helplineLine\n\n'
        'Plan your study schedule accordingly. Thank you!';

    final mr = '📅 *सुट्टीची सूचना — $libraryName*\n\n'
        'सस्नेह नमस्कार $name,\n'
        '*$holidayName* निमित्त *$holidayDate* रोजी *$libraryName* बंद राहील याची कृपया नोंद घ्यावी.$reasonLine$helplineLine';

    final hi = '📅 *अवकाश सूचना — $libraryName*\n\n'
        'नमस्ते $name,\n'
        '*$holidayName* के कारण *$holidayDate* को *$libraryName* बंद रहेगा।$reasonLine$helplineLine';

    final multi = {'en': en, 'mr': mr, 'hi': hi};
    final defaultLang = language ?? 'en';
    return await sendMessage(
      phone,
      multi[defaultLang] ?? en,
      context: context,
      recipientName: studentName,
      title: 'Send Holiday Notice',
      multilingualMessages: multi,
      defaultLanguage: defaultLang,
    );
  }

  /// Sends a counter cash / pending admission fee reminder using MessageTemplateService.
  Future<bool> sendPendingAdmissionPayment({
    required String phone,
    required String studentName,
    required String libraryName,
    String? planName,
    double? amount,
    String? libraryUpiId,
    String? libraryHelpline,
    String? language,
    BuildContext? context,
  }) async {
    final defaultLang = language ?? 'en';
    final template = MessageTemplateService.getTemplate(
      type: 'pending_admission_payment',
      language: defaultLang,
    );
    final finalMsg = MessageTemplateService.substitute(
      template,
      studentName: studentName,
      libraryName: libraryName,
      planName: planName ?? 'Study Membership',
      amount: amount?.toStringAsFixed(0) ?? '',
      libraryUpiId: libraryUpiId,
      libraryHelpline: libraryHelpline,
    );
    final multi = MessageTemplateService.buildMultilingualMessages(
      type: 'pending_admission_payment',
      studentName: studentName,
      libraryName: libraryName,
      planName: planName ?? 'Study Membership',
      amount: amount?.toStringAsFixed(0) ?? '',
      libraryUpiId: libraryUpiId,
      libraryHelpline: libraryHelpline,
    );
    return await sendMessage(
      phone,
      finalMsg,
      context: context,
      recipientName: studentName,
      title: 'Admission Payment Reminder',
      multilingualMessages: multi,
      defaultLanguage: defaultLang,
    );
  }

  /// Sends a win-back / rejoin offer to an expired or archived student.
  Future<bool> sendRejoinOffer({
    required String phone,
    required String studentName,
    required String libraryName,
    String? lastPlanName,
    String? libraryHelpline,
    String? language,
    BuildContext? context,
  }) async {
    final defaultLang = language ?? 'en';
    final template = MessageTemplateService.getTemplate(
      type: 'rejoin_offer',
      language: defaultLang,
    );
    final finalMsg = MessageTemplateService.substitute(
      template,
      studentName: studentName,
      libraryName: libraryName,
      planName: lastPlanName ?? 'Study Membership',
      libraryHelpline: libraryHelpline,
    );
    final multi = MessageTemplateService.buildMultilingualMessages(
      type: 'rejoin_offer',
      studentName: studentName,
      libraryName: libraryName,
      planName: lastPlanName ?? 'Study Membership',
      libraryHelpline: libraryHelpline,
    );
    return await sendMessage(
      phone,
      finalMsg,
      context: context,
      recipientName: studentName,
      title: 'Send Rejoin Offer',
      multilingualMessages: multi,
      defaultLanguage: defaultLang,
    );
  }
}

/// Provider for WhatsAppService
final whatsappServiceProvider = Provider<WhatsAppService>((ref) {
  return WhatsAppService();
});
