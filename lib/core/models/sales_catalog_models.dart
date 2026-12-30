import 'package:intl/intl.dart';

/// Billing / ownership term for LibSpace plans.
enum BillingTerm {
  trial('trial', 'Free Trial', '14-Day Sandbox', 0),
  quarterly('quarterly', 'Quarterly', '3 Months', 3),
  halfYearly('halfYearly', 'Half-Yearly', '6 Months', 6),
  yearly('yearly', 'Yearly', '12 Months', 12),
  lifetimeBuyout('lifetimeBuyout', 'Entire System Sell', 'One-Time Buyout', 0),
  custom('custom', 'Custom Pack', 'Tailored Plan', 6);

  final String code;
  final String label;
  final String durationLabel;
  final int defaultMonths;

  const BillingTerm(this.code, this.label, this.durationLabel, this.defaultMonths);

  static BillingTerm fromCode(String? raw) {
    final norm = (raw ?? '').trim().toLowerCase();
    for (final v in values) {
      if (v.code.toLowerCase() == norm) return v;
    }
    if (norm == 'quarterly' || norm == '3m') return BillingTerm.quarterly;
    if (norm == 'half_yearly' || norm == '6m') return BillingTerm.halfYearly;
    if (norm == '12m' || norm == 'annual') return BillingTerm.yearly;
    if (norm == 'buyout' || norm == 'lifetime' || norm == 'system_sell') {
      return BillingTerm.lifetimeBuyout;
    }
    return BillingTerm.yearly;
  }
}

class DynamicSaasPlan {
  final String id;
  final String code;
  final String name;
  final String subtitle;
  final String badge;
  final BillingTerm billingTerm;
  final int durationMonths;
  final double price;
  final String priceLabel;
  final int maxStudents;
  final int maxSeats;
  final int maxStaff;
  final int maxBranches;
  final Map<String, bool> includedFeatures;
  final List<String> highlights;
  final bool isPublic;
  final bool isFeatured;
  final int sortOrder;
  final String contractTemplateId;

  const DynamicSaasPlan({
    required this.id,
    required this.code,
    required this.name,
    required this.subtitle,
    this.badge = '',
    required this.billingTerm,
    required this.durationMonths,
    required this.price,
    this.priceLabel = '',
    required this.maxStudents,
    required this.maxSeats,
    required this.maxStaff,
    required this.maxBranches,
    this.includedFeatures = const {},
    this.highlights = const [],
    this.isPublic = true,
    this.isFeatured = false,
    this.sortOrder = 0,
    this.contractTemplateId = 'saas_yearly',
  });

  String formattedPrice() {
    if (priceLabel.trim().isNotEmpty) return priceLabel.trim();
    if (price <= 0) return '₹0';
    return NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0).format(price);
  }

  String effectiveMonthlyLabel() {
    if (billingTerm == BillingTerm.lifetimeBuyout) return 'One-time ownership • No monthly rent';
    if (billingTerm == BillingTerm.trial || price <= 0) return '14 days free access';
    final months = durationMonths > 0 ? durationMonths : 12;
    final perMo = (price / months).round();
    return '≈ ₹$perMo/mo effective';
  }

  DynamicSaasPlan copyWith({
    String? id,
    String? code,
    String? name,
    String? subtitle,
    String? badge,
    BillingTerm? billingTerm,
    int? durationMonths,
    double? price,
    String? priceLabel,
    int? maxStudents,
    int? maxSeats,
    int? maxStaff,
    int? maxBranches,
    Map<String, bool>? includedFeatures,
    List<String>? highlights,
    bool? isPublic,
    bool? isFeatured,
    int? sortOrder,
    String? contractTemplateId,
  }) {
    return DynamicSaasPlan(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      subtitle: subtitle ?? this.subtitle,
      badge: badge ?? this.badge,
      billingTerm: billingTerm ?? this.billingTerm,
      durationMonths: durationMonths ?? this.durationMonths,
      price: price ?? this.price,
      priceLabel: priceLabel ?? this.priceLabel,
      maxStudents: maxStudents ?? this.maxStudents,
      maxSeats: maxSeats ?? this.maxSeats,
      maxStaff: maxStaff ?? this.maxStaff,
      maxBranches: maxBranches ?? this.maxBranches,
      includedFeatures: includedFeatures ?? this.includedFeatures,
      highlights: highlights ?? this.highlights,
      isPublic: isPublic ?? this.isPublic,
      isFeatured: isFeatured ?? this.isFeatured,
      sortOrder: sortOrder ?? this.sortOrder,
      contractTemplateId: contractTemplateId ?? this.contractTemplateId,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'code': code,
        'name': name,
        'subtitle': subtitle,
        'badge': badge,
        'billingTerm': billingTerm.code,
        'durationMonths': durationMonths,
        'price': price,
        'priceLabel': priceLabel,
        'maxStudents': maxStudents,
        'maxSeats': maxSeats,
        'maxStaff': maxStaff,
        'maxBranches': maxBranches,
        'includedFeatures': includedFeatures,
        'highlights': highlights,
        'isPublic': isPublic,
        'isFeatured': isFeatured,
        'sortOrder': sortOrder,
        'contractTemplateId': contractTemplateId,
      };

  factory DynamicSaasPlan.fromJson(Map<String, dynamic> json) {
    final rawFeatures = json['includedFeatures'];
    final features = <String, bool>{};
    if (rawFeatures is Map) {
      rawFeatures.forEach((k, v) {
        features[k.toString()] = v == true;
      });
    }
    final rawHighlights = json['highlights'];
    final highlights = rawHighlights is List
        ? rawHighlights.map((e) => e.toString()).where((e) => e.isNotEmpty).toList()
        : <String>[];
    final term = BillingTerm.fromCode(json['billingTerm']?.toString());
    return DynamicSaasPlan(
      id: (json['id'] ?? json['code'] ?? '').toString(),
      code: (json['code'] ?? json['id'] ?? '').toString(),
      name: (json['name'] ?? 'LibSpace Plan').toString(),
      subtitle: (json['subtitle'] ?? '').toString(),
      badge: (json['badge'] ?? '').toString(),
      billingTerm: term,
      durationMonths: (json['durationMonths'] as num?)?.toInt() ?? term.defaultMonths,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      priceLabel: (json['priceLabel'] ?? '').toString(),
      maxStudents: (json['maxStudents'] as num?)?.toInt() ?? 100,
      maxSeats: (json['maxSeats'] as num?)?.toInt() ?? 100,
      maxStaff: (json['maxStaff'] as num?)?.toInt() ?? 2,
      maxBranches: (json['maxBranches'] as num?)?.toInt() ?? 1,
      includedFeatures: features,
      highlights: highlights,
      isPublic: json['isPublic'] != false,
      isFeatured: json['isFeatured'] == true,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      contractTemplateId: (json['contractTemplateId'] ??
              (term == BillingTerm.lifetimeBuyout
                  ? 'system_buyout_full'
                  : term == BillingTerm.quarterly
                      ? 'saas_quarterly'
                      : term == BillingTerm.halfYearly
                          ? 'saas_half_yearly'
                          : 'saas_yearly'))
          .toString(),
    );
  }
}

class DynamicAddonModule {
  final String key;
  final String title;
  final String description;
  final double monthlyPrice;
  final bool isActive;

  const DynamicAddonModule({
    required this.key,
    required this.title,
    this.description = '',
    required this.monthlyPrice,
    this.isActive = true,
  });

  Map<String, dynamic> toJson() => {
        'key': key,
        'title': title,
        'description': description,
        'monthlyPrice': monthlyPrice,
        'isActive': isActive,
      };

  factory DynamicAddonModule.fromJson(Map<String, dynamic> json) {
    return DynamicAddonModule(
      key: (json['key'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      monthlyPrice: (json['monthlyPrice'] as num?)?.toDouble() ?? 49,
      isActive: json['isActive'] != false,
    );
  }
}

class DynamicRateCard {
  final double baseMonthlyPlatform;
  final double perSeatMonthly;
  final double perExtraBranchMonthly;
  final double perModuleMonthly;
  final double halfYearlyDiscountPct;
  final double yearlyDiscountPct;
  final double buyoutBasePrice;
  final double buyoutPerSeat;
  final double buyoutPerExtraBranch;
  final double maxCustomDiscountPct;
  final double gstPercent;
  final bool showCustomPackBuilder;
  final bool showBuyoutOption;

  const DynamicRateCard({
    this.baseMonthlyPlatform = 499,
    this.perSeatMonthly = 3,
    this.perExtraBranchMonthly = 299,
    this.perModuleMonthly = 49,
    this.halfYearlyDiscountPct = 10,
    this.yearlyDiscountPct = 20,
    this.buyoutBasePrice = 29999,
    this.buyoutPerSeat = 40,
    this.buyoutPerExtraBranch = 4999,
    this.maxCustomDiscountPct = 90,
    this.gstPercent = 0,
    this.showCustomPackBuilder = true,
    this.showBuyoutOption = false,
  });

  double calculateCustomTotal({
    required BillingTerm term,
    required int seats,
    required int branches,
    required int selectedModulesCount,
  }) {
    final extraBranches = branches > 1 ? branches - 1 : 0;
    if (term == BillingTerm.lifetimeBuyout) {
      final raw = buyoutBasePrice +
          (seats * buyoutPerSeat) +
          (extraBranches * buyoutPerExtraBranch) +
          (selectedModulesCount * perModuleMonthly * 12);
      return raw.roundToDouble();
    }
    final months = term == BillingTerm.quarterly
        ? 3
        : term == BillingTerm.halfYearly
            ? 6
            : 12;
    final monthly = baseMonthlyPlatform +
        (seats * perSeatMonthly) +
        (extraBranches * perExtraBranchMonthly) +
        (selectedModulesCount * perModuleMonthly);
    final gross = monthly * months;
    final discPct = term == BillingTerm.quarterly
        ? 0.0
        : term == BillingTerm.halfYearly
            ? halfYearlyDiscountPct
            : yearlyDiscountPct;
    return (gross * (1 - (discPct / 100))).roundToDouble();
  }

  Map<String, dynamic> toJson() => {
        'baseMonthlyPlatform': baseMonthlyPlatform,
        'perSeatMonthly': perSeatMonthly,
        'perExtraBranchMonthly': perExtraBranchMonthly,
        'perModuleMonthly': perModuleMonthly,
        'halfYearlyDiscountPct': halfYearlyDiscountPct,
        'yearlyDiscountPct': yearlyDiscountPct,
        'buyoutBasePrice': buyoutBasePrice,
        'buyoutPerSeat': buyoutPerSeat,
        'buyoutPerExtraBranch': buyoutPerExtraBranch,
        'maxCustomDiscountPct': maxCustomDiscountPct,
        'gstPercent': gstPercent,
        'showCustomPackBuilder': showCustomPackBuilder,
        'showBuyoutOption': showBuyoutOption,
      };

  factory DynamicRateCard.fromJson(Map<String, dynamic> json) {
    return DynamicRateCard(
      baseMonthlyPlatform: (json['baseMonthlyPlatform'] as num?)?.toDouble() ?? 499,
      perSeatMonthly: (json['perSeatMonthly'] as num?)?.toDouble() ?? 3,
      perExtraBranchMonthly: (json['perExtraBranchMonthly'] as num?)?.toDouble() ?? 299,
      perModuleMonthly: (json['perModuleMonthly'] as num?)?.toDouble() ?? 49,
      halfYearlyDiscountPct: (json['halfYearlyDiscountPct'] as num?)?.toDouble() ?? 10,
      yearlyDiscountPct: (json['yearlyDiscountPct'] as num?)?.toDouble() ?? 20,
      buyoutBasePrice: (json['buyoutBasePrice'] as num?)?.toDouble() ?? 29999,
      buyoutPerSeat: (json['buyoutPerSeat'] as num?)?.toDouble() ?? 40,
      buyoutPerExtraBranch: (json['buyoutPerExtraBranch'] as num?)?.toDouble() ?? 4999,
      maxCustomDiscountPct: (json['maxCustomDiscountPct'] as num?)?.toDouble() ?? 90,
      gstPercent: (json['gstPercent'] as num?)?.toDouble() ?? 0,
      showCustomPackBuilder: json['showCustomPackBuilder'] != false,
      showBuyoutOption: json['showBuyoutOption'] == true,
    );
  }
}

class DynamicSalesContact {
  final String ownerName;
  final String ownerTitle;
  final String email;
  final String phone;
  final String whatsappNumber;
  final String supportHours;
  final String bookingNote;
  final bool showOwnerDock;

  const DynamicSalesContact({
    this.ownerName = 'Krishna Sonpethkar',
    this.ownerTitle = 'Product Owner & Founder',
    this.email = 'ksonpethkar@gmail.com',
    this.phone = '8625982248',
    this.whatsappNumber = '918625982248',
    this.supportHours = '9:00 AM – 9:00 PM IST',
    this.bookingNote = '10-Min Guided Setup & Immediate Onboarding',
    this.showOwnerDock = true,
  });

  String get cleanPhone {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.isEmpty ? '8625982248' : digits;
  }

  String get cleanWhatsapp {
    final digits = whatsappNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return '91$cleanPhone';
    if (digits.length == 10) return '91$digits';
    return digits;
  }

  Map<String, dynamic> toJson() => {
        'ownerName': ownerName,
        'ownerTitle': ownerTitle,
        'email': email,
        'phone': phone,
        'whatsappNumber': whatsappNumber,
        'supportHours': supportHours,
        'bookingNote': bookingNote,
        'showOwnerDock': showOwnerDock,
      };

  factory DynamicSalesContact.fromJson(Map<String, dynamic> json) {
    return DynamicSalesContact(
      ownerName: (json['ownerName'] ?? 'Krishna Sonpethkar').toString(),
      ownerTitle: (json['ownerTitle'] ?? 'Product Owner & Founder').toString(),
      email: (json['email'] ?? 'ksonpethkar@gmail.com').toString(),
      phone: (json['phone'] ?? '8625982248').toString(),
      whatsappNumber: (json['whatsappNumber'] ?? '918625982248').toString(),
      supportHours: (json['supportHours'] ?? '9:00 AM – 9:00 PM IST').toString(),
      bookingNote: (json['bookingNote'] ?? '10-Min Guided Setup & Immediate Onboarding').toString(),
      showOwnerDock: json['showOwnerDock'] != false,
    );
  }
}

class DynamicPromoBanner {
  final bool enabled;
  final String badge;
  final String title;
  final String subtitle;

  const DynamicPromoBanner({
    this.enabled = true,
    this.badge = 'LAUNCH OFFER',
    this.title = 'Save up to 20% on Yearly Plans or Own the Entire System Forever',
    this.subtitle = 'Instant digital contract + same-day onboarding with Krishna Sonpethkar',
  });

  Map<String, dynamic> toJson() => {
        'enabled': enabled,
        'badge': badge,
        'title': title,
        'subtitle': subtitle,
      };

  factory DynamicPromoBanner.fromJson(Map<String, dynamic> json) {
    return DynamicPromoBanner(
      enabled: json['enabled'] != false,
      badge: (json['badge'] ?? 'LAUNCH OFFER').toString(),
      title: (json['title'] ?? '').toString(),
      subtitle: (json['subtitle'] ?? '').toString(),
    );
  }
}

class ShowcaseFeatureItem {
  final String id;
  final String title;
  final String description;
  final String badge;
  final bool isVisible;

  const ShowcaseFeatureItem({
    required this.id,
    required this.title,
    required this.description,
    this.badge = '',
    this.isVisible = true,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'badge': badge,
        'isVisible': isVisible,
      };

  factory ShowcaseFeatureItem.fromJson(Map<String, dynamic> json) {
    return ShowcaseFeatureItem(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      badge: (json['badge'] ?? '').toString(),
      isVisible: json['isVisible'] != false,
    );
  }
}

class ShowcaseSection {
  final String id;
  final String title;
  final String subtitle;
  final String iconKey;
  final bool isVisible;
  final List<ShowcaseFeatureItem> items;

  const ShowcaseSection({
    required this.id,
    required this.title,
    required this.subtitle,
    this.iconKey = 'admin',
    this.isVisible = true,
    required this.items,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'iconKey': iconKey,
        'isVisible': isVisible,
        'items': items.map((i) => i.toJson()).toList(),
      };

  factory ShowcaseSection.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'];
    final items = rawItems is List
        ? rawItems
            .whereType<Map>()
            .map((m) => ShowcaseFeatureItem.fromJson(Map<String, dynamic>.from(m)))
            .toList()
        : <ShowcaseFeatureItem>[];
    return ShowcaseSection(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      subtitle: (json['subtitle'] ?? '').toString(),
      iconKey: (json['iconKey'] ?? 'admin').toString(),
      isVisible: json['isVisible'] != false,
      items: items,
    );
  }
}

class DynamicShowcaseConfig {
  final bool showTourBanner;
  final List<String> tourSteps;
  final bool showRoiCalculator;
  final String roiHeadline;
  final int roiDefaultSeats;
  final int roiDefaultMonthlyFee;
  final int roiLeakagePercent;
  final List<ShowcaseSection> sections;

  const DynamicShowcaseConfig({
    this.showTourBanner = true,
    this.tourSteps = const [
      '1. Try Admin Demo (Seats, Dues & Reports)',
      '2. Try Student Demo (Offline ID Pass & Focus Timer)',
      '3. Build Custom Pack & Download Instant Contract',
    ],
    this.showRoiCalculator = true,
    this.roiHeadline = 'Recovering just 1 missed renewal or ₹500 pending due per month pays for the entire platform.',
    this.roiDefaultSeats = 100,
    this.roiDefaultMonthlyFee = 1000,
    this.roiLeakagePercent = 8,
    this.sections = const [],
  });

  Map<String, dynamic> toJson() => {
        'showTourBanner': showTourBanner,
        'tourSteps': tourSteps,
        'showRoiCalculator': showRoiCalculator,
        'roiHeadline': roiHeadline,
        'roiDefaultSeats': roiDefaultSeats,
        'roiDefaultMonthlyFee': roiDefaultMonthlyFee,
        'roiLeakagePercent': roiLeakagePercent,
        'sections': sections.map((s) => s.toJson()).toList(),
      };

  factory DynamicShowcaseConfig.fromJson(Map<String, dynamic>? json) {
    if (json == null || json.isEmpty) return defaultShowcase();
    final rawSteps = json['tourSteps'];
    final steps = rawSteps is List && rawSteps.isNotEmpty
        ? rawSteps.map((e) => e.toString()).where((e) => e.isNotEmpty).toList()
        : defaultShowcase().tourSteps;
    final rawSec = json['sections'];
    final sections = rawSec is List && rawSec.isNotEmpty
        ? rawSec
            .whereType<Map>()
            .map((m) => ShowcaseSection.fromJson(Map<String, dynamic>.from(m)))
            .toList()
        : defaultShowcase().sections;
    return DynamicShowcaseConfig(
      showTourBanner: json['showTourBanner'] != false,
      tourSteps: steps,
      showRoiCalculator: json['showRoiCalculator'] != false,
      roiHeadline: (json['roiHeadline'] ?? defaultShowcase().roiHeadline).toString(),
      roiDefaultSeats: (json['roiDefaultSeats'] as num?)?.toInt() ?? 100,
      roiDefaultMonthlyFee: (json['roiDefaultMonthlyFee'] as num?)?.toInt() ?? 1000,
      roiLeakagePercent: (json['roiLeakagePercent'] as num?)?.toInt() ?? 8,
      sections: sections,
    );
  }

  static DynamicShowcaseConfig defaultShowcase() {
    return const DynamicShowcaseConfig(
      sections: [
        ShowcaseSection(
          id: 'admin_ops',
          title: 'Admin Portal',
          subtitle: 'Complete desk, student, fee & security control for library owners',
          iconKey: 'admin',
          items: [
            ShowcaseFeatureItem(
              id: 'adm_1',
              title: 'Interactive Visual Floor Plan & Atomic Seat Lock',
              description: 'Color-coded sections (Available, Occupied, Reserved, Maintenance) with 5-minute registration desk hold.',
              badge: 'CORE',
            ),
            ShowcaseFeatureItem(
              id: 'adm_2',
              title: 'Full Student Lifecycle & Aadhaar Masking',
              description: 'Admissions, renewals, seat transfers, grace period tracking, due recovery & UIDAI last-4 masking (XXXX-XXXX-1234).',
              badge: 'COMPLIANT',
            ),
            ShowcaseFeatureItem(
              id: 'adm_3',
              title: '1-Tap Call & WhatsApp Pairing',
              description: 'Every student & admission card has paired Call and WhatsApp buttons for instant fee/renewal alerts.',
              badge: 'HIGH ROI',
            ),
            ShowcaseFeatureItem(
              id: 'adm_4',
              title: 'Financial Pulse & Branded PDF Receipts',
              description: 'Live net profit, margin, pending dues inbox, receipt voiding & WhatsApp verification links.',
            ),
            ShowcaseFeatureItem(
              id: 'adm_5',
              title: 'Zero-Code Form, ID Card & Receipt Builders',
              description: 'Show/hide/rename admission fields, customize ID cards & receipts, and switch branches seamlessly.',
            ),
            ShowcaseFeatureItem(
              id: 'adm_6',
              title: 'Counter Privacy Auto-Lock PIN & Biometrics',
              description: '3-minute inactivity auto-lock + 1-tap Instant Lock so counter tablets never expose student records.',
            ),
          ],
        ),
        ShowcaseSection(
          id: 'student_portal',
          title: 'Student Portal',
          subtitle: 'Self-service experience built for serious 24×7 study hall scholars',
          iconKey: 'student',
          items: [
            ShowcaseFeatureItem(
              id: 'stu_1',
              title: 'Offline-Ready Digital ID Pass & Barcode',
              description: 'Cached locally so students can verify desk number and validity even without internet.',
              badge: 'OFFLINE',
            ),
            ShowcaseFeatureItem(
              id: 'stu_2',
              title: '1-Tap UPI Due Clearance & Proof Upload',
              description: 'Pending balance warning card lets students pay via UPI deep-link and submit UTR for 1-tap admin approval.',
              badge: 'FAST PAY',
            ),
            ShowcaseFeatureItem(
              id: 'stu_3',
              title: 'Custom Study Focus Timer & Daily Topics',
              description: 'Flexible study timer (start, pause, stop, cancel) with personal daily study topic tracking.',
            ),
            ShowcaseFeatureItem(
              id: 'stu_4',
              title: 'Notice Board, Holidays & PDF Receipts',
              description: 'Live unread announcement badges, holiday calendar, library rules & downloadable receipts.',
            ),
            ShowcaseFeatureItem(
              id: 'stu_5',
              title: 'Trilingual UI (English, हिन्दी, मराठी)',
              description: 'Full language switcher, dark/light theme & font-scale parity with the Admin portal.',
            ),
          ],
        ),
        ShowcaseSection(
          id: 'automated_ai',
          title: 'Automated System',
          subtitle: 'Zero-manual-effort intelligence running 24×7 in the background',
          iconKey: 'auto',
          items: [
            ShowcaseFeatureItem(
              id: 'auto_1',
              title: 'Smart Renewal Alerts',
              description: 'Surfaces memberships expiring within 7 days, in grace period, or at risk—plus birthday wishes.',
              badge: 'SMART',
            ),
            ShowcaseFeatureItem(
              id: 'auto_2',
              title: 'Real-Time Dual-Portal Sync',
              description: 'Changes to ID card templates, receipt layouts, announcements, or form fields reflect instantly.',
            ),
            ShowcaseFeatureItem(
              id: 'auto_3',
              title: 'OTA Android & Cache-Busted Web Updates',
              description: 'Automatic version checks and lean 64-bit Android APK updates.',
            ),
            ShowcaseFeatureItem(
              id: 'auto_4',
              title: 'Super-Admin Review & Approval Gate',
              description: 'Every new organization & contract request is reviewed in LibSpace HQ before workspace activation.',
              badge: 'SECURE',
            ),
          ],
        ),
        ShowcaseSection(
          id: 'support_sla',
          title: 'Support & Security',
          subtitle: 'Direct founder backing & immediate issue resolution',
          iconKey: 'support',
          items: [
            ShowcaseFeatureItem(
              id: 'sup_1',
              title: 'Real-Time Crash & Error Monitoring',
              description: 'Issues are surfaced directly in Super-Admin HQ for immediate diagnosis without waiting.',
            ),
            ShowcaseFeatureItem(
              id: 'sup_2',
              title: 'Remote Emergency PIN Reset & Unblock',
              description: 'Locked out of your counter tablet? Super-Admin can reset your Admin PIN remotely in seconds.',
            ),
            ShowcaseFeatureItem(
              id: 'sup_3',
              title: 'Full JSON / CSV Data Portability',
              description: 'Your library owns 100% of its student, seat, and payment records—exportable anytime.',
            ),
            ShowcaseFeatureItem(
              id: 'sup_4',
              title: 'Direct Owner Access (Krishna Sonpethkar)',
              description: '1-tap WhatsApp, Call Helpline (8625982248) & same-day onboarding support.',
            ),
          ],
        ),
      ],
    );
  }
}

class SalesCatalogConfig {
  final List<DynamicSaasPlan> plans;
  final List<DynamicAddonModule> addons;
  final DynamicRateCard rateCard;
  final DynamicSalesContact salesContact;
  final DynamicPromoBanner promoBanner;
  final DynamicShowcaseConfig showcase;

  const SalesCatalogConfig({
    required this.plans,
    required this.addons,
    required this.rateCard,
    required this.salesContact,
    required this.promoBanner,
    this.showcase = const DynamicShowcaseConfig(),
  });

  Map<String, dynamic> toJson() => {
        'plans': plans.map((p) => p.toJson()).toList(),
        'addons': addons.map((a) => a.toJson()).toList(),
        'rateCard': rateCard.toJson(),
        'salesContact': salesContact.toJson(),
        'promoBanner': promoBanner.toJson(),
        'showcase': showcase.toJson(),
      };

  factory SalesCatalogConfig.fromJson(Map<String, dynamic>? json) {
    if (json == null || json.isEmpty) return defaultConfig();
    final rawPlans = json['plans'];
    final plans = rawPlans is List && rawPlans.isNotEmpty
        ? rawPlans
            .whereType<Map>()
            .map((m) => DynamicSaasPlan.fromJson(Map<String, dynamic>.from(m)))
            .toList()
        : defaultConfig().plans;
    plans.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

    final rawAddons = json['addons'];
    final addons = rawAddons is List && rawAddons.isNotEmpty
        ? rawAddons
            .whereType<Map>()
            .map((m) => DynamicAddonModule.fromJson(Map<String, dynamic>.from(m)))
            .toList()
        : defaultConfig().addons;

    return SalesCatalogConfig(
      plans: plans,
      addons: addons,
      rateCard: json['rateCard'] is Map
          ? DynamicRateCard.fromJson(Map<String, dynamic>.from(json['rateCard'] as Map))
          : const DynamicRateCard(),
      salesContact: json['salesContact'] is Map
          ? DynamicSalesContact.fromJson(Map<String, dynamic>.from(json['salesContact'] as Map))
          : const DynamicSalesContact(),
      promoBanner: json['promoBanner'] is Map
          ? DynamicPromoBanner.fromJson(Map<String, dynamic>.from(json['promoBanner'] as Map))
          : const DynamicPromoBanner(),
      showcase: json['showcase'] is Map
          ? DynamicShowcaseConfig.fromJson(Map<String, dynamic>.from(json['showcase'] as Map))
          : DynamicShowcaseConfig.defaultShowcase(),
    );
  }

  static SalesCatalogConfig defaultConfig() {
    const coreFeatures = {
      'enableQrScan': true,
      'enableWaitingList': true,
    };
    const proFeatures = {
      'enableRevenueDashboard': true,
      'enableQrScan': true,
      'enableWaitingList': true,
      'enableDataExport': true,
    };
    const multiBranchFeatures = {
      'enableRevenueDashboard': true,
      'enableBulkImport': true,
      'enableDataExport': true,
      'enableQrScan': true,
      'enableMultiBranch': true,
      'enableWaitingList': true,
      'enableRecycleBin': true,
    };

    return SalesCatalogConfig(
      plans: [
        // 1. Micro (0–50 students, 1 branch)
        DynamicSaasPlan(
          id: 'micro_q',
          code: 'micro_q',
          name: 'Micro — 50 Students (Quarterly)',
          subtitle: '0–50 Students • 1 Branch • 3 Months',
          badge: 'STARTER',
          billingTerm: BillingTerm.quarterly,
          durationMonths: 3,
          price: 999,
          maxStudents: 50,
          maxSeats: 50,
          maxStaff: 1,
          maxBranches: 1,
          includedFeatures: coreFeatures,
          highlights: [
            'Interactive Seat Map & 5-Min Registration Hold',
            'Offline Digital ID Pass & Barcode',
            '1-Tap WhatsApp & Call Renewal Reminders',
            'English, Hindi & Marathi UI',
          ],
          sortOrder: 1,
          contractTemplateId: 'saas_quarterly',
        ),
        DynamicSaasPlan(
          id: 'micro_hy',
          code: 'micro_hy',
          name: 'Micro — 50 Students (Half-Yearly)',
          subtitle: '0–50 Students • 1 Branch • Save 10%',
          badge: 'SAVE 10%',
          billingTerm: BillingTerm.halfYearly,
          durationMonths: 6,
          price: 1799,
          maxStudents: 50,
          maxSeats: 50,
          maxStaff: 1,
          maxBranches: 1,
          includedFeatures: coreFeatures,
          highlights: [
            'Everything in Micro Quarterly',
            'Priority WhatsApp Onboarding Support',
          ],
          sortOrder: 2,
          contractTemplateId: 'saas_half_yearly',
        ),
        DynamicSaasPlan(
          id: 'micro_yr',
          code: 'micro_yr',
          name: 'Micro — 50 Students (Yearly)',
          subtitle: '0–50 Students • 1 Branch • Save 20%',
          badge: 'SAVE 20%',
          billingTerm: BillingTerm.yearly,
          durationMonths: 12,
          price: 3199,
          maxStudents: 50,
          maxSeats: 50,
          maxStaff: 1,
          maxBranches: 1,
          includedFeatures: coreFeatures,
          highlights: [
            'Full 12-Month Operations (₹267/mo)',
            'Free Initial Setup & Onboarding',
          ],
          sortOrder: 3,
          contractTemplateId: 'saas_yearly',
        ),
        // 2. Starter (0–100 students, 1 branch)
        DynamicSaasPlan(
          id: 'starter_q',
          code: 'starter_q',
          name: 'Starter — 100 Students (Quarterly)',
          subtitle: '0–100 Students • 1 Branch • 3 Months',
          badge: 'QUARTERLY',
          billingTerm: BillingTerm.quarterly,
          durationMonths: 3,
          price: 1499,
          maxStudents: 100,
          maxSeats: 100,
          maxStaff: 2,
          maxBranches: 1,
          includedFeatures: coreFeatures,
          highlights: [
            'Everything in Micro for up to 100 Students',
            'Custom ID Card & PDF Receipt Templates',
          ],
          sortOrder: 4,
          contractTemplateId: 'saas_quarterly',
        ),
        DynamicSaasPlan(
          id: 'starter_hy',
          code: 'starter_hy',
          name: 'Starter — 100 Students (Half-Yearly)',
          subtitle: '0–100 Students • 1 Branch • Save 10%',
          badge: 'POPULAR 6M',
          billingTerm: BillingTerm.halfYearly,
          durationMonths: 6,
          price: 2699,
          maxStudents: 100,
          maxSeats: 100,
          maxStaff: 2,
          maxBranches: 1,
          includedFeatures: coreFeatures,
          highlights: [
            '100 Students • 100 Seats • 2 Staff Roles',
            'Instant PDF Receipts & Due Reminders',
          ],
          sortOrder: 5,
          contractTemplateId: 'saas_half_yearly',
        ),
        DynamicSaasPlan(
          id: 'starter_yr',
          code: 'starter_yr',
          name: 'Starter — 100 Students (Yearly)',
          subtitle: '0–100 Students • 1 Branch • Save 20%',
          badge: 'BEST VALUE',
          billingTerm: BillingTerm.yearly,
          durationMonths: 12,
          price: 4799,
          maxStudents: 100,
          maxSeats: 100,
          maxStaff: 2,
          maxBranches: 1,
          includedFeatures: proFeatures,
          highlights: [
            'Full 12-Month Operations (₹400/mo)',
            'Finance Pulse & CSV/PDF Reports Included',
            'Free Onboarding Setup (Waived)',
          ],
          isFeatured: true,
          sortOrder: 6,
          contractTemplateId: 'saas_yearly',
        ),
        // 3. Plus (0–150 students, 1–2 branches)
        DynamicSaasPlan(
          id: 'plus_q',
          code: 'plus_q',
          name: 'Plus — 150 Students (Quarterly)',
          subtitle: '0–150 Students • Up to 2 Branches',
          badge: '1–2 BRANCHES',
          billingTerm: BillingTerm.quarterly,
          durationMonths: 3,
          price: 2099,
          maxStudents: 150,
          maxSeats: 150,
          maxStaff: 3,
          maxBranches: 2,
          includedFeatures: proFeatures,
          highlights: [
            'Finance, Expenses & Profit Pulse',
            'Multi-Hall / 2-Branch Support',
          ],
          sortOrder: 7,
          contractTemplateId: 'saas_quarterly',
        ),
        DynamicSaasPlan(
          id: 'plus_hy',
          code: 'plus_hy',
          name: 'Plus — 150 Students (Half-Yearly)',
          subtitle: '0–150 Students • Up to 2 Branches • Save 10%',
          badge: 'SAVE 10%',
          billingTerm: BillingTerm.halfYearly,
          durationMonths: 6,
          price: 3799,
          maxStudents: 150,
          maxSeats: 150,
          maxStaff: 3,
          maxBranches: 2,
          includedFeatures: proFeatures,
          highlights: [
            '150 Students • Up to 2 Branches • 3 Staff',
            'Waiting List & Priority Queue',
          ],
          sortOrder: 8,
          contractTemplateId: 'saas_half_yearly',
        ),
        DynamicSaasPlan(
          id: 'plus_yr',
          code: 'plus_yr',
          name: 'Plus — 150 Students (Yearly)',
          subtitle: '0–150 Students • Up to 2 Branches • Save 20%',
          badge: 'SAVE 20%',
          billingTerm: BillingTerm.yearly,
          durationMonths: 12,
          price: 6699,
          maxStudents: 150,
          maxSeats: 150,
          maxStaff: 3,
          maxBranches: 2,
          includedFeatures: proFeatures,
          highlights: [
            'Full Year for Growing Libraries (₹558/mo)',
            'Free Branding & Onboarding Setup',
          ],
          sortOrder: 9,
          contractTemplateId: 'saas_yearly',
        ),
        // 4. Growth (0–200 students, 1–3 branches)
        DynamicSaasPlan(
          id: 'growth_q',
          code: 'growth_q',
          name: 'Growth — 200 Students (Quarterly)',
          subtitle: '0–200 Students • Up to 3 Branches',
          badge: '1–3 BRANCHES',
          billingTerm: BillingTerm.quarterly,
          durationMonths: 3,
          price: 2699,
          maxStudents: 200,
          maxSeats: 200,
          maxStaff: 5,
          maxBranches: 3,
          includedFeatures: proFeatures,
          highlights: [
            '200 Students • Up to 3 Branches • 5 Staff',
            'Counter Auto-Lock PIN & Aadhaar Masking',
          ],
          sortOrder: 10,
          contractTemplateId: 'saas_quarterly',
        ),
        DynamicSaasPlan(
          id: 'growth_hy',
          code: 'growth_hy',
          name: 'Growth — 200 Students (Half-Yearly)',
          subtitle: '0–200 Students • Up to 3 Branches • Save 10%',
          badge: 'POPULAR',
          billingTerm: BillingTerm.halfYearly,
          durationMonths: 6,
          price: 4899,
          maxStudents: 200,
          maxSeats: 200,
          maxStaff: 5,
          maxBranches: 3,
          includedFeatures: multiBranchFeatures,
          highlights: [
            'Bulk CSV Import & Deleted Record Recovery',
            'Multi-Branch Switcher & P&L Analytics',
          ],
          sortOrder: 11,
          contractTemplateId: 'saas_half_yearly',
        ),
        DynamicSaasPlan(
          id: 'growth_yr',
          code: 'growth_yr',
          name: 'Growth — 200 Students (Yearly)',
          subtitle: '0–200 Students • Up to 3 Branches • Save 20%',
          badge: 'BEST FOR GROWTH',
          billingTerm: BillingTerm.yearly,
          durationMonths: 12,
          price: 8599,
          maxStudents: 200,
          maxSeats: 200,
          maxStaff: 5,
          maxBranches: 3,
          includedFeatures: multiBranchFeatures,
          highlights: [
            'Full Year All-Modules (₹717/mo)',
            'Dedicated Firebase Project Option',
            'Same-Day Priority Support SLA',
          ],
          isFeatured: true,
          sortOrder: 12,
          contractTemplateId: 'saas_yearly',
        ),
        // 5. Scale (0–300 students, up to 3 branches)
        DynamicSaasPlan(
          id: 'scale_q',
          code: 'scale_q',
          name: 'Scale — 300 Students (Quarterly)',
          subtitle: '0–300 Students • Up to 3 Branches',
          badge: 'QUARTERLY',
          billingTerm: BillingTerm.quarterly,
          durationMonths: 3,
          price: 3599,
          maxStudents: 300,
          maxSeats: 300,
          maxStaff: 8,
          maxBranches: 3,
          includedFeatures: multiBranchFeatures,
          highlights: ['300 Students • 3 Branches • 8 Staff'],
          sortOrder: 13,
          contractTemplateId: 'saas_quarterly',
        ),
        DynamicSaasPlan(
          id: 'scale_hy',
          code: 'scale_hy',
          name: 'Scale — 300 Students (Half-Yearly)',
          subtitle: '0–300 Students • Up to 3 Branches • Save 10%',
          badge: 'SAVE 10%',
          billingTerm: BillingTerm.halfYearly,
          durationMonths: 6,
          price: 6499,
          maxStudents: 300,
          maxSeats: 300,
          maxStaff: 8,
          maxBranches: 3,
          includedFeatures: multiBranchFeatures,
          highlights: ['300 Students • 3 Branches • 8 Staff'],
          sortOrder: 14,
          contractTemplateId: 'saas_half_yearly',
        ),
        DynamicSaasPlan(
          id: 'scale_yr',
          code: 'scale_yr',
          name: 'Scale — 300 Students (Yearly)',
          subtitle: '0–300 Students • Up to 3 Branches • Save 20%',
          badge: 'SAVE 20%',
          billingTerm: BillingTerm.yearly,
          durationMonths: 12,
          price: 11499,
          maxStudents: 300,
          maxSeats: 300,
          maxStaff: 8,
          maxBranches: 3,
          includedFeatures: multiBranchFeatures,
          highlights: [
            'Full Year Scale Plan (₹958/mo)',
            'All Modules + Free CSV Migration',
          ],
          sortOrder: 15,
          contractTemplateId: 'saas_yearly',
        ),
        // 6. Pro Chain (0–500 students, up to 5 branches)
        DynamicSaasPlan(
          id: 'pro_chain_q',
          code: 'pro_chain_q',
          name: 'Pro Chain — 500 Students (Quarterly)',
          subtitle: '0–500 Students • Up to 5 Branches',
          badge: 'UP TO 5 BRANCHES',
          billingTerm: BillingTerm.quarterly,
          durationMonths: 3,
          price: 5499,
          maxStudents: 500,
          maxSeats: 500,
          maxStaff: 12,
          maxBranches: 5,
          includedFeatures: multiBranchFeatures,
          highlights: ['500 Students • Up to 5 Branches • 12 Staff'],
          sortOrder: 16,
          contractTemplateId: 'saas_quarterly',
        ),
        DynamicSaasPlan(
          id: 'pro_chain_hy',
          code: 'pro_chain_hy',
          name: 'Pro Chain — 500 Students (Half-Yearly)',
          subtitle: '0–500 Students • Up to 5 Branches • Save 10%',
          badge: 'SAVE 10%',
          billingTerm: BillingTerm.halfYearly,
          durationMonths: 6,
          price: 9899,
          maxStudents: 500,
          maxSeats: 500,
          maxStaff: 12,
          maxBranches: 5,
          includedFeatures: multiBranchFeatures,
          highlights: ['500 Students • Up to 5 Branches • 12 Staff'],
          sortOrder: 17,
          contractTemplateId: 'saas_half_yearly',
        ),
        DynamicSaasPlan(
          id: 'pro_chain_yr',
          code: 'pro_chain_yr',
          name: 'Pro Chain — 500 Students (Yearly)',
          subtitle: '0–500 Students • Up to 5 Branches • Save 20%',
          badge: 'MULTI-BRANCH',
          billingTerm: BillingTerm.yearly,
          durationMonths: 12,
          price: 17499,
          maxStudents: 500,
          maxSeats: 500,
          maxStaff: 12,
          maxBranches: 5,
          includedFeatures: multiBranchFeatures,
          highlights: [
            'Unified 5-Branch HQ & Consolidated P&L',
            'Dedicated Account Manager & Priority SLA',
          ],
          isFeatured: true,
          sortOrder: 18,
          contractTemplateId: 'saas_yearly',
        ),
        // 7. Unlimited (Custom)
        DynamicSaasPlan(
          id: 'unlimited_yr',
          code: 'unlimited_yr',
          name: 'Unlimited — Enterprise Custom',
          subtitle: 'Unlimited Students, Seats & Branches • Yearly',
          badge: 'CUSTOM',
          billingTerm: BillingTerm.yearly,
          durationMonths: 12,
          price: 24999,
          priceLabel: '₹24,999+ / yr',
          maxStudents: 0,
          maxSeats: 0,
          maxStaff: 0,
          maxBranches: 0,
          includedFeatures: multiBranchFeatures,
          highlights: [
            'Unlimited Students, Seats, Staff & Branches',
            'Dedicated Isolated Firebase Project & Domain',
            'Custom Branded Android APK & Web Portal',
          ],
          sortOrder: 19,
          contractTemplateId: 'saas_yearly',
        ),
      ],
      addons: [
        DynamicAddonModule(
          key: 'extra_branch',
          title: 'Extra Branch (Beyond Plan Cap)',
          description: 'Add 1 extra branch with isolated desks & P&L (+₹4,999/yr)',
          monthlyPrice: 499,
        ),
        DynamicAddonModule(
          key: 'extra_50_students',
          title: 'Extra 50 Student Slots',
          description: 'Expand active student/seat cap by 50 (+₹2,499/yr)',
          monthlyPrice: 249,
        ),
        DynamicAddonModule(
          key: 'enableRevenueDashboard',
          title: 'Finance, Expenses & Profit Pulse',
          description: 'Live revenue, margin, pending dues & P&L analytics',
          monthlyPrice: 149,
        ),
        DynamicAddonModule(
          key: 'enableBulkImport',
          title: 'Bulk Excel / CSV Student Import',
          description: 'Import existing student rosters in 1 click',
          monthlyPrice: 99,
        ),
        DynamicAddonModule(
          key: 'enableDataExport',
          title: 'Audit & CSV Reports Export',
          description: 'Download full student, seat & payment ledgers',
          monthlyPrice: 79,
        ),
        DynamicAddonModule(
          key: 'enableQrScan',
          title: 'QR Pass & Scanner Verification',
          description: 'Instant QR verification for digital student ID cards',
          monthlyPrice: 79,
        ),
        DynamicAddonModule(
          key: 'enableMultiBranch',
          title: 'Multi-Branch Switcher',
          description: 'Manage multiple library branches under one login',
          monthlyPrice: 249,
        ),
        DynamicAddonModule(
          key: 'enableWaitingList',
          title: 'Waiting List & Queue Manager',
          description: 'Track waitlist candidates and assign freed desks',
          monthlyPrice: 79,
        ),
        DynamicAddonModule(
          key: 'enableRecycleBin',
          title: 'Recycle Bin & Recovery',
          description: 'Restore accidentally deleted student/payment records',
          monthlyPrice: 79,
        ),
      ],
      rateCard: const DynamicRateCard(),
      salesContact: const DynamicSalesContact(),
      promoBanner: const DynamicPromoBanner(),
      showcase: DynamicShowcaseConfig.defaultShowcase(),
    );
  }
}

class DynamicContractTemplate {
  final String id;
  final String name;
  final BillingTerm planTerm;
  final String version;
  final String headerSubtitle;
  final String paymentSchedule;
  final String slaSummary;
  final String bodyTemplate;
  final bool isActive;

  const DynamicContractTemplate({
    required this.id,
    required this.name,
    required this.planTerm,
    this.version = 'v1.0',
    this.headerSubtitle = 'LibSpace Digital Library Management Agreement',
    this.paymentSchedule = '100% payable upon activation',
    this.slaSummary = '99.5% cloud uptime • Same-day WhatsApp & remote support',
    required this.bodyTemplate,
    this.isActive = true,
  });

  String render({
    required DynamicSalesContact contact,
    required String clientLibraryName,
    required String clientOwnerName,
    required String clientPhone,
    required String clientEmail,
    required String clientCity,
    required String planName,
    required String billingTermLabel,
    required String seatLimit,
    required String studentLimit,
    required String branchLimit,
    required String includedModules,
    required String totalPayable,
    required String effectiveDate,
    required String expiryDate,
    required String contractId,
  }) {
    final replacements = <String, String>{
      '{{contract_id}}': contractId,
      '{{owner_name}}': contact.ownerName,
      '{{owner_email}}': contact.email,
      '{{owner_phone}}': contact.phone,
      '{{client_library_name}}': clientLibraryName.isEmpty ? '[Client Library Name]' : clientLibraryName,
      '{{client_owner_name}}': clientOwnerName.isEmpty ? '[Client Authorised Signatory]' : clientOwnerName,
      '{{client_phone}}': clientPhone.isEmpty ? '[Client Phone]' : clientPhone,
      '{{client_email}}': clientEmail.isEmpty ? '[Client Email]' : clientEmail,
      '{{client_city}}': clientCity.isEmpty ? '[City]' : clientCity,
      '{{plan_name}}': planName,
      '{{billing_term}}': billingTermLabel,
      '{{seat_limit}}': seatLimit,
      '{{student_limit}}': studentLimit,
      '{{branch_limit}}': branchLimit,
      '{{included_modules}}': includedModules.isEmpty ? 'Core Seat, Student & Pass Suite' : includedModules,
      '{{total_payable}}': totalPayable,
      '{{payment_schedule}}': paymentSchedule,
      '{{sla_summary}}': slaSummary,
      '{{effective_date}}': effectiveDate,
      '{{expiry_date}}': expiryDate,
    };

    var output = bodyTemplate;
    replacements.forEach((key, value) {
      output = output.replaceAll(key, value);
    });
    return output;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'planTerm': planTerm.code,
        'version': version,
        'headerSubtitle': headerSubtitle,
        'paymentSchedule': paymentSchedule,
        'slaSummary': slaSummary,
        'bodyTemplate': bodyTemplate,
        'isActive': isActive,
      };

  factory DynamicContractTemplate.fromJson(Map<String, dynamic> json) {
    return DynamicContractTemplate(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? 'Service Agreement').toString(),
      planTerm: BillingTerm.fromCode(json['planTerm']?.toString()),
      version: (json['version'] ?? 'v1.0').toString(),
      headerSubtitle: (json['headerSubtitle'] ?? '').toString(),
      paymentSchedule: (json['paymentSchedule'] ?? '').toString(),
      slaSummary: (json['slaSummary'] ?? '').toString(),
      bodyTemplate: (json['bodyTemplate'] ?? '').toString(),
      isActive: json['isActive'] != false,
    );
  }
}

class ContractTemplatesConfig {
  final List<DynamicContractTemplate> templates;

  const ContractTemplatesConfig({required this.templates});

  DynamicContractTemplate byIdOrTerm(String? id, BillingTerm term) {
    if (id != null && id.isNotEmpty) {
      for (final t in templates) {
        if (t.id == id && t.isActive) return t;
      }
    }
    for (final t in templates) {
      if (t.planTerm == term && t.isActive) return t;
    }
    return templates.isNotEmpty ? templates.first : defaultConfig().templates.first;
  }

  Map<String, dynamic> toJson() => {
        'templates': templates.map((t) => t.toJson()).toList(),
      };

  factory ContractTemplatesConfig.fromJson(Map<String, dynamic>? json) {
    if (json == null || json.isEmpty) return defaultConfig();
    final raw = json['templates'];
    if (raw is! List || raw.isEmpty) return defaultConfig();
    return ContractTemplatesConfig(
      templates: raw
          .whereType<Map>()
          .map((m) => DynamicContractTemplate.fromJson(Map<String, dynamic>.from(m)))
          .toList(),
    );
  }

  static ContractTemplatesConfig defaultConfig() {
    return const ContractTemplatesConfig(
      templates: [
        DynamicContractTemplate(
          id: 'saas_quarterly',
          name: 'Quarterly Subscription Agreement (3 Months)',
          planTerm: BillingTerm.quarterly,
          version: 'v2.0',
          headerSubtitle: 'LibSpace 3-Month Library Operations License',
          paymentSchedule: '100% upfront for 3-month term via UPI / Bank Transfer',
          slaSummary: '99.5% cloud uptime • Same-day WhatsApp & remote support',
          bodyTemplate: '''
QUARTERLY SERVICE & SUBSCRIPTION AGREEMENT — 3 MONTHS
Contract Ref: {{contract_id}} | Effective Date: {{effective_date}} | Term End: {{expiry_date}}

1. PARTIES
Provider: {{owner_name}} (LibSpace) | Email: {{owner_email}} | Helpline: {{owner_phone}}
Client: {{client_library_name}} (Rep: {{client_owner_name}}, {{client_city}}) | Phone: {{client_phone}} | Email: {{client_email}}

2. SUBSCRIBED PLAN & QUOTAS
• Plan: {{plan_name}} ({{billing_term}})
• Seat Capacity: {{seat_limit}} | Student Limit: {{student_limit}} | Branch Limit: {{branch_limit}}
• Included Modules: {{included_modules}}

3. COMMERCIALS & PAYMENT
• Total Quarterly Fee: {{total_payable}}
• Payment Schedule: {{payment_schedule}}
• Setup / onboarding fees (if applicable) are non-refundable once setup starts.

4. DATA PRIVACY, ISOLATION & DPDP ACT 2023 COMPLIANCE
• Roles: {{client_library_name}} acts as the Data Fiduciary; LibSpace acts solely as Data Processor.
• Strict Tenant Isolation: Client runs on its own isolated database (asia-south1, India) — zero cross-tenant access is permitted.
• Confidentiality: Provider will never sell, share, or disclose Client's student roster or financial records to third parties.
• Breach Notice: Any confirmed security incident affecting Client data will be notified within 72 hours.

5. 30-DAY DATA EXPORT GUARANTEE & RENEWAL
• Existing students, receipts, and reports are NEVER deleted on plan downgrades or expiry.
• Upon cancellation, Client receives 30 calendar days to export CSV/PDF copies before scheduled deletion.

6. LIABILITY, FORCE MAJEURE & JURISDICTION
• Provider is not liable for indirect losses or outages caused by third-party cloud/telecom/internet failures (Force Majeure).
• Total liability is capped at fees actually paid by Client during the preceding 3 months.
• Support SLA: {{sla_summary}}.
• Governing Law: Laws of India (exclusive jurisdiction of competent courts in Maharashtra, India).
''',
        ),
        DynamicContractTemplate(
          id: 'saas_half_yearly',
          name: 'Half-Yearly Subscription Agreement (6 Months)',
          planTerm: BillingTerm.halfYearly,
          version: 'v2.0',
          headerSubtitle: 'LibSpace 6-Month Library Operations License',
          paymentSchedule: '100% upfront for 6-month term (includes 10% savings)',
          slaSummary: '99.5% cloud uptime • Same-day WhatsApp & remote support',
          bodyTemplate: '''
HALF-YEARLY SERVICE & SUBSCRIPTION AGREEMENT — 6 MONTHS
Contract Ref: {{contract_id}} | Effective Date: {{effective_date}} | Term End: {{expiry_date}}

1. PARTIES
Provider: {{owner_name}} (LibSpace) | Email: {{owner_email}} | Helpline: {{owner_phone}}
Client: {{client_library_name}} (Rep: {{client_owner_name}}, {{client_city}}) | Phone: {{client_phone}} | Email: {{client_email}}

2. SUBSCRIBED PLAN & QUOTAS
• Plan: {{plan_name}} ({{billing_term}})
• Seat Capacity: {{seat_limit}} | Student Limit: {{student_limit}} | Branch Limit: {{branch_limit}}
• Included Modules: {{included_modules}}

3. COMMERCIALS & PAYMENT
• Total Half-Yearly Fee: {{total_payable}}
• Payment Schedule: {{payment_schedule}}
• Setup / onboarding fees (if applicable) are non-refundable once setup starts.

4. DATA PRIVACY, ISOLATION & DPDP ACT 2023 COMPLIANCE
• Roles: {{client_library_name}} acts as the Data Fiduciary; LibSpace acts solely as Data Processor.
• Strict Tenant Isolation: Client runs on its own isolated database (asia-south1, India) — zero cross-tenant access is permitted.
• Confidentiality: Provider will never sell, share, or disclose Client's student roster or financial records to third parties.
• Breach Notice: Any confirmed security incident affecting Client data will be notified within 72 hours.

5. 30-DAY DATA EXPORT GUARANTEE & RENEWAL
• Existing students, receipts, and reports are NEVER deleted on plan downgrades or expiry.
• Upon cancellation, Client receives 30 calendar days to export CSV/PDF copies before scheduled deletion.

6. LIABILITY, FORCE MAJEURE & JURISDICTION
• Provider is not liable for indirect losses or outages caused by third-party cloud/telecom/internet failures (Force Majeure).
• Total liability is capped at fees actually paid by Client during the preceding 6 months.
• Support SLA: {{sla_summary}}.
• Governing Law: Laws of India (exclusive jurisdiction of competent courts in Maharashtra, India).
''',
        ),
        DynamicContractTemplate(
          id: 'saas_yearly',
          name: 'Yearly Subscription Agreement (12 Months)',
          planTerm: BillingTerm.yearly,
          version: 'v2.0',
          headerSubtitle: 'LibSpace 12-Month Priority Library License',
          paymentSchedule: '100% upfront for 12-month term (includes 20% annual savings)',
          slaSummary: '99.5% cloud uptime • Priority WhatsApp support + Free initial CSV import',
          bodyTemplate: '''
ANNUAL SERVICE & SUBSCRIPTION AGREEMENT — 12 MONTHS
Contract Ref: {{contract_id}} | Effective Date: {{effective_date}} | Renewal Date: {{expiry_date}}

1. PARTIES
Provider: {{owner_name}} (LibSpace) | Email: {{owner_email}} | Helpline: {{owner_phone}}
Client: {{client_library_name}} (Rep: {{client_owner_name}}, {{client_city}}) | Phone: {{client_phone}} | Email: {{client_email}}

2. SUBSCRIBED PLAN & QUOTAS
• Plan: {{plan_name}} ({{billing_term}})
• Seat Capacity: {{seat_limit}} | Student Limit: {{student_limit}} | Branch Limit: {{branch_limit}}
• Included Modules: {{included_modules}}

3. COMMERCIALS & ANNUAL BENEFITS
• Total Annual Fee: {{total_payable}}
• Payment Schedule: {{payment_schedule}}
• Price Lock Guarantee: Your per-seat rate is locked for the full 12-month term.
• Setup / onboarding fees (if applicable) are non-refundable once setup starts.

4. DATA PRIVACY, ISOLATION & DPDP ACT 2023 COMPLIANCE
• Roles: {{client_library_name}} acts as the Data Fiduciary; LibSpace acts solely as Data Processor.
• Strict Tenant Isolation: Client runs on its own isolated database (asia-south1, India) — zero cross-tenant access is permitted.
• Confidentiality: Provider will never sell, share, or disclose Client's student roster or financial records to third parties.
• Breach Notice: Any confirmed security incident affecting Client data will be notified within 72 hours.

5. 30-DAY DATA EXPORT GUARANTEE & RENEWAL
• Existing students, receipts, and reports are NEVER deleted on plan downgrades or expiry.
• Upon cancellation, Client receives 30 calendar days to export CSV/PDF copies before scheduled deletion.

6. LIABILITY, FORCE MAJEURE & JURISDICTION
• Provider is not liable for indirect losses or outages caused by third-party cloud/telecom/internet failures (Force Majeure).
• Total liability is capped at fees actually paid by Client during the preceding 6 months.
• Support SLA: {{sla_summary}}.
• Governing Law: Laws of India (exclusive jurisdiction of competent courts in Maharashtra, India).
''',
        ),
        DynamicContractTemplate(
          id: 'system_buyout_full',
          name: 'Entire System Sell — Perpetual Buyout Agreement',
          planTerm: BillingTerm.lifetimeBuyout,
          version: 'v2.0',
          isActive: false,
          headerSubtitle: 'Dedicated Ownership & Perpetual License Contract',
          paymentSchedule: '50% Booking Advance + 50% Upon Live Deployment & Handover',
          slaSummary: '90-Day Bug-Fix Warranty Included • Optional Annual Maintenance (AMC) thereafter',
          bodyTemplate: '''
ENTIRE SYSTEM SELL & PERPETUAL LICENSE AGREEMENT
Contract Ref: {{contract_id}} | Effective Date: {{effective_date}} | Validity: Perpetual (Lifetime)

1. PARTIES
Licensor / Developer: {{owner_name}} (LibSpace) | Email: {{owner_email}} | Phone: {{owner_phone}}
Buyer / Owner: {{client_library_name}} (Rep: {{client_owner_name}}, {{client_city}}) | Phone: {{client_phone}} | Email: {{client_email}}

2. SYSTEM SCOPE & DELIVERABLES
• Package: {{plan_name}} ({{billing_term}})
• Capacity: {{seat_limit}} Seats | {{student_limit}} Students | {{branch_limit}} Branch(es)
• Modules Included: {{included_modules}}

3. ONE-TIME BUYOUT CONSIDERATION
• Total One-Time Price: {{total_payable}}
• Payment Schedule: {{payment_schedule}}
• Zero Recurring Rent: Buyer pays ₹0 monthly software rent to Licensor.

4. DATA PRIVACY, ISOLATION & DPDP ACT 2023 COMPLIANCE
• Ownership: Buyer owns all student records, receipts, and seat layouts stored in Buyer's isolated database (asia-south1, India).
• Roles: {{client_library_name}} acts as Data Fiduciary; Licensor acts strictly as technical provider with zero unauthorized access.
• Confidentiality: Licensor will never sell, share, or disclose Buyer data to any third party.
• Breach Notice: Any confirmed security issue discovered during active AMC/warranty support will be notified within 72 hours.

5. WARRANTY, LIABILITY & JURISDICTION
• Warranty & Support: {{sla_summary}}.
• Liability Cap: Total liability is limited to fees paid under this agreement.
• Force Majeure: Licensor is not liable for outages caused by third-party cloud, telecom, or internet failures.
• Governing Law: Laws of India (exclusive jurisdiction of competent courts in Maharashtra, India).
''',
        ),
        DynamicContractTemplate(
          id: 'custom_pack',
          name: 'Custom Tailored Pack Agreement',
          planTerm: BillingTerm.custom,
          version: 'v2.0',
          headerSubtitle: 'Tailored Capacity & Module Agreement',
          paymentSchedule: '100% payable upon workspace activation',
          slaSummary: '99.5% cloud uptime • Direct WhatsApp support',
          bodyTemplate: '''
CUSTOM PACK SERVICE AGREEMENT
Contract Ref: {{contract_id}} | Effective Date: {{effective_date}} | Term End: {{expiry_date}}

1. PARTIES
Provider: {{owner_name}} (LibSpace) | Email: {{owner_email}} | Phone: {{owner_phone}}
Client: {{client_library_name}} (Rep: {{client_owner_name}}, {{client_city}}) | Phone: {{client_phone}} | Email: {{client_email}}

2. CUSTOM CONFIGURATION
• Pack: {{plan_name}} ({{billing_term}})
• Seats: {{seat_limit}} | Students: {{student_limit}} | Branches: {{branch_limit}}
• Selected Modules: {{included_modules}}

3. COMMERCIALS & PAYMENT
• Total Payable: {{total_payable}}
• Payment Schedule: {{payment_schedule}}
• Setup / onboarding fees (if applicable) are non-refundable once setup starts.

4. DATA PRIVACY, ISOLATION & DPDP ACT 2023 COMPLIANCE
• Roles: {{client_library_name}} acts as the Data Fiduciary; LibSpace acts solely as Data Processor.
• Strict Tenant Isolation: Client runs on its own isolated database (asia-south1, India) — zero cross-tenant access is permitted.
• Confidentiality: Provider will never sell, share, or disclose Client's student roster or financial records to third parties.
• Breach Notice: Any confirmed security incident affecting Client data will be notified within 72 hours.

5. 30-DAY DATA EXPORT GUARANTEE & RENEWAL
• Existing students, receipts, and reports are NEVER deleted on plan downgrades or expiry.
• Upon cancellation, Client receives 30 calendar days to export CSV/PDF copies before scheduled deletion.

6. LIABILITY, FORCE MAJEURE & JURISDICTION
• Provider is not liable for indirect losses or outages caused by third-party cloud/telecom/internet failures (Force Majeure).
• Total liability is capped at fees actually paid by Client during the preceding 6 months.
• Support SLA: {{sla_summary}}.
• Governing Law: Laws of India (exclusive jurisdiction of competent courts in Maharashtra, India).
''',
        ),
      ],
    );
  }
}

class SalesLeadModel {
  final String id;
  final String libraryName;
  final String ownerName;
  final String phone;
  final String email;
  final String city;
  final String selectedPlanId;
  final String selectedPlanName;
  final String billingTerm;
  final double totalPayable;
  final int seatsRequested;
  final int branchesRequested;
  final List<String> modulesSelected;
  final String contractTemplateId;
  final String contractId;
  final bool contractAccepted;
  final String status;
  final String notes;
  final DateTime? createdAt;

  const SalesLeadModel({
    required this.id,
    required this.libraryName,
    required this.ownerName,
    required this.phone,
    this.email = '',
    this.city = '',
    required this.selectedPlanId,
    required this.selectedPlanName,
    required this.billingTerm,
    required this.totalPayable,
    this.seatsRequested = 100,
    this.branchesRequested = 1,
    this.modulesSelected = const [],
    this.contractTemplateId = '',
    this.contractId = '',
    this.contractAccepted = false,
    this.status = 'new',
    this.notes = '',
    this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'libraryName': libraryName,
        'ownerName': ownerName,
        'phone': phone,
        'email': email,
        'city': city,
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
        'status': status,
        'notes': notes,
      };
}
