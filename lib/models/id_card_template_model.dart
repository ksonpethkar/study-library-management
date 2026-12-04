class IdCardTemplateSettings {
  final bool showPhoto;
  final bool showQrCode;
  final bool showSeat;
  final bool showPlan;
  final bool showValidTill;
  final bool showFatherName;
  final bool showEmergencyContact;
  final bool showBloodGroup;
  final bool showAddress;
  final bool showHelpline;
  final bool showRules;
  final bool showBarcode;
  final String customRulesText;
  final String cardTheme; // 'amberClassic', 'royalNavy', 'emeraldAcademic', 'crimsonExecutive', 'darkSlate', 'amethystPurple', 'customBrand'
  final String? customColorHex; // Hex string e.g. '#881337' or '881337'
  final String templateStyle; // 'modernExecutive', 'minimalAcademic', 'classicInstitutional', 'techShield'
  final bool showStamp;
  final bool showSignature;
  final String signatureTitle;
  final String? stampUrl;
  final String? signatureUrl;
  final String backgroundStyle; // 'gradientMesh', 'cleanWhite'

  const IdCardTemplateSettings({
    this.showPhoto = true,
    this.showQrCode = true,
    this.showSeat = true,
    this.showPlan = true,
    this.showValidTill = true,
    this.showFatherName = true,
    this.showEmergencyContact = true,
    this.showBloodGroup = true,
    this.showAddress = true,
    this.showHelpline = true,
    this.showRules = true,
    this.showBarcode = true,
    this.customRulesText = '',
    this.cardTheme = 'royalNavy',
    this.customColorHex,
    this.templateStyle = 'modernExecutive',
    this.showStamp = true,
    this.showSignature = true,
    this.signatureTitle = 'Authorized Signatory',
    this.stampUrl,
    this.signatureUrl,
    this.backgroundStyle = 'gradientMesh',
  });

  static bool _asBool(dynamic value, bool fallback) {
    if (value is bool) return value;
    if (value is String) {
      final lower = value.trim().toLowerCase();
      if (lower == 'true') return true;
      if (lower == 'false') return false;
    }
    return fallback;
  }

  static String _asString(dynamic value, String fallback) {
    if (value is String) return value;
    return fallback;
  }

  static String? _asNullableString(dynamic value) {
    if (value is String && value.isNotEmpty) return value;
    return null;
  }

  factory IdCardTemplateSettings.fromJson(Map<String, dynamic> json) {
    return IdCardTemplateSettings(
      showPhoto: _asBool(json['showPhoto'], true),
      showQrCode: _asBool(json['showQrCode'], true),
      showSeat: _asBool(json['showSeat'], true),
      showPlan: _asBool(json['showPlan'], true),
      showValidTill: _asBool(json['showValidTill'], true),
      showFatherName: _asBool(json['showFatherName'], true),
      showEmergencyContact: _asBool(json['showEmergencyContact'], true),
      showBloodGroup: _asBool(json['showBloodGroup'], true),
      showAddress: _asBool(json['showAddress'], true),
      showHelpline: _asBool(json['showHelpline'], true),
      showRules: _asBool(json['showRules'], true),
      showBarcode: _asBool(json['showBarcode'], true),
      customRulesText: _asString(json['customRulesText'], ''),
      cardTheme: _asString(json['cardTheme'], 'royalNavy'),
      customColorHex: _asNullableString(json['customColorHex']),
      templateStyle: _asString(json['templateStyle'], 'modernExecutive'),
      showStamp: _asBool(json['showStamp'], true),
      showSignature: _asBool(json['showSignature'], true),
      signatureTitle: _asString(json['signatureTitle'], 'Authorized Signatory'),
      stampUrl: _asNullableString(json['stampUrl']),
      signatureUrl: _asNullableString(json['signatureUrl']),
      backgroundStyle: _asString(json['backgroundStyle'], 'gradientMesh'),
    );
  }

  Map<String, dynamic> toJson() => {
        'showPhoto': showPhoto,
        'showQrCode': showQrCode,
        'showSeat': showSeat,
        'showPlan': showPlan,
        'showValidTill': showValidTill,
        'showFatherName': showFatherName,
        'showEmergencyContact': showEmergencyContact,
        'showBloodGroup': showBloodGroup,
        'showAddress': showAddress,
        'showHelpline': showHelpline,
        'showRules': showRules,
        'showBarcode': showBarcode,
        'customRulesText': customRulesText,
        'cardTheme': cardTheme,
        'customColorHex': customColorHex,
        'templateStyle': templateStyle,
        'showStamp': showStamp,
        'showSignature': showSignature,
        'signatureTitle': signatureTitle,
        if (stampUrl != null) 'stampUrl': stampUrl,
        if (signatureUrl != null) 'signatureUrl': signatureUrl,
        'backgroundStyle': backgroundStyle,
      };

  /// Intelligently resolves clean, concise summary rules for the back of the ID card.
  /// Strips raw markdown headers, document titles, numbers, and bullet artifacts.
  /// Falls back to official library smart pass conduct rules if none configured.
  static List<String> resolveSummaryRules({
    String? customRulesText,
    String? libraryRulesText,
    int maxRules = 3,
  }) {
    final candidateText = customRulesText?.trim().isNotEmpty == true
        ? customRulesText!.trim()
        : (libraryRulesText?.trim().isNotEmpty == true ? libraryRulesText!.trim() : '');

    if (candidateText.isNotEmpty) {
      final lines = candidateText
          .split(RegExp(r'\r?\n'))
          .map((line) => line.trim())
          // Filter out markdown headers, divider lines, and section banners
          .where((line) =>
              !line.startsWith('#') &&
              !line.startsWith('=') &&
              !line.startsWith('---') &&
              !line.startsWith('___'))
          // Strip leading bullets, markdown header hashes that had leading spaces, and numbering (e.g. "1.", "1)", "(1)")
          .map((line) => line
              .replaceFirst(RegExp(r'^(?:[#•\-\*▪▫–\s]+|\(?\d+\)?[\.\)\-:\s]+)+'), '')
              .replaceAll('**', '')
              .replaceAll('__', '')
              .trim())
          // Filter out header-like title lines, document titles, or empty lines
          .where((line) {
            if (line.length < 8) return false;
            final lower = line.toLowerCase();
            if (lower.contains('rules & regulations') ||
                lower.contains('rules and regulations') ||
                lower.contains('नियम व अटी') ||
                lower.contains('terms & conditions') ||
                lower.contains('terms and conditions') ||
                lower.contains('code of conduct') ||
                lower.contains('आचारसंहिता') ||
                lower.contains('membership & registration') ||
                lower.contains('सभासदत्व व नोंदणी')) {
              return false;
            }
            return true;
          })
          .take(maxRules)
          .toList();

      if (lines.isNotEmpty) return lines;
    }

    // Official Industry Standard Smart Pass Summary Rules (Leading app baseline)
    return const [
      'Strict pin-drop silence must be observed inside study zones.',
      'Occupy only your officially assigned study desk.',
      'Digital pass must be presented upon staff verification.',
    ];
  }

  IdCardTemplateSettings copyWith({
    bool? showPhoto,
    bool? showQrCode,
    bool? showSeat,
    bool? showPlan,
    bool? showValidTill,
    bool? showFatherName,
    bool? showEmergencyContact,
    bool? showBloodGroup,
    bool? showAddress,
    bool? showHelpline,
    bool? showRules,
    bool? showBarcode,
    String? customRulesText,
    String? cardTheme,
    String? customColorHex,
    bool clearCustomColor = false,
    String? templateStyle,
    bool? showStamp,
    bool? showSignature,
    String? signatureTitle,
    String? stampUrl,
    String? signatureUrl,
    String? backgroundStyle,
  }) {
    return IdCardTemplateSettings(
      showPhoto: showPhoto ?? this.showPhoto,
      showQrCode: showQrCode ?? this.showQrCode,
      showSeat: showSeat ?? this.showSeat,
      showPlan: showPlan ?? this.showPlan,
      showValidTill: showValidTill ?? this.showValidTill,
      showFatherName: showFatherName ?? this.showFatherName,
      showEmergencyContact: showEmergencyContact ?? this.showEmergencyContact,
      showBloodGroup: showBloodGroup ?? this.showBloodGroup,
      showAddress: showAddress ?? this.showAddress,
      showHelpline: showHelpline ?? this.showHelpline,
      showRules: showRules ?? this.showRules,
      showBarcode: showBarcode ?? this.showBarcode,
      customRulesText: customRulesText ?? this.customRulesText,
      cardTheme: cardTheme ?? this.cardTheme,
      customColorHex: clearCustomColor ? null : (customColorHex ?? this.customColorHex),
      templateStyle: templateStyle ?? this.templateStyle,
      showStamp: showStamp ?? this.showStamp,
      showSignature: showSignature ?? this.showSignature,
      signatureTitle: signatureTitle ?? this.signatureTitle,
      stampUrl: stampUrl ?? this.stampUrl,
      signatureUrl: signatureUrl ?? this.signatureUrl,
      backgroundStyle: backgroundStyle ?? this.backgroundStyle,
    );
  }
}
