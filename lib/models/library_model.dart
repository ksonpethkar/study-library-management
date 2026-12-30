import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/constants/amenity_catalog.dart';
import 'package:study_library/core/utils/firestore_parse.dart';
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
  final DateTime? liveSince;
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
  final Map<String, Map<String, String>> whatsappTemplates;
  final String whatsappPendingAdmissionTemplate;
  final String whatsappRejoinOfferTemplate;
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
  // SaaS Multi-Tenant Subscription, Quota & Lifecycle Fields
  final String saasPlan; // 'founder', 'basic', 'pro', 'dedicated'
  final String subscriptionStatus; // 'trialing', 'active', 'grace', 'suspended'
  final DateTime? trialEndsAt;
  final DateTime? nextDueDate;
  final int maxSeats; // 0 = unlimited
  final int maxStudents; // 0 = unlimited
  final int maxStaff; // 0 = unlimited
  final int maxBranches; // 0 = unlimited
  final String slug;
  final String joinCode;
  final Map<String, bool> enabledFeatures;
  final DateTime? forceLogoutAt;
  final DateTime? provisionalUnlockUntil;
  final DateTime? lastProvisionalUnlockAt;
  final String? pendingRentUtr;
  final int offlineLicenseGraceHours;
  final int gracePeriodDays;
  final int warningThresholdPct;
  final String enforcementMode; // 'soft', 'soft_hard', 'strict'
  final String capWarningMessage;
  final bool isArchived;

  bool get isGrandfathered =>
      (!TenantConfig.cleanWhiteLabel && id == TenantConfig.defaultLibraryId) ||
      saasPlan == 'founder';
  bool isFeatureEnabled(String key) {
    if (isGrandfathered) return true;
    if (enabledFeatures.containsKey(key)) return enabledFeatures[key] == true;
    return true;
  }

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

  String? customTemplateFor(String type, String lang) {
    final byLang = whatsappTemplates[type]?[lang]?.trim();
    if (byLang != null && byLang.isNotEmpty) return byLang;
    switch (type) {
      case 'welcome':
        return whatsappWelcomeTemplate.trim().isNotEmpty ? whatsappWelcomeTemplate.trim() : null;
      case 'receipt':
        return whatsappReceiptTemplate.trim().isNotEmpty ? whatsappReceiptTemplate.trim() : null;
      case 'due_reminder':
        return whatsappDueReminderTemplate.trim().isNotEmpty ? whatsappDueReminderTemplate.trim() : null;
      case 'expiry_reminder':
        return whatsappExpiryReminderTemplate.trim().isNotEmpty ? whatsappExpiryReminderTemplate.trim() : null;
      case 'waitlist_offer':
        return waitingListNotificationTemplate.trim().isNotEmpty ? waitingListNotificationTemplate.trim() : null;
      case 'birthday_wish':
        return whatsappBirthdayTemplate.trim().isNotEmpty ? whatsappBirthdayTemplate.trim() : null;
      default:
        return null;
    }
  }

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
    this.liveSince,
    required this.updatedAt,
    this.whatsappNumber = '',
    this.membershipPrefix = 'CC',
    this.tagline = '',
    this.whatsappWelcomeTemplate = '',
    this.whatsappReceiptTemplate = '',
    this.whatsappDueReminderTemplate = '',
    this.whatsappExpiryReminderTemplate = '',
    this.whatsappBirthdayTemplate = '',
    this.whatsappTemplates = const {},
    this.whatsappPendingAdmissionTemplate = '',
    this.whatsappRejoinOfferTemplate = '',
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
    this.saasPlan = 'founder',
    this.subscriptionStatus = 'active',
    this.trialEndsAt,
    this.nextDueDate,
    this.maxSeats = 0,
    this.maxStudents = 0,
    this.maxStaff = 0,
    this.maxBranches = 1,
    this.slug = '',
    this.joinCode = '',
    this.enabledFeatures = const {},
    this.forceLogoutAt,
    this.provisionalUnlockUntil,
    this.lastProvisionalUnlockAt,
    this.pendingRentUtr,
    this.offlineLicenseGraceHours = 72,
    this.gracePeriodDays = 3,
    this.warningThresholdPct = 80,
    this.enforcementMode = 'soft_hard',
    this.capWarningMessage = '',
    this.isArchived = false,
  });

  factory LibraryModel.fromJson(Map<String, dynamic> json) {
    final parsedAmenities = (json['amenities'] as List<dynamic>?)
            ?.whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList() ??
        const <Map<String, dynamic>>[];

    final parsedFacilities = json['facilities'] is List
        ? FirestoreParse.stringList(json['facilities'])
        : (parsedAmenities.isNotEmpty
            ? AmenityCatalog.toCanonicalLabels(parsedAmenities)
            : AmenityCatalog.safeDefaultLabels);

    final socialLinksMap = FirestoreParse.map(json['socialLinks']);

    return LibraryModel(
      id: FirestoreParse.str(json['id']),
      name: FirestoreParse.str(json['name']),
      address: FirestoreParse.str(json['address']),
      logoUrl: FirestoreParse.str(
        json['logoUrl'] ?? json['logoDataUrl'] ?? json['brandLogoUrl'] ?? json['logo'],
      ),
      contact: FirestoreParse.nullableStr(json['contact']) ?? FirestoreParse.str(json['phone']),
      email: FirestoreParse.str(json['email']),
      ownerId: FirestoreParse.str(json['ownerId']),
      accentColor: FirestoreParse.intVal(json['accentColor'], 0xFF5D4037),
      welcomeMessage: FirestoreParse.str(json['welcomeMessage']),
      operatingHours: FirestoreParse.str(json['operatingHours']),
      socialLinks: socialLinksMap.map((k, e) => MapEntry(k, e?.toString() ?? '')),
      rulesText: FirestoreParse.str(json['rulesText']),
      adminPhotoUrl: FirestoreParse.str(json['adminPhotoUrl']),
      helplineNumber: FirestoreParse.str(json['helplineNumber']),
      waitingListMode: _parseWaitingListMode(FirestoreParse.nullableStr(json['waitingListMode'])),
      waitingListHoldingHours: FirestoreParse.intVal(json['waitingListHoldingHours'], 24),
      waitingListAutoNotify: FirestoreParse.boolVal(json['waitingListAutoNotify'], true),
      waitingListNotificationTemplate: FirestoreParse.str(json['waitingListNotificationTemplate']),
      createdAt: FirestoreParse.date(json['createdAt']) ?? DateTime.now(),
      liveSince: FirestoreParse.date(json['liveSince']),
      updatedAt: FirestoreParse.date(json['updatedAt']) ?? DateTime.now(),
      whatsappNumber: FirestoreParse.str(json['whatsappNumber']),
      membershipPrefix: FirestoreParse.str(json['membershipPrefix'], 'CC'),
      tagline: FirestoreParse.str(json['tagline']),
      whatsappWelcomeTemplate: FirestoreParse.str(json['whatsappWelcomeTemplate']),
      whatsappReceiptTemplate: FirestoreParse.str(json['whatsappReceiptTemplate']),
      whatsappDueReminderTemplate: FirestoreParse.str(json['whatsappDueReminderTemplate']),
      whatsappExpiryReminderTemplate: FirestoreParse.str(json['whatsappExpiryReminderTemplate']),
      whatsappBirthdayTemplate: FirestoreParse.str(json['whatsappBirthdayTemplate']),
      whatsappTemplates: _parseTemplatesMap(json['whatsappTemplates']),
      whatsappPendingAdmissionTemplate: FirestoreParse.str(json['whatsappPendingAdmissionTemplate']),
      whatsappRejoinOfferTemplate: FirestoreParse.str(json['whatsappRejoinOfferTemplate']),
      templateLanguage: FirestoreParse.str(json['templateLanguage'], 'en'),
      receiptFooterText: FirestoreParse.str(json['receiptFooterText']),
      renewalReminderDays: FirestoreParse.intVal(json['renewalReminderDays'], 7),
      upiId: FirestoreParse.str(json['upiId']),
      enabledPaymentMethods: FirestoreParse.stringList(
        json['enabledPaymentMethods'],
        const ['cash', 'upi'],
      ).map((e) => e.toLowerCase()).toList(),
      adminName: FirestoreParse.nullableStr(json['adminName']) ??
          FirestoreParse.nullableStr(json['ownerName']) ??
          FirestoreParse.str(json['contactPerson']),
      facilities: parsedFacilities,
      amenities: parsedAmenities,
      ownerName: FirestoreParse.str(json['ownerName']),
      ownerContact: FirestoreParse.str(json['ownerContact']),
      managerName: FirestoreParse.str(json['managerName']),
      managerContact: FirestoreParse.str(json['managerContact']),
      adminContact: FirestoreParse.str(json['adminContact']),
      googleMapsUrl: FirestoreParse.nullableStr(json['googleMapsUrl']) ??
          FirestoreParse.nullableStr(json['mapsUrl']) ??
          FirestoreParse.str(socialLinksMap['maps']),
      wifiSsid: FirestoreParse.nullableStr(json['wifiSsid']) ?? FirestoreParse.str(json['wifiName']),
      wifiPassword: FirestoreParse.nullableStr(json['wifiPassword']) ?? FirestoreParse.str(json['wifiPass']),
      lastAutomationRunAt: FirestoreParse.nullableStr(json['lastAutomationRunAt']),
      lastMaintenanceReport: json['lastMaintenanceReport'] is Map
          ? FirestoreParse.map(json['lastMaintenanceReport'])
          : null,
      enableGstBilling: FirestoreParse.boolVal(json['enableGstBilling']) ||
          FirestoreParse.boolVal(json['isGstEnabled']),
      gstin: FirestoreParse.str(json['gstin'] ?? json['gstNumber']).trim(),
      gstLegalName: FirestoreParse.str(json['gstLegalName'] ?? json['legalName']).trim(),
      gstRate: FirestoreParse.doubleVal(json['gstRate'], 18.0),
      sacCode: FirestoreParse.str(json['sacCode'], '999293').trim(),
      policyUpdatedAt: FirestoreParse.date(json['policyUpdatedAt']),
      seatHoldMinutes: FirestoreParse.intVal(json['seatHoldMinutes'], 10).clamp(5, 30),
      reminderOffsets: json['reminderOffsets'] is List
          ? (json['reminderOffsets'] as List).map((e) => FirestoreParse.intVal(e)).toSet().toList()
          : const [3, 1, 0],
      saasPlan: FirestoreParse.str(json['saasPlan'], 'trial'),
      subscriptionStatus: FirestoreParse.str(json['subscriptionStatus'], 'active'),
      trialEndsAt: FirestoreParse.date(json['trialEndsAt']),
      nextDueDate: FirestoreParse.date(json['nextDueDate']),
      maxSeats: FirestoreParse.intVal(json['maxSeats']),
      maxStudents: FirestoreParse.intVal(json['maxStudents']),
      maxStaff: FirestoreParse.intVal(json['maxStaff']),
      maxBranches: json.containsKey('maxBranches')
          ? FirestoreParse.intVal(json['maxBranches'], 1)
          : 1,
      slug: FirestoreParse.str(json['slug']),
      joinCode: FirestoreParse.str(json['joinCode']),
      enabledFeatures: FirestoreParse.map(json['enabledFeatures']).map(
        (k, v) => MapEntry(k, FirestoreParse.boolVal(v, true)),
      ),
      forceLogoutAt: FirestoreParse.date(json['forceLogoutAt']),
      provisionalUnlockUntil: FirestoreParse.date(json['provisionalUnlockUntil']),
      lastProvisionalUnlockAt: FirestoreParse.date(json['lastProvisionalUnlockAt']),
      pendingRentUtr: json['pendingRentUtr']?.toString(),
      offlineLicenseGraceHours: json.containsKey('offlineLicenseGraceHours')
          ? FirestoreParse.intVal(json['offlineLicenseGraceHours'], 72)
          : 72,
      gracePeriodDays: json.containsKey('gracePeriodDays')
          ? FirestoreParse.intVal(json['gracePeriodDays'], 3)
          : 3,
      warningThresholdPct: json.containsKey('warningThresholdPct')
          ? FirestoreParse.intVal(json['warningThresholdPct'], 80).clamp(50, 99)
          : 80,
      enforcementMode: (json['enforcementMode'] ?? 'soft_hard').toString(),
      capWarningMessage: (json['capWarningMessage'] ?? '').toString(),
      isArchived: FirestoreParse.boolVal(json['isArchived'], false),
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
      if (liveSince != null) 'liveSince': liveSince!.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'whatsappNumber': whatsappNumber,
      'membershipPrefix': membershipPrefix,
      'tagline': tagline,
      'whatsappWelcomeTemplate': whatsappWelcomeTemplate,
      'whatsappReceiptTemplate': whatsappReceiptTemplate,
      'whatsappDueReminderTemplate': whatsappDueReminderTemplate,
      'whatsappExpiryReminderTemplate': whatsappExpiryReminderTemplate,
      'whatsappBirthdayTemplate': whatsappBirthdayTemplate,
      if (whatsappTemplates.isNotEmpty) 'whatsappTemplates': whatsappTemplates,
      'whatsappPendingAdmissionTemplate': whatsappPendingAdmissionTemplate,
      'whatsappRejoinOfferTemplate': whatsappRejoinOfferTemplate,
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
      'saasPlan': saasPlan,
      'subscriptionStatus': subscriptionStatus,
      if (trialEndsAt != null) 'trialEndsAt': trialEndsAt!.toIso8601String(),
      if (nextDueDate != null) 'nextDueDate': nextDueDate!.toIso8601String(),
      'maxSeats': maxSeats,
      'maxStudents': maxStudents,
      'maxStaff': maxStaff,
      'maxBranches': maxBranches,
      if (slug.isNotEmpty) 'slug': slug,
      if (joinCode.isNotEmpty) 'joinCode': joinCode,
      if (enabledFeatures.isNotEmpty) 'enabledFeatures': enabledFeatures,
      if (forceLogoutAt != null) 'forceLogoutAt': forceLogoutAt!.toIso8601String(),
      if (pendingRentUtr != null && pendingRentUtr!.isNotEmpty) 'pendingRentUtr': pendingRentUtr,
      'offlineLicenseGraceHours': offlineLicenseGraceHours,
      'gracePeriodDays': gracePeriodDays,
      'warningThresholdPct': warningThresholdPct,
      'enforcementMode': enforcementMode,
      if (capWarningMessage.isNotEmpty) 'capWarningMessage': capWarningMessage,
      if (isArchived) 'isArchived': isArchived,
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
    DateTime? liveSince,
    DateTime? updatedAt,
    String? whatsappNumber,
    String? membershipPrefix,
    String? tagline,
    String? whatsappWelcomeTemplate,
    String? whatsappReceiptTemplate,
    String? whatsappDueReminderTemplate,
    String? whatsappExpiryReminderTemplate,
    String? whatsappBirthdayTemplate,
    Map<String, Map<String, String>>? whatsappTemplates,
    String? whatsappPendingAdmissionTemplate,
    String? whatsappRejoinOfferTemplate,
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
    String? saasPlan,
    String? subscriptionStatus,
    DateTime? trialEndsAt,
    DateTime? nextDueDate,
    int? maxSeats,
    int? maxStudents,
    int? maxStaff,
    int? maxBranches,
    String? slug,
    String? joinCode,
    Map<String, bool>? enabledFeatures,
    DateTime? forceLogoutAt,
    int? offlineLicenseGraceHours,
    int? gracePeriodDays,
    int? warningThresholdPct,
    String? enforcementMode,
    String? capWarningMessage,
    bool? isArchived,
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
      liveSince: liveSince ?? this.liveSince,
      updatedAt: updatedAt ?? this.updatedAt,
      whatsappNumber: whatsappNumber ?? this.whatsappNumber,
      membershipPrefix: membershipPrefix ?? this.membershipPrefix,
      tagline: tagline ?? this.tagline,
      whatsappWelcomeTemplate: whatsappWelcomeTemplate ?? this.whatsappWelcomeTemplate,
      whatsappReceiptTemplate: whatsappReceiptTemplate ?? this.whatsappReceiptTemplate,
      whatsappDueReminderTemplate: whatsappDueReminderTemplate ?? this.whatsappDueReminderTemplate,
      whatsappExpiryReminderTemplate: whatsappExpiryReminderTemplate ?? this.whatsappExpiryReminderTemplate,
      whatsappBirthdayTemplate: whatsappBirthdayTemplate ?? this.whatsappBirthdayTemplate,
      whatsappTemplates: whatsappTemplates ?? this.whatsappTemplates,
      whatsappPendingAdmissionTemplate: whatsappPendingAdmissionTemplate ?? this.whatsappPendingAdmissionTemplate,
      whatsappRejoinOfferTemplate: whatsappRejoinOfferTemplate ?? this.whatsappRejoinOfferTemplate,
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
      saasPlan: saasPlan ?? this.saasPlan,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      trialEndsAt: trialEndsAt ?? this.trialEndsAt,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      maxSeats: maxSeats ?? this.maxSeats,
      maxStudents: maxStudents ?? this.maxStudents,
      maxStaff: maxStaff ?? this.maxStaff,
      maxBranches: maxBranches ?? this.maxBranches,
      slug: slug ?? this.slug,
      joinCode: joinCode ?? this.joinCode,
      enabledFeatures: enabledFeatures ?? this.enabledFeatures,
      forceLogoutAt: forceLogoutAt ?? this.forceLogoutAt,
      offlineLicenseGraceHours: offlineLicenseGraceHours ?? this.offlineLicenseGraceHours,
      gracePeriodDays: gracePeriodDays ?? this.gracePeriodDays,
      warningThresholdPct: warningThresholdPct ?? this.warningThresholdPct,
      enforcementMode: enforcementMode ?? this.enforcementMode,
      capWarningMessage: capWarningMessage ?? this.capWarningMessage,
      isArchived: isArchived ?? this.isArchived,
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

  static Map<String, Map<String, String>> _parseTemplatesMap(dynamic raw) {
    if (raw is! Map) return const {};
    final out = <String, Map<String, String>>{};
    raw.forEach((typeKey, langMap) {
      if (langMap is Map) {
        final inner = <String, String>{};
        langMap.forEach((langKey, val) {
          if (val != null && val.toString().isNotEmpty) {
            inner[langKey.toString()] = val.toString();
          }
        });
        if (inner.isNotEmpty) {
          out[typeKey.toString()] = inner;
        }
      }
    });
    return out;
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

}
