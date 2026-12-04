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

  static const String _masterAdminEmailsRaw = String.fromEnvironment(
    'MASTER_ADMIN_EMAILS',
    defaultValue: 'ksonpethkar@gmail.com,thecozycornersc@gmail.com',
  );

  static Set<String> get fallbackMasterAdminEmails => _masterAdminEmailsRaw
      .split(',')
      .map((e) => e.trim().toLowerCase())
      .where((e) => e.isNotEmpty)
      .toSet();
}
