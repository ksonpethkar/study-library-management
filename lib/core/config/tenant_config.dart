/// Central white-label tenant configuration.
///
/// For raw copies sold to independent libraries, override these via
/// `--dart-define=...` at build time (no source code edits required), while
/// preserving existing Cozy Corner defaults when no flags are passed.
class TenantConfig {
  static const String appName = String.fromEnvironment(
    'APP_NAME',
    defaultValue: 'The Cozy Corner Study Centre',
  );

  static const String webBaseUrl = String.fromEnvironment(
    'WEB_BASE_URL',
    defaultValue: 'https://study-lib-mgmt-2026.web.app',
  );

  static String get webHost => webBaseUrl
      .replaceFirst(RegExp(r'^https?://'), '')
      .replaceAll(RegExp(r'/$'), '');

  static const String defaultLibraryId = String.fromEnvironment(
    'DEFAULT_LIBRARY_ID',
    defaultValue: 'aPSMq8xSAjuZQh2fTtuY',
  );

  static const String currencySymbol = String.fromEnvironment(
    'CURRENCY_SYMBOL',
    defaultValue: '₹',
  );

  /// When true (used for standalone new-client builds), never falls back to Client #1 branding.
  static const bool cleanWhiteLabel = bool.fromEnvironment(
    'CLEAN_WHITE_LABEL',
    defaultValue: false,
  );

  /// When true (used only on the separate Demo Showcase project), enables 1-click Demo entry.
  static const bool isDemoMode = bool.fromEnvironment(
    'IS_DEMO_MODE',
    defaultValue: false,
  );

  static const String _masterAdminEmailsRaw = String.fromEnvironment(
    'MASTER_ADMIN_EMAILS',
    defaultValue: 'ksonpethkar@gmail.com,thecozycornersc@gmail.com',
  );

  static Set<String> get fallbackMasterAdminEmails => _masterAdminEmailsRaw
      .split(',')
      .map((e) => e.trim().toLowerCase())
      .where((e) => e.isNotEmpty)
      .toSet();

  /// Builds a public & student-safe receipt verification URL (`/app/verify/receipt?...`)
  /// instead of an admin-only `/app/admin/receipts/:id` route.
  static String buildReceiptVerifyUrl({
    required String receiptId,
    String? receiptNumber,
    String? libraryId,
    num? amount,
    String? dateStr,
    String status = 'paid',
  }) {
    final id = receiptId.trim();
    if (id.isEmpty) return '';
    final params = <String, String>{'id': id};
    if (receiptNumber != null && receiptNumber.trim().isNotEmpty) {
      params['rec'] = receiptNumber.trim();
    }
    if (libraryId != null && libraryId.trim().isNotEmpty) {
      params['lib'] = libraryId.trim();
    }
    if (amount != null && amount > 0) {
      params['amt'] = amount.toStringAsFixed(0);
    }
    if (dateStr != null && dateStr.trim().isNotEmpty) {
      params['dt'] = dateStr.trim();
    }
    if (status.trim().isNotEmpty) {
      params['st'] = status.trim();
    }
    final query = Uri(queryParameters: params).query;
    return '$webBaseUrl/app/verify/receipt?$query';
  }
}
