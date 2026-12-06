import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/core/constants/amenity_catalog.dart';
import 'package:study_library/services/message_template_service.dart';

enum WaitingListMode { waitingList, noSeatsMessage, contactAdmin }

class LibraryModel {
  final String id;
  final String name;
  final String address;
  final String logoUrl;
  final String contact;
  final String email;
  final String ownerId;

  String get phone => contact;
  String get effectiveContact => contact.isNotEmpty ? contact : phone;
  String get effectiveHelpline => effectiveContact;
  final int accentColor;
  final String welcomeMessage;
  final String operatingHours;
  final Map<String, String> socialLinks;
  final String rulesText;
  final String adminPhotoUrl;
  final String helplineNumber;
  final WaitingListMode waitingListMode;
  final int waitingListHoldingHours;
  final bool waitingListAutoNotify;
  final String waitingListNotificationTemplate;
  final DateTime createdAt;
  final DateTime updatedAt;
  // Branding & membership fields (added — were in Firestore but missing from model)
  final String whatsappNumber;
  final String membershipPrefix;
  final String tagline;
  final String whatsappWelcomeTemplate;
  final String whatsappReceiptTemplate;
  final String whatsappDueReminderTemplate;
  final String whatsappExpiryReminderTemplate;
  final String whatsappBirthdayTemplate;
  final String templateLanguage;
  final String receiptFooterText;
  final int renewalReminderDays;
  final String upiId;
  final List<String> enabledPaymentMethods;
  final String adminName;
  final List<String> facilities;
  final List<Map<String, dynamic>> amenities;
  final String ownerName;
  final String ownerContact;
  final String managerName;
  final String managerContact;
  final String adminContact;
  final String googleMapsUrl;
  final String wifiSsid;
  final String wifiPassword;
  final String? lastAutomationRunAt;
  final Map<String, dynamic>? lastMaintenanceReport;
  // B2B GST Commercial Invoicing Fields (Admin Toggle per organisation)
  final bool enableGstBilling;
  final String gstin;
  final String gstLegalName;
  final double gstRate;
  final String sacCode;
  final DateTime? policyUpdatedAt;
  final int seatHoldMinutes;
  final List<int> reminderOffsets;

  String get effectiveGstin => gstin.trim().toUpperCase();
  double get effectiveGstRate => gstRate > 0 ? gstRate : 18.0;
  String get effectiveSacCode => sacCode.trim().isNotEmpty ? sacCode.trim() : '999293';
  String get effectiveGstLegalName => gstLegalName.trim().isNotEmpty ? gstLegalName.trim() : name;

  DateTime? get lastAutomationRunDateTime =>
      lastAutomationRunAt != null ? DateTime.tryParse(lastAutomationRunAt!) : null;

  String get effectiveWifiSsid =>
      wifiSsid.trim().isNotEmpty ? wifiSsid.trim() : '${name.trim().isNotEmpty ? name.trim() : "Study Library"} 5G';
  String get effectiveWifiPassword =>
      wifiPassword.trim().isNotEmpty ? wifiPassword.trim() : 'Library@2026';

  String get effectiveWelcomeTemplate =>
      whatsappWelcomeTemplate.trim().isNotEmpty
          ? whatsappWelcomeTemplate.trim()
          : MessageTemplateService.getTemplate(type: 'welcome', language: templateLanguage);

  String get effectiveReceiptTemplate =>
      whatsappReceiptTemplate.trim().isNotEmpty
          ? whatsappReceiptTemplate.trim()
          : MessageTemplateService.getTemplate(type: 'receipt', language: templateLanguage);

  String get effectiveDueReminderTemplate =>
      whatsappDueReminderTemplate.trim().isNotEmpty
          ? whatsappDueReminderTemplate.trim()
          : MessageTemplateService.getTemplate(type: 'dueReminder', language: templateLanguage);

  String get effectiveExpiryReminderTemplate =>
      whatsappExpiryReminderTemplate.trim().isNotEmpty
          ? whatsappExpiryReminderTemplate.trim()
          : MessageTemplateService.getTemplate(type: 'expiryReminder', language: templateLanguage);

  String get effectiveBirthdayTemplate =>
      whatsappBirthdayTemplate.trim().isNotEmpty
          ? whatsappBirthdayTemplate.trim()
          : MessageTemplateService.getTemplate(type: 'birthday_wish', language: templateLanguage);

  String get effectiveWaitlistTemplate =>
      waitingListNotificationTemplate.trim().isNotEmpty
          ? waitingListNotificationTemplate.trim()
          : MessageTemplateService.getTemplate(type: 'waitlistOffer', language: templateLanguage);

  LibraryModel({
    required this.id,
    required this.name,
    required this.address,
    required this.logoUrl,
    required this.contact,
    this.email = '',
    required this.ownerId,
    required this.accentColor,
    required this.welcomeMessage,
    required this.operatingHours,
    required this.socialLinks,
    required this.rulesText,
    required this.adminPhotoUrl,
    required this.helplineNumber,
    required this.waitingListMode,
    this.waitingListHoldingHours = 24,
    this.waitingListAutoNotify = true,
    this.waitingListNotificationTemplate = '',
    required this.createdAt,
    required this.updatedAt,
    this.whatsappNumber = '',
    this.membershipPrefix = 'CC',
    this.tagline = '',
    this.whatsappWelcomeTemplate = '',
    this.whatsappReceiptTemplate = '',
    this.whatsappDueReminderTemplate = '',
    this.whatsappExpiryReminderTemplate = '',
    this.whatsappBirthdayTemplate = '',
    this.templateLanguage = 'en',
    this.receiptFooterText = '',
    this.renewalReminderDays = 7,
    this.upiId = '',
    this.enabledPaymentMethods = const ['cash', 'upi'],
    this.adminName = '',
    this.facilities = AmenityCatalog.safeDefaultLabels,
    this.amenities = const [],
    this.ownerName = '',
    this.ownerContact = '',
    this.managerName = '',
    this.managerContact = '',
    this.adminContact = '',
    this.googleMapsUrl = '',
    this.wifiSsid = '',
    this.wifiPassword = '',
    this.lastAutomationRunAt,
    this.lastMaintenanceReport,
    this.enableGstBilling = false,
    this.gstin = '',
    this.gstLegalName = '',
    this.gstRate = 18.0,
    this.sacCode = '999293',
    this.policyUpdatedAt,
    this.seatHoldMinutes = 10,
    this.reminderOffsets = const [3, 1, 0],
  });

  factory LibraryModel.fromJson(Map<String, dynamic> json) {
    final parsedAmenities = (json['amenities'] as List<dynamic>?)
            ?.whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList() ??
        const <Map<String, dynamic>>[];

    final parsedFacilities = json['facilities'] is List
        ? (json['facilities'] as List<dynamic>).map((e) => e.toString()).toList()
        : (parsedAmenities.isNotEmpty
            ? AmenityCatalog.toCanonicalLabels(parsedAmenities)
            : AmenityCatalog.safeDefaultLabels);

    return LibraryModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      address: json['address'] as String? ?? '',
      logoUrl: (json['logoUrl'] ?? json['logoDataUrl'] ?? json['brandLogoUrl'] ?? json['logo'] ?? '').toString(),
      contact: json['contact'] as String? ?? json['phone'] as String? ?? '',
      email: json['email'] as String? ?? '',
      ownerId: json['ownerId'] as String? ?? '',
      accentColor: json['accentColor'] as int? ?? 0xFF5D4037,
      welcomeMessage: json['welcomeMessage'] as String? ?? '',
      operatingHours: json['operatingHours'] as String? ?? '',
      socialLinks: (json['socialLinks'] is Map)
          ? (json['socialLinks'] as Map).map(
              (k, e) => MapEntry(k.toString(), e?.toString() ?? ''),
            )
          : {},
      rulesText: json['rulesText'] as String? ?? '',
      adminPhotoUrl: json['adminPhotoUrl'] as String? ?? '',
      helplineNumber: json['helplineNumber'] as String? ?? '',
      waitingListMode: _parseWaitingListMode(json['waitingListMode'] as String?),
      waitingListHoldingHours: json['waitingListHoldingHours'] as int? ?? 24,
      waitingListAutoNotify: json['waitingListAutoNotify'] as bool? ?? true,
      waitingListNotificationTemplate: json['waitingListNotificationTemplate'] as String? ?? '',
      createdAt: _parseDate(json['createdAt']),
      updatedAt: _parseDate(json['updatedAt']),
      whatsappNumber: json['whatsappNumber'] as String? ?? '',
      membershipPrefix: json['membershipPrefix'] as String? ?? 'CC',
      tagline: json['tagline'] as String? ?? '',
      whatsappWelcomeTemplate: json['whatsappWelcomeTemplate'] as String? ?? '',
      whatsappReceiptTemplate: json['whatsappReceiptTemplate'] as String? ?? '',
      whatsappDueReminderTemplate: json['whatsappDueReminderTemplate'] as String? ?? '',
      whatsappExpiryReminderTemplate: json['whatsappExpiryReminderTemplate'] as String? ?? '',
      whatsappBirthdayTemplate: json['whatsappBirthdayTemplate'] as String? ?? '',
      templateLanguage: json['templateLanguage'] as String? ?? 'en',
      receiptFooterText: json['receiptFooterText'] as String? ?? '',
      renewalReminderDays: (json['renewalReminderDays'] is int
          ? json['renewalReminderDays'] as int
          : int.tryParse(json['renewalReminderDays']?.toString() ?? '7') ?? 7),
      upiId: json['upiId'] as String? ?? '',
      enabledPaymentMethods: (json['enabledPaymentMethods'] as List<dynamic>?)
              ?.map((e) => e.toString().toLowerCase())
              .toList() ??
          const ['cash', 'upi'],
      adminName: json['adminName'] as String? ?? json['ownerName'] as String? ?? json['contactPerson'] as String? ?? '',
      facilities: parsedFacilities,
      amenities: parsedAmenities,
      ownerName: json['ownerName'] as String? ?? '',
      ownerContact: json['ownerContact'] as String? ?? '',
      managerName: json['managerName'] as String? ?? '',
      managerContact: json['managerContact'] as String? ?? '',
      adminContact: json['adminContact'] as String? ?? '',
      googleMapsUrl: json['googleMapsUrl']?.toString() ?? json['mapsUrl']?.toString() ?? (json['socialLinks'] is Map ? (json['socialLinks']['maps']?.toString() ?? '') : ''),
      wifiSsid: json['wifiSsid'] as String? ?? json['wifiName'] as String? ?? '',
      wifiPassword: json['wifiPassword'] as String? ?? json['wifiPass'] as String? ?? '',
      lastAutomationRunAt: json['lastAutomationRunAt'] as String?,
      lastMaintenanceReport: json['lastMaintenanceReport'] is Map
          ? Map<String, dynamic>.from(json['lastMaintenanceReport'] as Map)
          : null,
      enableGstBilling: json['enableGstBilling'] == true || json['isGstEnabled'] == true,
      gstin: (json['gstin'] ?? json['gstNumber'] ?? '').toString().trim(),
      gstLegalName: (json['gstLegalName'] ?? json['legalName'] ?? '').toString().trim(),
      gstRate: (json['gstRate'] as num?)?.toDouble() ?? 18.0,
      sacCode: (json['sacCode'] ?? '999293').toString().trim(),
      policyUpdatedAt: _parseNullableDate(json['policyUpdatedAt']),
      seatHoldMinutes: ((json['seatHoldMinutes'] as num?)?.toInt() ?? 10).clamp(5, 30),
      reminderOffsets: json['reminderOffsets'] is List
          ? (json['reminderOffsets'] as List).map((e) => (e as num?)?.toInt() ?? 0).toSet().toList()
          : const [3, 1, 0],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'logoUrl': logoUrl,
      'contact': contact,
      'phone': contact,
      'email': email,
      'ownerId': ownerId,
      'accentColor': accentColor,
      'welcomeMessage': welcomeMessage,
      'operatingHours': operatingHours,
      'socialLinks': socialLinks,
      'rulesText': rulesText,
      'adminPhotoUrl': adminPhotoUrl,
      'helplineNumber': helplineNumber,
      'waitingListMode': waitingListMode.name,
      'waitingListHoldingHours': waitingListHoldingHours,
      'waitingListAutoNotify': waitingListAutoNotify,
      'waitingListNotificationTemplate': waitingListNotificationTemplate,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'whatsappNumber': whatsappNumber,
      'membershipPrefix': membershipPrefix,
      'tagline': tagline,
      'whatsappWelcomeTemplate': whatsappWelcomeTemplate,
      'whatsappReceiptTemplate': whatsappReceiptTemplate,
      'whatsappDueReminderTemplate': whatsappDueReminderTemplate,
      'whatsappExpiryReminderTemplate': whatsappExpiryReminderTemplate,
      'whatsappBirthdayTemplate': whatsappBirthdayTemplate,
      'templateLanguage': templateLanguage,
      'receiptFooterText': receiptFooterText,
      'renewalReminderDays': renewalReminderDays,
      'upiId': upiId,
      'enabledPaymentMethods': enabledPaymentMethods,
      'adminName': adminName,
      'facilities': facilities,
      'amenities': amenities,
      'ownerName': ownerName,
      'ownerContact': ownerContact,
      'managerName': managerName,
      'managerContact': managerContact,
      'adminContact': adminContact,
      'googleMapsUrl': googleMapsUrl,
      'wifiSsid': wifiSsid,
      'wifiPassword': wifiPassword,
      if (lastAutomationRunAt != null) 'lastAutomationRunAt': lastAutomationRunAt,
      if (lastMaintenanceReport != null) 'lastMaintenanceReport': lastMaintenanceReport,
      'enableGstBilling': enableGstBilling,
      'gstin': gstin,
      'gstLegalName': gstLegalName,
      'gstRate': gstRate,
      'sacCode': sacCode,
      if (policyUpdatedAt != null) 'policyUpdatedAt': policyUpdatedAt!.toIso8601String(),
      'seatHoldMinutes': seatHoldMinutes,
      'reminderOffsets': reminderOffsets,
    };
  }

  LibraryModel copyWith({
    String? id,
    String? name,
    String? address,
    String? logoUrl,
    String? contact,
    String? email,
    String? ownerId,
    int? accentColor,
    String? welcomeMessage,
    String? operatingHours,
    Map<String, String>? socialLinks,
    String? rulesText,
    String? adminPhotoUrl,
    String? helplineNumber,
    WaitingListMode? waitingListMode,
    int? waitingListHoldingHours,
    bool? waitingListAutoNotify,
    String? waitingListNotificationTemplate,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? whatsappNumber,
    String? membershipPrefix,
    String? tagline,
    String? whatsappWelcomeTemplate,
    String? whatsappReceiptTemplate,
    String? whatsappDueReminderTemplate,
    String? whatsappExpiryReminderTemplate,
    String? whatsappBirthdayTemplate,
    String? templateLanguage,
    String? receiptFooterText,
    int? renewalReminderDays,
    String? upiId,
    List<String>? enabledPaymentMethods,
    String? adminName,
    List<String>? facilities,
    List<Map<String, dynamic>>? amenities,
    String? ownerName,
    String? ownerContact,
    String? managerName,
    String? managerContact,
    String? adminContact,
    String? googleMapsUrl,
    String? wifiSsid,
    String? wifiPassword,
    String? lastAutomationRunAt,
    Map<String, dynamic>? lastMaintenanceReport,
    bool? enableGstBilling,
    String? gstin,
    String? gstLegalName,
    double? gstRate,
    String? sacCode,
    DateTime? policyUpdatedAt,
    bool clearPolicyUpdatedAt = false,
    int? seatHoldMinutes,
    List<int>? reminderOffsets,
  }) {
    return LibraryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      logoUrl: logoUrl ?? this.logoUrl,
      contact: contact ?? this.contact,
      email: email ?? this.email,
      ownerId: ownerId ?? this.ownerId,
      accentColor: accentColor ?? this.accentColor,
      welcomeMessage: welcomeMessage ?? this.welcomeMessage,
      operatingHours: operatingHours ?? this.operatingHours,
      socialLinks: socialLinks ?? this.socialLinks,
      rulesText: rulesText ?? this.rulesText,
      adminPhotoUrl: adminPhotoUrl ?? this.adminPhotoUrl,
      helplineNumber: helplineNumber ?? this.helplineNumber,
      waitingListMode: waitingListMode ?? this.waitingListMode,
      waitingListHoldingHours: waitingListHoldingHours ?? this.waitingListHoldingHours,
      waitingListAutoNotify: waitingListAutoNotify ?? this.waitingListAutoNotify,
      waitingListNotificationTemplate: waitingListNotificationTemplate ?? this.waitingListNotificationTemplate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      whatsappNumber: whatsappNumber ?? this.whatsappNumber,
      membershipPrefix: membershipPrefix ?? this.membershipPrefix,
      tagline: tagline ?? this.tagline,
      whatsappWelcomeTemplate: whatsappWelcomeTemplate ?? this.whatsappWelcomeTemplate,
      whatsappReceiptTemplate: whatsappReceiptTemplate ?? this.whatsappReceiptTemplate,
      whatsappDueReminderTemplate: whatsappDueReminderTemplate ?? this.whatsappDueReminderTemplate,
      whatsappExpiryReminderTemplate: whatsappExpiryReminderTemplate ?? this.whatsappExpiryReminderTemplate,
      whatsappBirthdayTemplate: whatsappBirthdayTemplate ?? this.whatsappBirthdayTemplate,
      templateLanguage: templateLanguage ?? this.templateLanguage,
      receiptFooterText: receiptFooterText ?? this.receiptFooterText,
      renewalReminderDays: renewalReminderDays ?? this.renewalReminderDays,
      upiId: upiId ?? this.upiId,
      enabledPaymentMethods: enabledPaymentMethods ?? this.enabledPaymentMethods,
      adminName: adminName ?? this.adminName,
      facilities: facilities ?? this.facilities,
      amenities: amenities ?? this.amenities,
      ownerName: ownerName ?? this.ownerName,
      ownerContact: ownerContact ?? this.ownerContact,
      managerName: managerName ?? this.managerName,
      managerContact: managerContact ?? this.managerContact,
      adminContact: adminContact ?? this.adminContact,
      googleMapsUrl: googleMapsUrl ?? this.googleMapsUrl,
      wifiSsid: wifiSsid ?? this.wifiSsid,
      wifiPassword: wifiPassword ?? this.wifiPassword,
      lastAutomationRunAt: lastAutomationRunAt ?? this.lastAutomationRunAt,
      lastMaintenanceReport: lastMaintenanceReport ?? this.lastMaintenanceReport,
      enableGstBilling: enableGstBilling ?? this.enableGstBilling,
      gstin: gstin ?? this.gstin,
      gstLegalName: gstLegalName ?? this.gstLegalName,
      gstRate: gstRate ?? this.gstRate,
      sacCode: sacCode ?? this.sacCode,
      policyUpdatedAt: clearPolicyUpdatedAt ? null : (policyUpdatedAt ?? this.policyUpdatedAt),
      seatHoldMinutes: seatHoldMinutes ?? this.seatHoldMinutes,
      reminderOffsets: reminderOffsets ?? this.reminderOffsets,
    );
  }

  /// Effective Admin-configured amenities (prefers structured [amenities] when present,
  /// otherwise falls back to [facilities]).
  List<AmenityItem> get effectiveAmenityItems =>
      AmenityCatalog.resolveEffectiveAmenities(library: this);

  /// Canonical labels of all active library facilities.
  List<String> get effectiveFacilities =>
      effectiveAmenityItems.map((e) => e.label).toList();

  /// Whether the library is configured with Air Conditioning (AC).
  bool get hasAirConditioning =>
      effectiveAmenityItems.any((e) => e.id == 'ac');

  /// Whether High-Speed Wi-Fi is enabled by Admin.
  bool get hasWifi =>
      effectiveAmenityItems.any((e) => e.id == 'wifi');

  /// Whether Silent Study Zone is enabled by Admin.
  bool get hasSilentZone =>
      effectiveAmenityItems.any((e) => e.id == 'silence');

  /// Returns structured list of all populated key personnel with role, name and phone.
  List<Map<String, String>> get populatedPersonnel {
    final list = <Map<String, String>>[];
    final fallbackPhone = contact.isNotEmpty ? contact : phone;

    final hasSeparateFields = ownerName.trim().isNotEmpty || managerName.trim().isNotEmpty;
    if (hasSeparateFields) {
      if (ownerName.trim().isNotEmpty) {
        list.add({
          'role': 'Owner',
          'name': ownerName.trim(),
          'contact': ownerContact.trim().isNotEmpty ? ownerContact.trim() : fallbackPhone,
        });
      }
      if (adminName.trim().isNotEmpty) {
        final isSameAsOwner = list.isNotEmpty && list.first['name'] == adminName.trim();
        if (!isSameAsOwner) {
          list.add({
            'role': 'Admin',
            'name': adminName.trim(),
            'contact': adminContact.trim().isNotEmpty ? adminContact.trim() : fallbackPhone,
          });
        }
      }
      if (managerName.trim().isNotEmpty) {
        final isSameAsExisting = list.any((p) => p['name'] == managerName.trim());
        if (!isSameAsExisting) {
          list.add({
            'role': 'Manager',
            'name': managerName.trim(),
            'contact': managerContact.trim().isNotEmpty ? managerContact.trim() : fallbackPhone,
          });
        }
      }
    } else if (adminName.trim().isNotEmpty) {
      // Backwards compatibility: Single field in Library Profile ("Admin / Owner / Manager Name")
      list.add({
        'role': 'Admin / Owner / Manager',
        'name': adminName.trim(),
        'contact': adminContact.trim().isNotEmpty ? adminContact.trim() : fallbackPhone,
      });
    }

    return list;
  }

  static WaitingListMode _parseWaitingListMode(String? mode) {
    switch (mode) {
      case 'noSeatsMessage':
      case 'no_seats':
        return WaitingListMode.noSeatsMessage;
      case 'waitingList':
      case 'waiting_list':
        return WaitingListMode.waitingList;
      case 'contactAdmin':
      case 'contact_admin':
      default:
        return WaitingListMode.contactAdmin;
    }
  }

  static DateTime? _parseNullableDate(dynamic date) {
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

  static DateTime _parseDate(dynamic date) {
    if (date == null) return DateTime.now();
    if (date is DateTime) return date;
    if (date is Timestamp) return date.toDate();
    if (date is int) return DateTime.fromMillisecondsSinceEpoch(date);
    if (date is String) return DateTime.tryParse(date) ?? DateTime.now();
    try {
      return (date as dynamic).toDate();
    } catch (_) { /* intentionally silent */ }
    return DateTime.now();
  }
}
