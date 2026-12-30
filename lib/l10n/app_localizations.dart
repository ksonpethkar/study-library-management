import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_mr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('mr'),
  ];

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select App Language'**
  String get selectLanguage;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your personal display language'**
  String get languageSubtitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navMembership.
  ///
  /// In en, this message translates to:
  /// **'Membership'**
  String get navMembership;

  /// No description provided for @navReceipts.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get navReceipts;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navSeats.
  ///
  /// In en, this message translates to:
  /// **'Seats'**
  String get navSeats;

  /// No description provided for @navStudents.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get navStudents;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// No description provided for @newStudentRegistration.
  ///
  /// In en, this message translates to:
  /// **'New Student Registration'**
  String get newStudentRegistration;

  /// No description provided for @quickControls.
  ///
  /// In en, this message translates to:
  /// **'Quick Control Center'**
  String get quickControls;

  /// No description provided for @instantLock.
  ///
  /// In en, this message translates to:
  /// **'Instant Screen Lock'**
  String get instantLock;

  /// No description provided for @instantLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Immediately shield my pass, seat & details now'**
  String get instantLockSubtitle;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @typographyAndText.
  ///
  /// In en, this message translates to:
  /// **'Typography & Text Size'**
  String get typographyAndText;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @securitySettings.
  ///
  /// In en, this message translates to:
  /// **'Security & PIN Lock'**
  String get securitySettings;

  /// No description provided for @deskAndAccess.
  ///
  /// In en, this message translates to:
  /// **'Desk & Access'**
  String get deskAndAccess;

  /// No description provided for @targetAndFocus.
  ///
  /// In en, this message translates to:
  /// **'Target & Focus'**
  String get targetAndFocus;

  /// No description provided for @assignedDesk.
  ///
  /// In en, this message translates to:
  /// **'Assigned Desk'**
  String get assignedDesk;

  /// No description provided for @upcomingHolidays.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Library Holidays'**
  String get upcomingHolidays;

  /// No description provided for @upcomingHolidaysSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View scheduled maintenance & closures'**
  String get upcomingHolidaysSubtitle;

  /// No description provided for @operatingHours.
  ///
  /// In en, this message translates to:
  /// **'Operating Hours'**
  String get operatingHours;

  /// No description provided for @libraryFacilitiesTour.
  ///
  /// In en, this message translates to:
  /// **'Library Facilities & Rules Tour'**
  String get libraryFacilitiesTour;

  /// No description provided for @libraryFacilitiesTourSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Code of conduct, silence hours & guidelines'**
  String get libraryFacilitiesTourSubtitle;

  /// No description provided for @sendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send Feedback / Suggestion'**
  String get sendFeedback;

  /// No description provided for @sendFeedbackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share your ideas or report a facility issue'**
  String get sendFeedbackSubtitle;

  /// No description provided for @whatsNew.
  ///
  /// In en, this message translates to:
  /// **'What\'s New'**
  String get whatsNew;

  /// No description provided for @whatsNewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore latest student tools & automations'**
  String get whatsNewSubtitle;

  /// No description provided for @checkForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get checkForUpdates;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @termsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Study hall guidelines & membership policy'**
  String get termsSubtitle;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @privacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Data protection & privacy guidelines'**
  String get privacySubtitle;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it ✓'**
  String get gotIt;

  /// No description provided for @myMembership.
  ///
  /// In en, this message translates to:
  /// **'My Membership'**
  String get myMembership;

  /// No description provided for @myReceipts.
  ///
  /// In en, this message translates to:
  /// **'My Receipts'**
  String get myReceipts;

  /// No description provided for @noReceiptsYet.
  ///
  /// In en, this message translates to:
  /// **'No receipts found yet'**
  String get noReceiptsYet;

  /// No description provided for @newStudentRegisterCta.
  ///
  /// In en, this message translates to:
  /// **'New Student? Register Application'**
  String get newStudentRegisterCta;

  /// No description provided for @smartPortalAccess.
  ///
  /// In en, this message translates to:
  /// **'Smart Portal Access'**
  String get smartPortalAccess;

  /// No description provided for @secureInstantSignIn.
  ///
  /// In en, this message translates to:
  /// **'Secure & Instant Sign-In'**
  String get secureInstantSignIn;

  /// No description provided for @byContinuingAgree.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our'**
  String get byContinuingAgree;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @revenueShort.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get revenueShort;

  /// No description provided for @profitAndTrends.
  ///
  /// In en, this message translates to:
  /// **'Profit & Trends'**
  String get profitAndTrends;

  /// No description provided for @plansShort.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get plansShort;

  /// No description provided for @tiersAndPricing.
  ///
  /// In en, this message translates to:
  /// **'Tiers & Pricing'**
  String get tiersAndPricing;

  /// No description provided for @broadcastShort.
  ///
  /// In en, this message translates to:
  /// **'Broadcast'**
  String get broadcastShort;

  /// No description provided for @noticesAndAlerts.
  ///
  /// In en, this message translates to:
  /// **'Notices & Alerts'**
  String get noticesAndAlerts;

  /// No description provided for @backupShort.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backupShort;

  /// No description provided for @databaseBackup.
  ///
  /// In en, this message translates to:
  /// **'Database Backup'**
  String get databaseBackup;

  /// No description provided for @operationsAndManagement.
  ///
  /// In en, this message translates to:
  /// **'OPERATIONS & MANAGEMENT'**
  String get operationsAndManagement;

  /// No description provided for @membershipPlans.
  ///
  /// In en, this message translates to:
  /// **'Membership Plans'**
  String get membershipPlans;

  /// No description provided for @membershipPlansSub.
  ///
  /// In en, this message translates to:
  /// **'Pricing tiers, validity durations & discounts'**
  String get membershipPlansSub;

  /// No description provided for @receiptsAndInvoices.
  ///
  /// In en, this message translates to:
  /// **'Receipts & Invoices'**
  String get receiptsAndInvoices;

  /// No description provided for @receiptsAndInvoicesSub.
  ///
  /// In en, this message translates to:
  /// **'View, download, and share fee receipts'**
  String get receiptsAndInvoicesSub;

  /// No description provided for @revenueAndAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Revenue & Analytics'**
  String get revenueAndAnalytics;

  /// No description provided for @revenueAndAnalyticsSub.
  ///
  /// In en, this message translates to:
  /// **'Track revenue, expenses, net profit & trends'**
  String get revenueAndAnalyticsSub;

  /// No description provided for @announcementsAndNotices.
  ///
  /// In en, this message translates to:
  /// **'Announcements & Notices'**
  String get announcementsAndNotices;

  /// No description provided for @announcementsAndNoticesSub.
  ///
  /// In en, this message translates to:
  /// **'Publish notice board alerts and banners to students'**
  String get announcementsAndNoticesSub;

  /// No description provided for @holidaysAndClosures.
  ///
  /// In en, this message translates to:
  /// **'Holidays & Closures'**
  String get holidaysAndClosures;

  /// No description provided for @holidaysAndClosuresSub.
  ///
  /// In en, this message translates to:
  /// **'Manage library holidays and closed dates'**
  String get holidaysAndClosuresSub;

  /// No description provided for @studentFeedbackComplaints.
  ///
  /// In en, this message translates to:
  /// **'Student Feedback & Complaints'**
  String get studentFeedbackComplaints;

  /// No description provided for @studentFeedbackComplaintsSub.
  ///
  /// In en, this message translates to:
  /// **'Review student suggestions, queries & issues'**
  String get studentFeedbackComplaintsSub;

  /// No description provided for @admissionsAndSeatRequests.
  ///
  /// In en, this message translates to:
  /// **'Admissions & Seat Requests'**
  String get admissionsAndSeatRequests;

  /// No description provided for @admissionsAndSeatRequestsSub.
  ///
  /// In en, this message translates to:
  /// **'Approve or reject new registrations & seat changes'**
  String get admissionsAndSeatRequestsSub;

  /// No description provided for @waitingListQueue.
  ///
  /// In en, this message translates to:
  /// **'Waiting List Queue'**
  String get waitingListQueue;

  /// No description provided for @waitingListQueueSub.
  ///
  /// In en, this message translates to:
  /// **'Track students in line for seats & notify availability'**
  String get waitingListQueueSub;

  /// No description provided for @facilityProfileTemplates.
  ///
  /// In en, this message translates to:
  /// **'FACILITY PROFILE & TEMPLATES'**
  String get facilityProfileTemplates;

  /// No description provided for @libraryProfileFacilities.
  ///
  /// In en, this message translates to:
  /// **'Library Profile & Facilities'**
  String get libraryProfileFacilities;

  /// No description provided for @libraryProfileFacilitiesSub.
  ///
  /// In en, this message translates to:
  /// **'Name, logo, contact, operating hours & amenities'**
  String get libraryProfileFacilitiesSub;

  /// No description provided for @entranceQrPoster.
  ///
  /// In en, this message translates to:
  /// **'Entrance QR Poster & Portal'**
  String get entranceQrPoster;

  /// No description provided for @entranceQrPosterSub.
  ///
  /// In en, this message translates to:
  /// **'Print A4 entrance poster and share live portal link'**
  String get entranceQrPosterSub;

  /// No description provided for @studentIdCardTemplate.
  ///
  /// In en, this message translates to:
  /// **'Student ID Card Template'**
  String get studentIdCardTemplate;

  /// No description provided for @studentIdCardTemplateSub.
  ///
  /// In en, this message translates to:
  /// **'Customize card layout, visible fields & back-side rules'**
  String get studentIdCardTemplateSub;

  /// No description provided for @receiptTemplateBranding.
  ///
  /// In en, this message translates to:
  /// **'Receipt Template & Branding'**
  String get receiptTemplateBranding;

  /// No description provided for @receiptTemplateBrandingSub.
  ///
  /// In en, this message translates to:
  /// **'Customize layout, digital stamp, watermark & terms'**
  String get receiptTemplateBrandingSub;

  /// No description provided for @whatsappTemplateStudio.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp & Message Template Studio'**
  String get whatsappTemplateStudio;

  /// No description provided for @whatsappTemplateStudioSub.
  ///
  /// In en, this message translates to:
  /// **'Personalize welcome, receipt, due and renewal messages'**
  String get whatsappTemplateStudioSub;

  /// No description provided for @admissionFormBuilder.
  ///
  /// In en, this message translates to:
  /// **'Admission Form Builder'**
  String get admissionFormBuilder;

  /// No description provided for @admissionFormBuilderSub.
  ///
  /// In en, this message translates to:
  /// **'Configure required fields and student signup preview'**
  String get admissionFormBuilderSub;

  /// No description provided for @paymentMethodsUpi.
  ///
  /// In en, this message translates to:
  /// **'Payment Methods & UPI'**
  String get paymentMethodsUpi;

  /// No description provided for @paymentMethodsUpiSub.
  ///
  /// In en, this message translates to:
  /// **'Configure UPI QR, bank account details & cash desk'**
  String get paymentMethodsUpiSub;

  /// No description provided for @preferencesAndAutomation.
  ///
  /// In en, this message translates to:
  /// **'PREFERENCES & AUTOMATION'**
  String get preferencesAndAutomation;

  /// No description provided for @communicationsAutomation.
  ///
  /// In en, this message translates to:
  /// **'Communications & Automation'**
  String get communicationsAutomation;

  /// No description provided for @communicationsAutomationSub.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp, SMS channels, auto-alerts & message template studio'**
  String get communicationsAutomationSub;

  /// No description provided for @gracePeriodRenewalBuffer.
  ///
  /// In en, this message translates to:
  /// **'Grace Period & Renewal Buffer'**
  String get gracePeriodRenewalBuffer;

  /// No description provided for @gracePeriodRenewalBufferSub.
  ///
  /// In en, this message translates to:
  /// **'Buffer days allowed before releasing expired seats'**
  String get gracePeriodRenewalBufferSub;

  /// No description provided for @cancellationFreezePolicy.
  ///
  /// In en, this message translates to:
  /// **'Cancellation & Study Freeze Policy'**
  String get cancellationFreezePolicy;

  /// No description provided for @cancellationFreezePolicySub.
  ///
  /// In en, this message translates to:
  /// **'Early exit processing fee, refund policy & 10+ days freeze'**
  String get cancellationFreezePolicySub;

  /// No description provided for @waitingListCapacity.
  ///
  /// In en, this message translates to:
  /// **'Waiting List & Capacity'**
  String get waitingListCapacity;

  /// No description provided for @waitingListCapacitySub.
  ///
  /// In en, this message translates to:
  /// **'Live queue, seat holding window & capacity rules'**
  String get waitingListCapacitySub;

  /// No description provided for @libraryRulesGuidelines.
  ///
  /// In en, this message translates to:
  /// **'Library Rules & Guidelines'**
  String get libraryRulesGuidelines;

  /// No description provided for @libraryRulesGuidelinesSub.
  ///
  /// In en, this message translates to:
  /// **'Code of conduct displayed inside student apps'**
  String get libraryRulesGuidelinesSub;

  /// No description provided for @soundboxCounterAlerts.
  ///
  /// In en, this message translates to:
  /// **'Soundbox Counter Alerts'**
  String get soundboxCounterAlerts;

  /// No description provided for @soundboxCounterAlertsSub.
  ///
  /// In en, this message translates to:
  /// **'Voice announcement & chime on payment'**
  String get soundboxCounterAlertsSub;

  /// No description provided for @securityAndAccessControl.
  ///
  /// In en, this message translates to:
  /// **'SECURITY & ACCESS CONTROL'**
  String get securityAndAccessControl;

  /// No description provided for @appLockBiometrics.
  ///
  /// In en, this message translates to:
  /// **'App Lock & Biometrics'**
  String get appLockBiometrics;

  /// No description provided for @appLockBiometricsSub.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint, PIN, auto-lock & 1-tap instant counter lock'**
  String get appLockBiometricsSub;

  /// No description provided for @instantLockCounterScreen.
  ///
  /// In en, this message translates to:
  /// **'Instant Lock Counter Screen'**
  String get instantLockCounterScreen;

  /// No description provided for @instantLockCounterScreenSub.
  ///
  /// In en, this message translates to:
  /// **'Immediately shield Aadhaar, fees & desk data right now'**
  String get instantLockCounterScreenSub;

  /// No description provided for @staffAndPermissions.
  ///
  /// In en, this message translates to:
  /// **'Staff & Permissions'**
  String get staffAndPermissions;

  /// No description provided for @staffAndPermissionsSub.
  ///
  /// In en, this message translates to:
  /// **'Invite team members and configure role-based access'**
  String get staffAndPermissionsSub;

  /// No description provided for @deviceSessionSecurity.
  ///
  /// In en, this message translates to:
  /// **'Device & Session Security'**
  String get deviceSessionSecurity;

  /// No description provided for @deviceSessionSecuritySub.
  ///
  /// In en, this message translates to:
  /// **'Review active logins, device details & revoke sessions'**
  String get deviceSessionSecuritySub;

  /// No description provided for @dataAndMaintenance.
  ///
  /// In en, this message translates to:
  /// **'DATA & MAINTENANCE'**
  String get dataAndMaintenance;

  /// No description provided for @systemDiagnosticsHealth.
  ///
  /// In en, this message translates to:
  /// **'App Health Check'**
  String get systemDiagnosticsHealth;

  /// No description provided for @systemDiagnosticsHealthSub.
  ///
  /// In en, this message translates to:
  /// **'Check issues, auto-fix data, quota & cache cleanup'**
  String get systemDiagnosticsHealthSub;

  /// No description provided for @databaseBackupRestore.
  ///
  /// In en, this message translates to:
  /// **'Database Backup & Restore'**
  String get databaseBackupRestore;

  /// No description provided for @databaseBackupRestoreSub.
  ///
  /// In en, this message translates to:
  /// **'Safely backup or restore your complete library records'**
  String get databaseBackupRestoreSub;

  /// No description provided for @dataExportReports.
  ///
  /// In en, this message translates to:
  /// **'Data Export & Reports'**
  String get dataExportReports;

  /// No description provided for @dataExportReportsSub.
  ///
  /// In en, this message translates to:
  /// **'Download Excel/CSV reports for students, dues & finances'**
  String get dataExportReportsSub;

  /// No description provided for @auditTrailLog.
  ///
  /// In en, this message translates to:
  /// **'Audit Trail & Activity Log'**
  String get auditTrailLog;

  /// No description provided for @auditTrailLogSub.
  ///
  /// In en, this message translates to:
  /// **'Track staff actions, financial changes & system events'**
  String get auditTrailLogSub;

  /// No description provided for @recycleBinTitle.
  ///
  /// In en, this message translates to:
  /// **'Recycle Bin'**
  String get recycleBinTitle;

  /// No description provided for @recycleBinSub.
  ///
  /// In en, this message translates to:
  /// **'Restore soft-deleted students, payments, plans & sections'**
  String get recycleBinSub;

  /// No description provided for @cozySentinelTitle.
  ///
  /// In en, this message translates to:
  /// **'App Health Check'**
  String get cozySentinelTitle;

  /// No description provided for @cozySentinelSub.
  ///
  /// In en, this message translates to:
  /// **'Check issues, auto-fix data & monitor app health'**
  String get cozySentinelSub;

  /// No description provided for @systemPreferencesAbout.
  ///
  /// In en, this message translates to:
  /// **'SYSTEM PREFERENCES & ABOUT'**
  String get systemPreferencesAbout;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark Theme'**
  String get darkTheme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light Theme'**
  String get lightTheme;

  /// No description provided for @darkThemeEnabled.
  ///
  /// In en, this message translates to:
  /// **'Dark theme enabled'**
  String get darkThemeEnabled;

  /// No description provided for @lightThemeEnabled.
  ///
  /// In en, this message translates to:
  /// **'Light theme enabled'**
  String get lightThemeEnabled;

  /// No description provided for @appVersionBuildInfo.
  ///
  /// In en, this message translates to:
  /// **'App version, build details & system info'**
  String get appVersionBuildInfo;

  /// No description provided for @checkUpdatesSub.
  ///
  /// In en, this message translates to:
  /// **'Check for the latest version and features'**
  String get checkUpdatesSub;

  /// No description provided for @whatsNewViewNotes.
  ///
  /// In en, this message translates to:
  /// **'View recent updates and release notes'**
  String get whatsNewViewNotes;

  /// No description provided for @supportHelpDesk.
  ///
  /// In en, this message translates to:
  /// **'Support & Help Desk'**
  String get supportHelpDesk;

  /// No description provided for @supportHelpDeskSub.
  ///
  /// In en, this message translates to:
  /// **'Contact support via WhatsApp, phone, or email'**
  String get supportHelpDeskSub;

  /// No description provided for @signOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out?'**
  String get signOutConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @openSuffix.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openSuffix;

  /// No description provided for @pendingSuffix.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pendingSuffix;

  /// No description provided for @waitingSuffix.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get waitingSuffix;

  /// No description provided for @shieldScreenImmediately.
  ///
  /// In en, this message translates to:
  /// **'Shield screen immediately'**
  String get shieldScreenImmediately;

  /// No description provided for @switchToLightMode.
  ///
  /// In en, this message translates to:
  /// **'Switch to light mode'**
  String get switchToLightMode;

  /// No description provided for @switchToDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Switch to dark mode'**
  String get switchToDarkMode;

  /// No description provided for @syncLiveData.
  ///
  /// In en, this message translates to:
  /// **'Sync Live Data'**
  String get syncLiveData;

  /// No description provided for @refreshCloudData.
  ///
  /// In en, this message translates to:
  /// **'Refresh cloud data'**
  String get refreshCloudData;

  /// No description provided for @typography.
  ///
  /// In en, this message translates to:
  /// **'Typography'**
  String get typography;

  /// No description provided for @textSizeFontStyles.
  ///
  /// In en, this message translates to:
  /// **'Text size & font styles'**
  String get textSizeFontStyles;

  /// No description provided for @globalSearch.
  ///
  /// In en, this message translates to:
  /// **'Global Search'**
  String get globalSearch;

  /// No description provided for @searchStudentsSeats.
  ///
  /// In en, this message translates to:
  /// **'Search students & seats'**
  String get searchStudentsSeats;

  /// No description provided for @digitalIdCard.
  ///
  /// In en, this message translates to:
  /// **'Digital ID Card'**
  String get digitalIdCard;

  /// No description provided for @viewYourPass.
  ///
  /// In en, this message translates to:
  /// **'View your pass'**
  String get viewYourPass;

  /// No description provided for @securityPin.
  ///
  /// In en, this message translates to:
  /// **'Security & PIN'**
  String get securityPin;

  /// No description provided for @autoLockAndPin.
  ///
  /// In en, this message translates to:
  /// **'Auto-lock & PIN'**
  String get autoLockAndPin;

  /// No description provided for @personalPrivacyShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Student Privacy & Screen Shortcuts'**
  String get personalPrivacyShortcuts;

  /// No description provided for @frontDeskSecurityShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Front-Desk & Terminal Security Shortcuts'**
  String get frontDeskSecurityShortcuts;

  /// No description provided for @syncingLatestData.
  ///
  /// In en, this message translates to:
  /// **'Synchronizing latest library & profile data...'**
  String get syncingLatestData;

  /// No description provided for @signOutAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign Out Account'**
  String get signOutAccount;

  /// No description provided for @recentStudents.
  ///
  /// In en, this message translates to:
  /// **'Recent Students'**
  String get recentStudents;

  /// No description provided for @noStudentsYet.
  ///
  /// In en, this message translates to:
  /// **'No students yet'**
  String get noStudentsYet;

  /// No description provided for @addFirstStudentHint.
  ///
  /// In en, this message translates to:
  /// **'Add your first student to get started'**
  String get addFirstStudentHint;

  /// No description provided for @addStudent.
  ///
  /// In en, this message translates to:
  /// **'Add Student'**
  String get addStudent;

  /// No description provided for @addSection.
  ///
  /// In en, this message translates to:
  /// **'Add Section'**
  String get addSection;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get deselectAll;

  /// No description provided for @bulkActions.
  ///
  /// In en, this message translates to:
  /// **'Bulk Actions'**
  String get bulkActions;

  /// No description provided for @noMatchingStudents.
  ///
  /// In en, this message translates to:
  /// **'No matching students'**
  String get noMatchingStudents;

  /// No description provided for @tryChangingSearchFilter.
  ///
  /// In en, this message translates to:
  /// **'Try changing your search or filter'**
  String get tryChangingSearchFilter;

  /// No description provided for @showAllStudents.
  ///
  /// In en, this message translates to:
  /// **'Show All Students'**
  String get showAllStudents;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back,'**
  String get welcomeBack;

  /// No description provided for @retryConnection.
  ///
  /// In en, this message translates to:
  /// **'Retry Connection'**
  String get retryConnection;

  /// No description provided for @accountBlocked.
  ///
  /// In en, this message translates to:
  /// **'Account Blocked'**
  String get accountBlocked;

  /// No description provided for @requestPending.
  ///
  /// In en, this message translates to:
  /// **'Request Pending'**
  String get requestPending;

  /// No description provided for @seatRequestWaitingApproval.
  ///
  /// In en, this message translates to:
  /// **'Your seat request is waiting for admin approval.'**
  String get seatRequestWaitingApproval;

  /// No description provided for @registerForSeat.
  ///
  /// In en, this message translates to:
  /// **'Register for Seat'**
  String get registerForSeat;

  /// No description provided for @studyAccess.
  ///
  /// In en, this message translates to:
  /// **'Study Access'**
  String get studyAccess;

  /// No description provided for @environmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get environmentLabel;

  /// No description provided for @paymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get paymentHistory;

  /// No description provided for @viewAllReceipts.
  ///
  /// In en, this message translates to:
  /// **'View All Receipts'**
  String get viewAllReceipts;

  /// No description provided for @payViaUpi.
  ///
  /// In en, this message translates to:
  /// **'Pay via UPI'**
  String get payViaUpi;

  /// No description provided for @payOutstandingDue.
  ///
  /// In en, this message translates to:
  /// **'Pay Outstanding Due'**
  String get payOutstandingDue;

  /// No description provided for @copyUpiId.
  ///
  /// In en, this message translates to:
  /// **'Copy UPI ID'**
  String get copyUpiId;

  /// No description provided for @upiIdCopied.
  ///
  /// In en, this message translates to:
  /// **'UPI ID copied to clipboard'**
  String get upiIdCopied;

  /// No description provided for @cashLabel.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cashLabel;

  /// No description provided for @upiOnlineLabel.
  ///
  /// In en, this message translates to:
  /// **'UPI / Online'**
  String get upiOnlineLabel;

  /// No description provided for @activePassesLabel.
  ///
  /// In en, this message translates to:
  /// **'Active Passes'**
  String get activePassesLabel;

  /// No description provided for @paidBadge.
  ///
  /// In en, this message translates to:
  /// **'PAID'**
  String get paidBadge;

  /// No description provided for @planServiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan / Service:'**
  String get planServiceLabel;

  /// No description provided for @paymentModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment Mode:'**
  String get paymentModeLabel;

  /// No description provided for @validityPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Validity Period:'**
  String get validityPeriodLabel;

  /// No description provided for @totalPlanFeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Plan Fee:'**
  String get totalPlanFeeLabel;

  /// No description provided for @paymentStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment Status:'**
  String get paymentStatusLabel;

  /// No description provided for @actionableItemsSuffix.
  ///
  /// In en, this message translates to:
  /// **'actionable items'**
  String get actionableItemsSuffix;

  /// No description provided for @myDigitalIdCard.
  ///
  /// In en, this message translates to:
  /// **'My Digital ID Card'**
  String get myDigitalIdCard;

  /// No description provided for @renewMembership.
  ///
  /// In en, this message translates to:
  /// **'Renew Membership'**
  String get renewMembership;

  /// No description provided for @noticeBoardCirculars.
  ///
  /// In en, this message translates to:
  /// **'Notice Board & Circulars'**
  String get noticeBoardCirculars;

  /// No description provided for @feedbackSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Feedback & Suggestions'**
  String get feedbackSuggestions;

  /// No description provided for @seatMapDeskChange.
  ///
  /// In en, this message translates to:
  /// **'Seat Map & Desk Change'**
  String get seatMapDeskChange;

  /// No description provided for @noFeedbackHistory.
  ///
  /// In en, this message translates to:
  /// **'No Feedback History Found'**
  String get noFeedbackHistory;

  /// No description provided for @giveFeedbackNow.
  ///
  /// In en, this message translates to:
  /// **'Give Feedback Now'**
  String get giveFeedbackNow;

  /// No description provided for @cancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel Request'**
  String get cancelRequest;

  /// No description provided for @callReception.
  ///
  /// In en, this message translates to:
  /// **'Call Reception'**
  String get callReception;

  /// No description provided for @shareReceipt.
  ///
  /// In en, this message translates to:
  /// **'Share Receipt'**
  String get shareReceipt;

  /// No description provided for @upiQrLabel.
  ///
  /// In en, this message translates to:
  /// **'UPI / QR'**
  String get upiQrLabel;

  /// No description provided for @bankTransferLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer'**
  String get bankTransferLabel;

  /// No description provided for @payCashAtReception.
  ///
  /// In en, this message translates to:
  /// **'Pay Cash at Reception'**
  String get payCashAtReception;

  /// No description provided for @submittingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Submitting...'**
  String get submittingEllipsis;

  /// No description provided for @uploadPaymentSlip.
  ///
  /// In en, this message translates to:
  /// **'Upload Payment Screenshot / Slip'**
  String get uploadPaymentSlip;

  /// No description provided for @viewAllCirculars.
  ///
  /// In en, this message translates to:
  /// **'View All Circulars'**
  String get viewAllCirculars;

  /// No description provided for @holidayPolicyRules.
  ///
  /// In en, this message translates to:
  /// **'Holiday Policy & Rules'**
  String get holidayPolicyRules;

  /// No description provided for @revenueDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Revenue Dashboard'**
  String get revenueDashboardTitle;

  /// No description provided for @revenueNetProfitTitle.
  ///
  /// In en, this message translates to:
  /// **'Revenue & Net Profit'**
  String get revenueNetProfitTitle;

  /// No description provided for @noTransactionsYet.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get noTransactionsYet;

  /// No description provided for @requestsHubTitle.
  ///
  /// In en, this message translates to:
  /// **'Requests & Admissions'**
  String get requestsHubTitle;

  /// No description provided for @approvedLabel.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approvedLabel;

  /// No description provided for @rejectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejectedLabel;

  /// No description provided for @clearFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Clear Filter'**
  String get clearFilterLabel;

  /// No description provided for @rejectRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject Request'**
  String get rejectRequestTitle;

  /// No description provided for @announcementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get announcementsTitle;

  /// No description provided for @noAnnouncementsYet.
  ///
  /// In en, this message translates to:
  /// **'No announcements yet'**
  String get noAnnouncementsYet;

  /// No description provided for @deleteAnnouncementTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Announcement'**
  String get deleteAnnouncementTitle;

  /// No description provided for @deleteHolidayTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Holiday'**
  String get deleteHolidayTitle;

  /// No description provided for @extendActivePlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Extend Active Plans'**
  String get extendActivePlansTitle;

  /// No description provided for @deleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteLabel;

  /// No description provided for @editLabel.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editLabel;

  /// No description provided for @viewSharePdf.
  ///
  /// In en, this message translates to:
  /// **'View / Share PDF'**
  String get viewSharePdf;

  /// No description provided for @voidReceiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Void Receipt'**
  String get voidReceiptTitle;

  /// No description provided for @deleteReceiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Receipt'**
  String get deleteReceiptTitle;

  /// No description provided for @libraryProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Library Profile'**
  String get libraryProfileTitle;

  /// No description provided for @paymentBillingSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment & Billing Settings'**
  String get paymentBillingSettingsTitle;

  /// No description provided for @formFieldsTitle.
  ///
  /// In en, this message translates to:
  /// **'Form Fields'**
  String get formFieldsTitle;

  /// No description provided for @customizeIdCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Customize ID Card'**
  String get customizeIdCardTitle;

  /// No description provided for @receiptTemplateTitle.
  ///
  /// In en, this message translates to:
  /// **'Receipt Template'**
  String get receiptTemplateTitle;

  /// No description provided for @backupRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get backupRestoreTitle;

  /// No description provided for @exportDataReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Data & Reports'**
  String get exportDataReportsTitle;

  /// No description provided for @staffAdminAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff & Admin Access'**
  String get staffAdminAccessTitle;

  /// No description provided for @shareLibraryQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Share Library QR'**
  String get shareLibraryQrTitle;

  /// No description provided for @globalSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by student, desk #, phone, receipt...'**
  String get globalSearchHint;

  /// No description provided for @adminConsoleLocked.
  ///
  /// In en, this message translates to:
  /// **'Admin Console Locked'**
  String get adminConsoleLocked;

  /// No description provided for @studentPassLocked.
  ///
  /// In en, this message translates to:
  /// **'Student Pass Locked'**
  String get studentPassLocked;

  /// No description provided for @masterPinRequiredSub.
  ///
  /// In en, this message translates to:
  /// **'Master PIN required for library administration'**
  String get masterPinRequiredSub;

  /// No description provided for @signOutSwitchAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign Out / Switch Account'**
  String get signOutSwitchAccount;

  /// No description provided for @verifyingWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Verifying with Google...'**
  String get verifyingWithGoogle;

  /// No description provided for @forgotMasterPinGoogle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Master PIN? Verify via Google'**
  String get forgotMasterPinGoogle;

  /// No description provided for @forgotPinGoogle.
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN? Verify via Google'**
  String get forgotPinGoogle;

  /// No description provided for @askReceptionResetPin.
  ///
  /// In en, this message translates to:
  /// **'Or Ask Reception / Admin to Reset'**
  String get askReceptionResetPin;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @facilityOccupancyRadar.
  ///
  /// In en, this message translates to:
  /// **'Facility Occupancy Radar'**
  String get facilityOccupancyRadar;

  /// No description provided for @occupiedLabel.
  ///
  /// In en, this message translates to:
  /// **'Occupied'**
  String get occupiedLabel;

  /// No description provided for @availableLabel.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get availableLabel;

  /// No description provided for @activeStudentsLabel.
  ///
  /// In en, this message translates to:
  /// **'Active Students'**
  String get activeStudentsLabel;

  /// No description provided for @interactiveFloorPlan.
  ///
  /// In en, this message translates to:
  /// **'Interactive Floor Plan & Seat Sections'**
  String get interactiveFloorPlan;

  /// No description provided for @financialPulse.
  ///
  /// In en, this message translates to:
  /// **'Financial Pulse'**
  String get financialPulse;

  /// No description provided for @analyticsLabel.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analyticsLabel;

  /// No description provided for @netFacilityProfit.
  ///
  /// In en, this message translates to:
  /// **'NET FACILITY PROFIT'**
  String get netFacilityProfit;

  /// No description provided for @pendingFeeDuesLabel.
  ///
  /// In en, this message translates to:
  /// **'Pending Fee Dues'**
  String get pendingFeeDuesLabel;

  /// No description provided for @allFeesSettled.
  ///
  /// In en, this message translates to:
  /// **'All Fees 100% Settled • Zero Unpaid Dues Across Facility'**
  String get allFeesSettled;

  /// No description provided for @operationalActionDock.
  ///
  /// In en, this message translates to:
  /// **'Operational Action Dock'**
  String get operationalActionDock;

  /// No description provided for @collectFee.
  ///
  /// In en, this message translates to:
  /// **'Collect Fee'**
  String get collectFee;

  /// No description provided for @seatRadar.
  ///
  /// In en, this message translates to:
  /// **'Seat Radar'**
  String get seatRadar;

  /// No description provided for @announceLabel.
  ///
  /// In en, this message translates to:
  /// **'Announce'**
  String get announceLabel;

  /// No description provided for @scanQrPass.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Pass'**
  String get scanQrPass;

  /// No description provided for @shareQrPoster.
  ///
  /// In en, this message translates to:
  /// **'Share QR Poster'**
  String get shareQrPoster;

  /// No description provided for @last6Months.
  ///
  /// In en, this message translates to:
  /// **'Last 6 months'**
  String get last6Months;

  /// No description provided for @netProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'Net Profit'**
  String get netProfitLabel;

  /// No description provided for @expensesLabel.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expensesLabel;

  /// No description provided for @activePassBadge.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE PASS'**
  String get activePassBadge;

  /// No description provided for @inactivePassBadge.
  ///
  /// In en, this message translates to:
  /// **'INACTIVE PASS'**
  String get inactivePassBadge;

  /// No description provided for @oneDayRemaining.
  ///
  /// In en, this message translates to:
  /// **'1 Day Remaining'**
  String get oneDayRemaining;

  /// No description provided for @tapCardToFlip.
  ///
  /// In en, this message translates to:
  /// **'Tap card to flip for Barcode & Emergency Contacts 🔄'**
  String get tapCardToFlip;

  /// No description provided for @tapCardToFlipBack.
  ///
  /// In en, this message translates to:
  /// **'Tap card to flip back 🔄'**
  String get tapCardToFlipBack;

  /// No description provided for @todaysTargetSubject.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Target Subject'**
  String get todaysTargetSubject;

  /// No description provided for @saveLabel.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveLabel;

  /// No description provided for @updateLabel.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateLabel;

  /// No description provided for @studentSmartAccessCard.
  ///
  /// In en, this message translates to:
  /// **'STUDENT SMART ACCESS CARD'**
  String get studentSmartAccessCard;

  /// No description provided for @allocatedBadge.
  ///
  /// In en, this message translates to:
  /// **'ALLOCATED'**
  String get allocatedBadge;

  /// No description provided for @changeDeskLabel.
  ///
  /// In en, this message translates to:
  /// **'Change Desk'**
  String get changeDeskLabel;

  /// No description provided for @noSeatAssignedLabel.
  ///
  /// In en, this message translates to:
  /// **'No Seat Assigned'**
  String get noSeatAssignedLabel;

  /// No description provided for @readingHallHours.
  ///
  /// In en, this message translates to:
  /// **'Reading Hall Hours'**
  String get readingHallHours;

  /// No description provided for @quickServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Services'**
  String get quickServicesTitle;

  /// No description provided for @idPassLabel.
  ///
  /// In en, this message translates to:
  /// **'ID Pass'**
  String get idPassLabel;

  /// No description provided for @renewLabel.
  ///
  /// In en, this message translates to:
  /// **'Renew'**
  String get renewLabel;

  /// No description provided for @historyLabel.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyLabel;

  /// No description provided for @seatMapLabel.
  ///
  /// In en, this message translates to:
  /// **'Seat Map'**
  String get seatMapLabel;

  /// No description provided for @bookSeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Book Seat'**
  String get bookSeatLabel;

  /// No description provided for @rulesLabel.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get rulesLabel;

  /// No description provided for @supportLabel.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportLabel;

  /// No description provided for @quietDeskAssistance.
  ///
  /// In en, this message translates to:
  /// **'Quiet Desk Assistance'**
  String get quietDeskAssistance;

  /// No description provided for @quietDeskAssistanceSub.
  ///
  /// In en, this message translates to:
  /// **'1-Tap silent alert to Reception — Noise, Wi-Fi, Water or Desk help'**
  String get quietDeskAssistanceSub;

  /// No description provided for @facilitiesAndRules.
  ///
  /// In en, this message translates to:
  /// **'Facilities & Rules'**
  String get facilitiesAndRules;

  /// No description provided for @feedbackAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Feedback & Support'**
  String get feedbackAndSupport;

  /// No description provided for @needHelpContactAdmin.
  ///
  /// In en, this message translates to:
  /// **'Need Help? Contact Admin'**
  String get needHelpContactAdmin;

  /// No description provided for @copyLabel.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyLabel;

  /// No description provided for @tapToCopyPassword.
  ///
  /// In en, this message translates to:
  /// **'Tap card to copy password:'**
  String get tapToCopyPassword;

  /// No description provided for @seatHeldBadge.
  ///
  /// In en, this message translates to:
  /// **'Seat Held'**
  String get seatHeldBadge;

  /// No description provided for @oneTapRenewBtn.
  ///
  /// In en, this message translates to:
  /// **'1-Tap Renew'**
  String get oneTapRenewBtn;

  /// No description provided for @verifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'VERIFIED'**
  String get verifiedBadge;

  /// No description provided for @validTillPrefix.
  ///
  /// In en, this message translates to:
  /// **'VALID TILL'**
  String get validTillPrefix;

  /// No description provided for @feeSettledLabel.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get feeSettledLabel;

  /// No description provided for @daysRemainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Days Remaining'**
  String get daysRemainingLabel;

  /// No description provided for @checkForUpdatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get checkForUpdatesTitle;

  /// No description provided for @totalInvestmentLabel.
  ///
  /// In en, this message translates to:
  /// **'TOTAL INVESTMENT'**
  String get totalInvestmentLabel;

  /// No description provided for @allSettledZeroDues.
  ///
  /// In en, this message translates to:
  /// **'100% Settled • 0 Pending Dues'**
  String get allSettledZeroDues;

  /// No description provided for @noReceiptsFound.
  ///
  /// In en, this message translates to:
  /// **'No Receipts Found'**
  String get noReceiptsFound;

  /// No description provided for @noActiveMembershipFound.
  ///
  /// In en, this message translates to:
  /// **'No Active Membership Found'**
  String get noActiveMembershipFound;

  /// No description provided for @auditSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search student, phone, receipt, desk, or staff...'**
  String get auditSearchHint;

  /// No description provided for @auditFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All Events'**
  String get auditFilterAll;

  /// No description provided for @auditFilterStudents.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get auditFilterStudents;

  /// No description provided for @auditFilterFees.
  ///
  /// In en, this message translates to:
  /// **'Receipts & Fees'**
  String get auditFilterFees;

  /// No description provided for @auditFilterSeats.
  ///
  /// In en, this message translates to:
  /// **'Seats & Layout'**
  String get auditFilterSeats;

  /// No description provided for @auditFilterRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get auditFilterRequests;

  /// No description provided for @auditFilterStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff & Security'**
  String get auditFilterStaff;

  /// No description provided for @auditFilterSystem.
  ///
  /// In en, this message translates to:
  /// **'System & Backup'**
  String get auditFilterSystem;

  /// No description provided for @auditDateToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get auditDateToday;

  /// No description provided for @auditDate7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 Days'**
  String get auditDate7Days;

  /// No description provided for @auditDateMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get auditDateMonth;

  /// No description provided for @auditDateAll.
  ///
  /// In en, this message translates to:
  /// **'All Dates'**
  String get auditDateAll;

  /// No description provided for @auditPerformedBy.
  ///
  /// In en, this message translates to:
  /// **'Performed By'**
  String get auditPerformedBy;

  /// No description provided for @auditCategory.
  ///
  /// In en, this message translates to:
  /// **'Entity Category'**
  String get auditCategory;

  /// No description provided for @auditRecordId.
  ///
  /// In en, this message translates to:
  /// **'Entity Record ID'**
  String get auditRecordId;

  /// No description provided for @auditPlatform.
  ///
  /// In en, this message translates to:
  /// **'Device / Platform'**
  String get auditPlatform;

  /// No description provided for @auditReason.
  ///
  /// In en, this message translates to:
  /// **'Reason / Note'**
  String get auditReason;

  /// No description provided for @auditChangesDiff.
  ///
  /// In en, this message translates to:
  /// **'Changes (Before → After)'**
  String get auditChangesDiff;

  /// No description provided for @auditBeforeLabel.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get auditBeforeLabel;

  /// No description provided for @auditAfterLabel.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get auditAfterLabel;

  /// No description provided for @auditDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Operation Summary & Details'**
  String get auditDetailsTitle;

  /// No description provided for @auditOpenStudent.
  ///
  /// In en, this message translates to:
  /// **'Open Student Profile'**
  String get auditOpenStudent;

  /// No description provided for @auditExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get auditExportCsv;

  /// No description provided for @auditLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load older logs'**
  String get auditLoadMore;

  /// No description provided for @auditNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No audit records found'**
  String get auditNoRecords;

  /// No description provided for @auditNoRecordsSub.
  ///
  /// In en, this message translates to:
  /// **'All administrative actions, fee receipts, expenses, and seat changes appear here in real-time.'**
  String get auditNoRecordsSub;

  /// No description provided for @studentDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Student Details'**
  String get studentDetailsTitle;

  /// No description provided for @overviewProfileTab.
  ///
  /// In en, this message translates to:
  /// **'Overview & Profile'**
  String get overviewProfileTab;

  /// No description provided for @paymentsDuesTab.
  ///
  /// In en, this message translates to:
  /// **'Payments & Dues'**
  String get paymentsDuesTab;

  /// No description provided for @documentsKycTab.
  ///
  /// In en, this message translates to:
  /// **'Documents & KYC'**
  String get documentsKycTab;

  /// No description provided for @activityPinTab.
  ///
  /// In en, this message translates to:
  /// **'Activity & PIN'**
  String get activityPinTab;

  /// No description provided for @renewMembershipBtn.
  ///
  /// In en, this message translates to:
  /// **'Renew Membership'**
  String get renewMembershipBtn;

  /// No description provided for @assignPlanBtn.
  ///
  /// In en, this message translates to:
  /// **'Assign Plan'**
  String get assignPlanBtn;

  /// No description provided for @recordFeeBtn.
  ///
  /// In en, this message translates to:
  /// **'Record Fee'**
  String get recordFeeBtn;

  /// No description provided for @assignDeskBtn.
  ///
  /// In en, this message translates to:
  /// **'Assign Desk'**
  String get assignDeskBtn;

  /// No description provided for @changeDeskBtn.
  ///
  /// In en, this message translates to:
  /// **'Change Desk'**
  String get changeDeskBtn;

  /// No description provided for @recordPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Record Fee Payment'**
  String get recordPaymentTitle;

  /// No description provided for @registrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Student Registration'**
  String get registrationTitle;

  /// No description provided for @chooseSeatTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Desk'**
  String get chooseSeatTitle;

  /// No description provided for @choosePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Membership Plan'**
  String get choosePlanTitle;

  /// No description provided for @reviewSubmitTitle.
  ///
  /// In en, this message translates to:
  /// **'Review & Submit'**
  String get reviewSubmitTitle;

  /// No description provided for @financeHubTitle.
  ///
  /// In en, this message translates to:
  /// **'Finance, Expenses & Reports'**
  String get financeHubTitle;

  /// No description provided for @revenueTab.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get revenueTab;

  /// No description provided for @expensesTab.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expensesTab;

  /// No description provided for @reportsTab.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTab;

  /// No description provided for @noExpensePermission.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to view expenses.'**
  String get noExpensePermission;

  /// No description provided for @noExportPermission.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to export reports.'**
  String get noExportPermission;

  /// No description provided for @expensesScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Operating Expenses & Net Profit'**
  String get expensesScreenTitle;

  /// No description provided for @deleteExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Expense?'**
  String get deleteExpenseTitle;

  /// No description provided for @expenseDeletedMsg.
  ///
  /// In en, this message translates to:
  /// **'Expense deleted'**
  String get expenseDeletedMsg;

  /// No description provided for @netProfitEngineLabel.
  ///
  /// In en, this message translates to:
  /// **'NET PROFIT ENGINE'**
  String get netProfitEngineLabel;

  /// No description provided for @totalCreditedLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Credited (CR)'**
  String get totalCreditedLabel;

  /// No description provided for @moveUpTooltip.
  ///
  /// In en, this message translates to:
  /// **'Move Up'**
  String get moveUpTooltip;

  /// No description provided for @moveDownTooltip.
  ///
  /// In en, this message translates to:
  /// **'Move Down'**
  String get moveDownTooltip;

  /// No description provided for @backTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backTooltip;

  /// No description provided for @addPlan.
  ///
  /// In en, this message translates to:
  /// **'Add Plan'**
  String get addPlan;

  /// No description provided for @editPlan.
  ///
  /// In en, this message translates to:
  /// **'Edit Plan'**
  String get editPlan;

  /// No description provided for @generateReceiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Generate Receipt'**
  String get generateReceiptTitle;

  /// No description provided for @editPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Payment'**
  String get editPaymentTitle;

  /// No description provided for @qrScannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan Student Pass'**
  String get qrScannerTitle;

  /// No description provided for @feedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Feedback & Support'**
  String get feedbackTitle;

  /// No description provided for @livePricingBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Live Pricing Breakdown'**
  String get livePricingBreakdown;

  /// No description provided for @requireSecurityDeposit.
  ///
  /// In en, this message translates to:
  /// **'Require Security Deposit'**
  String get requireSecurityDeposit;

  /// No description provided for @activeStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeStatusLabel;

  /// No description provided for @editSection.
  ///
  /// In en, this message translates to:
  /// **'Edit Section'**
  String get editSection;

  /// No description provided for @gracePeriodSettings.
  ///
  /// In en, this message translates to:
  /// **'Grace Period Settings'**
  String get gracePeriodSettings;

  /// No description provided for @authorizedAdminEmails.
  ///
  /// In en, this message translates to:
  /// **'Authorized Admin Emails'**
  String get authorizedAdminEmails;

  /// No description provided for @revokeAdminAuthTitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke Admin Authorization?'**
  String get revokeAdminAuthTitle;

  /// No description provided for @maintenanceCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Execution Complete'**
  String get maintenanceCompleteTitle;

  /// No description provided for @addStudentTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Student'**
  String get addStudentTitle;

  /// No description provided for @editStudentTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Student'**
  String get editStudentTitle;

  /// No description provided for @bulkStudentImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Bulk Student Import'**
  String get bulkStudentImportTitle;

  /// No description provided for @requestDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Request Details'**
  String get requestDetailsTitle;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccountTitle;

  /// No description provided for @messageTemplatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Message Templates'**
  String get messageTemplatesTitle;

  /// No description provided for @rulesRegulationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Rules & Regulations'**
  String get rulesRegulationsTitle;

  /// No description provided for @digitalIdCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Digital Student ID Card'**
  String get digitalIdCardTitle;

  /// No description provided for @previewLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get previewLabel;

  /// No description provided for @accessDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Access Denied'**
  String get accessDeniedTitle;

  /// No description provided for @setupWizardTitle.
  ///
  /// In en, this message translates to:
  /// **'Library Setup Wizard'**
  String get setupWizardTitle;

  /// No description provided for @receiptPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Receipt Preview'**
  String get receiptPreviewTitle;

  /// No description provided for @receiptVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Receipt Verification'**
  String get receiptVerificationTitle;

  /// No description provided for @step1ScanIdTitle.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 6: Scan Government ID'**
  String get step1ScanIdTitle;

  /// No description provided for @cannotDeleteSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Cannot Delete Section'**
  String get cannotDeleteSectionTitle;

  /// No description provided for @allAutomationsLabel.
  ///
  /// In en, this message translates to:
  /// **'All Automations'**
  String get allAutomationsLabel;

  /// No description provided for @policiesRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Library Policies & Rules'**
  String get policiesRulesTitle;

  /// No description provided for @securityWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Security Warning'**
  String get securityWarningTitle;

  /// No description provided for @startLibraryDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Start Your Library in 2 Mins'**
  String get startLibraryDemoTitle;

  /// No description provided for @studentHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Student History'**
  String get studentHistoryTitle;

  /// No description provided for @profilePhotoStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile Photo'**
  String get profilePhotoStepTitle;

  /// No description provided for @takePhotoWithCamera.
  ///
  /// In en, this message translates to:
  /// **'Take Photo with Camera'**
  String get takePhotoWithCamera;

  /// No description provided for @consentAgreeTerms.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the Terms of Service and Privacy Policy'**
  String get consentAgreeTerms;

  /// No description provided for @liveSeatSyncLabel.
  ///
  /// In en, this message translates to:
  /// **'Live seat availability synced in real time'**
  String get liveSeatSyncLabel;

  /// No description provided for @aboutPrefix.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutPrefix;

  /// No description provided for @rateAndReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate & Review LibSpace'**
  String get rateAndReviewTitle;

  /// No description provided for @rateAndReviewSub.
  ///
  /// In en, this message translates to:
  /// **'Share feedback on features & dedicated support'**
  String get rateAndReviewSub;

  /// No description provided for @setPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Personal 4-Digit PIN'**
  String get setPinTitle;

  /// No description provided for @changePinTitle.
  ///
  /// In en, this message translates to:
  /// **'Change 4-Digit PIN'**
  String get changePinTitle;

  /// No description provided for @setAdminPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Admin Master PIN'**
  String get setAdminPinTitle;

  /// No description provided for @changeAdminPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Master PIN'**
  String get changeAdminPinTitle;

  /// No description provided for @addExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Record Operating Expense'**
  String get addExpenseTitle;

  /// No description provided for @editExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Expense'**
  String get editExpenseTitle;

  /// No description provided for @expenseUpdatedMsg.
  ///
  /// In en, this message translates to:
  /// **'Expense updated'**
  String get expenseUpdatedMsg;

  /// No description provided for @expenseRecordedMsg.
  ///
  /// In en, this message translates to:
  /// **'Expense recorded successfully'**
  String get expenseRecordedMsg;

  /// No description provided for @searchSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Search settings, policies, backup, expenses, staff…'**
  String get searchSettingsHint;

  /// No description provided for @financeExpensesReports.
  ///
  /// In en, this message translates to:
  /// **'Finance, Expenses & Reports'**
  String get financeExpensesReports;

  /// No description provided for @chipExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get chipExpenses;

  /// No description provided for @chipExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get chipExport;

  /// No description provided for @scanStudentQrPass.
  ///
  /// In en, this message translates to:
  /// **'Scan Student QR Pass'**
  String get scanStudentQrPass;

  /// No description provided for @scanStudentQrPassSub.
  ///
  /// In en, this message translates to:
  /// **'Verify digital student pass & desk allocation at counter'**
  String get scanStudentQrPassSub;

  /// No description provided for @addNewBranch.
  ///
  /// In en, this message translates to:
  /// **'Add New Branch'**
  String get addNewBranch;

  /// No description provided for @addNewBranchSub.
  ///
  /// In en, this message translates to:
  /// **'Create another study centre branch & switch to it'**
  String get addNewBranchSub;

  /// No description provided for @manageRemoveBranch.
  ///
  /// In en, this message translates to:
  /// **'Manage / Remove Branch'**
  String get manageRemoveBranch;

  /// No description provided for @manageRemoveBranchSub.
  ///
  /// In en, this message translates to:
  /// **'Switch, archive, or delete secondary branches'**
  String get manageRemoveBranchSub;

  /// No description provided for @chipTemplates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get chipTemplates;

  /// No description provided for @libraryPoliciesRules.
  ///
  /// In en, this message translates to:
  /// **'Library Policies & Rules'**
  String get libraryPoliciesRules;

  /// No description provided for @libraryPoliciesRulesSub.
  ///
  /// In en, this message translates to:
  /// **'Grace period, freeze & exit policy, and student conduct rules'**
  String get libraryPoliciesRulesSub;

  /// No description provided for @chipFreeze.
  ///
  /// In en, this message translates to:
  /// **'Freeze'**
  String get chipFreeze;

  /// No description provided for @chipRules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get chipRules;

  /// No description provided for @chipLockNow.
  ///
  /// In en, this message translates to:
  /// **'Lock Now'**
  String get chipLockNow;

  /// No description provided for @moduleFeatureToggles.
  ///
  /// In en, this message translates to:
  /// **'Module & Feature Toggles'**
  String get moduleFeatureToggles;

  /// No description provided for @moduleFeatureTogglesSub.
  ///
  /// In en, this message translates to:
  /// **'Enable or hide modules for this library (Revenue, QR, Waitlist, Import)'**
  String get moduleFeatureTogglesSub;

  /// No description provided for @bulkImportStudentsCsv.
  ///
  /// In en, this message translates to:
  /// **'Bulk Import Students (CSV)'**
  String get bulkImportStudentsCsv;

  /// No description provided for @bulkImportStudentsCsvSub.
  ///
  /// In en, this message translates to:
  /// **'Import student roster & desk assignments from CSV'**
  String get bulkImportStudentsCsvSub;

  /// No description provided for @systemSafetyAndLogs.
  ///
  /// In en, this message translates to:
  /// **'System Safety & Logs'**
  String get systemSafetyAndLogs;

  /// No description provided for @systemSafetyAndLogsSub.
  ///
  /// In en, this message translates to:
  /// **'Health diagnostics, Backup & Restore, Audit Log & Recycle Bin'**
  String get systemSafetyAndLogsSub;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @actionReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get actionReject;

  /// No description provided for @actionViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get actionViewDetails;

  /// No description provided for @actionClearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear Filter'**
  String get actionClearFilter;

  /// No description provided for @directPhoneCall.
  ///
  /// In en, this message translates to:
  /// **'Direct Phone Call'**
  String get directPhoneCall;

  /// No description provided for @whatsappMessage.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp Message'**
  String get whatsappMessage;

  /// No description provided for @viewFullProfileDossier.
  ///
  /// In en, this message translates to:
  /// **'View Full Profile & Dossier'**
  String get viewFullProfileDossier;

  /// No description provided for @sectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Section Details'**
  String get sectionDetails;

  /// No description provided for @duplicateSection.
  ///
  /// In en, this message translates to:
  /// **'Duplicate Section'**
  String get duplicateSection;

  /// No description provided for @deleteSection.
  ///
  /// In en, this message translates to:
  /// **'Delete Section'**
  String get deleteSection;

  /// No description provided for @markAsAvailable.
  ///
  /// In en, this message translates to:
  /// **'Mark as Available'**
  String get markAsAvailable;

  /// No description provided for @markAsReserved.
  ///
  /// In en, this message translates to:
  /// **'Mark as Reserved'**
  String get markAsReserved;

  /// No description provided for @markAsMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Mark as Maintenance'**
  String get markAsMaintenance;

  /// No description provided for @allowAnyGender.
  ///
  /// In en, this message translates to:
  /// **'Allow Any Gender'**
  String get allowAnyGender;

  /// No description provided for @maleOnly.
  ///
  /// In en, this message translates to:
  /// **'Male Only'**
  String get maleOnly;

  /// No description provided for @upiPaymentSuccessfulTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Successful!'**
  String get upiPaymentSuccessfulTitle;

  /// No description provided for @upiPaymentPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Pending'**
  String get upiPaymentPendingTitle;

  /// No description provided for @upiPaymentFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Failed'**
  String get upiPaymentFailedTitle;

  /// No description provided for @upiPaymentCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Cancelled'**
  String get upiPaymentCancelledTitle;

  /// No description provided for @saveQrToGallery.
  ///
  /// In en, this message translates to:
  /// **'Save QR to Photos / Downloads'**
  String get saveQrToGallery;

  /// No description provided for @pressBackAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get pressBackAgainToExit;

  /// No description provided for @payOutstandingDueTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay Outstanding Due'**
  String get payOutstandingDueTitle;

  /// No description provided for @submitPaymentProofOrReception.
  ///
  /// In en, this message translates to:
  /// **'Submit Payment Proof / Pay at Reception'**
  String get submitPaymentProofOrReception;

  /// No description provided for @transactionDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Transaction Date:'**
  String get transactionDateLabel;

  /// No description provided for @pendingVerificationBadge.
  ///
  /// In en, this message translates to:
  /// **'PENDING VERIFICATION'**
  String get pendingVerificationBadge;

  /// No description provided for @verifiedRecordBadge.
  ///
  /// In en, this message translates to:
  /// **'VERIFIED RECORD'**
  String get verifiedRecordBadge;

  /// No description provided for @receiptBadge.
  ///
  /// In en, this message translates to:
  /// **'RECEIPT'**
  String get receiptBadge;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi', 'mr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'mr':
      return AppLocalizationsMr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
