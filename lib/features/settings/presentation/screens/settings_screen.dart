import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../../core/providers/locale_provider.dart';
import 'package:study_library/core/widgets/language_picker_sheet.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/auth/services/auth_session_helper.dart';
import 'package:study_library/features/settings/presentation/widgets/branch_setup_wizard_sheet.dart';
import 'package:study_library/features/settings/presentation/widgets/manage_branches_sheet.dart';
import 'package:study_library/features/settings/presentation/screens/security_settings_dialog.dart';
import 'package:study_library/features/settings/presentation/widgets/owner_feedback_dialog.dart';
import 'package:study_library/features/settings/presentation/widgets/plan_account_card.dart';
import 'package:study_library/core/utils/web_reload_helper.dart';
import 'package:study_library/core/widgets/update_reminder_dialog.dart';
import 'package:study_library/services/whats_new_service.dart';
import 'package:study_library/services/force_update_service.dart';
import 'package:study_library/services/image_service.dart';
import 'package:study_library/core/providers/saas_providers.dart';
import 'package:study_library/models/library_model.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:study_library/services/remote_config_service.dart';
import 'package:study_library/features/settings/presentation/providers/settings_provider.dart';
import 'package:study_library/features/requests/presentation/providers/request_providers.dart';
import 'package:study_library/services/soundbox_service.dart';
import 'package:study_library/core/widgets/cozy_settings_tile.dart';
import 'package:study_library/core/providers/font_settings_provider.dart';
import 'package:study_library/features/settings/presentation/widgets/typography_settings_sheet.dart';
import 'package:study_library/features/settings/presentation/widgets/operations_customization_sheet.dart';
import 'package:study_library/services/upi_intent_service.dart';
import 'package:study_library/features/dashboard/presentation/widgets/quick_control_center_sheet.dart';
import 'package:study_library/features/sentinel/presentation/providers/sentinel_providers.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';
import 'package:study_library/models/staff_model.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/core/widgets/cozy_3d_icon_badge.dart';

String _getSafePlatformName() {
  if (kIsWeb) return 'Web Browser';
  try {
    return Platform.operatingSystem.toUpperCase();
  } catch (_) {
    return 'Web/Client';
  }
}

String _getSafePlatformVersion() {
  if (kIsWeb) return 'Web Client (Browser)';
  try {
    return '${Platform.operatingSystem} (${Platform.operatingSystemVersion})';
  } catch (_) {
    return 'Web Environment';
  }
}

final _packageInfoProvider = FutureProvider<PackageInfo>((ref) async {
  return await PackageInfo.fromPlatform();
});



class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matchesQuery(String title, String subtitle) {
    if (_searchQuery.isEmpty) return true;
    final q = _searchQuery.toLowerCase();
    return title.toLowerCase().contains(q) || subtitle.toLowerCase().contains(q);
  }

  @override
  Widget build(BuildContext context) {
    final pkgInfo = ref.watch(_packageInfoProvider).value;
    final ver = pkgInfo?.version ?? AppConstants.appVersion;
    final build = pkgInfo?.buildNumber ?? AppConstants.buildNumber.toString();
    final requestCounts = ref.watch(requestModuleCountsProvider);
    final l10n = AppLocalizations.of(context);
    final canViewRevenue = ref.watch(canViewRevenueProvider);
    final canManageStudents = ref.watch(canManageStudentsProvider);
    final canDeleteStudents = ref.watch(canDeleteStudentsProvider);
    final canManageSettings = ref.watch(canManageSettingsProvider);
    final canExportData = ref.watch(canExportDataProvider);
    final canManagePlans = ref.watch(canManagePlansProvider);
    final canManageRequests = ref.watch(canManageRequestsProvider);
    final canRecordPayments = ref.watch(canRecordPaymentsProvider);
    final staff = ref.watch(currentUserStaffProvider).value;
    final canViewAudit = staff?.canViewAuditLog ?? true;
    final isOwner = staff == null || staff.role == StaffRole.owner;
    final activeLib = ref.watch(currentLibraryProvider).value;
    final featureMap = ref.watch(libraryFeaturesStreamProvider).value ?? const <String, dynamic>{};
    bool isFeatureEnabled(String key, bool remoteDefault) {
      if (activeLib != null && !activeLib.isGrandfathered && activeLib.enabledFeatures.containsKey(key)) {
        return activeLib.enabledFeatures[key] == true;
      }
      return featureMap[key] is bool ? featureMap[key] as bool : remoteDefault;
    }
    final enableRevenue = isFeatureEnabled('enableRevenueDashboard', RemoteConfigService.enableRevenueDashboard);
    final enableBulkImport = isFeatureEnabled('enableBulkImport', RemoteConfigService.enableBulkImport) &&
        isFeatureEnabled('enableCsvBulkImport', true);
    final enableQrScan = isFeatureEnabled('enableQrScan', RemoteConfigService.enableQrScan);
    final enableWaitingList = isFeatureEnabled('enableWaitingList', RemoteConfigService.enableWaitingList);
    final enableDataExport = isFeatureEnabled('enableDataExport', RemoteConfigService.enableDataExport) &&
        isFeatureEnabled('enableCsvExport', true);
    final enableRecycleBin = isFeatureEnabled('enableRecycleBin', RemoteConfigService.enableRecycleBin);
    final enableAnnouncements = isFeatureEnabled('enableAnnouncements', true);
    final enableHolidays = isFeatureEnabled('enableHolidays', true);
    final enableFeedback = isFeatureEnabled('enableFeedback', true);
    final enableExpenses = isFeatureEnabled('enableExpenses', true);
    final enableCustomIdTemplate = isFeatureEnabled('enableCustomIdTemplate', true);
    final enableCustomReceiptTemplate = isFeatureEnabled('enableCustomReceiptTemplate', true);
    final enableDailyBackups = isFeatureEnabled('enableDailyBackups', true);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(Routes.adminHome);
        }
      },
      child: Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            pinned: true,
            expandedHeight: 100,
            leading: context.canPop()
                ? IconButton(
                    icon: const Icon(Icons.arrow_back),
                    tooltip: 'Back',
                    onPressed: () => context.pop(),
                  )
                : null,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: EdgeInsetsDirectional.only(
                start: context.canPop() ? 56 : 16,
                bottom: 14,
                end: 16,
              ),
              title: Text(
                l10n?.settingsTitle ?? 'Settings',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 880),
            child: ListView(
        children: [
          // Top Library Profile Card
          Builder(
            builder: (ctx) {
              final theme = Theme.of(ctx);
              final lib = ref.watch(currentLibraryProvider).value;
              final imageProvider = ImageService.getAvatarProvider(lib?.logoUrl, size: 120);
              return Card(
                margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _showOrganizationDetailsDialog(context, lib),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: theme.colorScheme.primaryContainer,
                          backgroundImage: imageProvider,
                          child: imageProvider == null
                              ? Icon(Icons.business_rounded, size: 30, color: theme.colorScheme.primary)
                              : null,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lib?.name.isNotEmpty == true ? lib!.name : 'Study Library',
                                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (lib?.address.isNotEmpty ?? false) ...[
                                const SizedBox(height: 2),
                                Text(
                                  lib!.address,
                                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 12),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                              if ((lib?.contact.isNotEmpty ?? false) || (lib?.email.isNotEmpty ?? false)) ...[
                                const SizedBox(height: 2),
                                Text(
                                  [if (lib?.contact.isNotEmpty ?? false) lib!.contact, if (lib?.email.isNotEmpty ?? false) lib!.email].join(' • '),
                                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 12),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ],
                          ),
                        ),
                        if (canManageSettings || isOwner)
                          IconButton(
                            icon: const Icon(Icons.edit_outlined),
                            tooltip: 'Edit Profile',
                            onPressed: () => context.push(Routes.adminLibraryProfile),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          // ── Plan & Account Intelligence Card (Top) ──
          const PlanAccountCard(),

          // ── Instant Settings Search Bar ──
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: l10n?.searchSettingsHint ?? 'Search settings, policies, backup, expenses, staff…',
                prefixIcon: const Icon(Icons.search_rounded, size: 20),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded, size: 18),
                        onPressed: () => setState(() {
                          _searchQuery = '';
                          _searchController.clear();
                        }),
                      )
                    : null,
                isDense: true,
                filled: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) => setState(() => _searchQuery = val.trim()),
            ),
          ),

          // ── High-Frequency Quick Launch Tiles ──
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Row(
              children: [
                if (canViewRevenue) ...[
                  Expanded(
                    child: _QuickLaunchCard(
                      icon: Icons.bar_chart_rounded,
                      title: l10n?.revenueShort ?? 'Revenue',
                      subtitle: l10n?.profitAndTrends ?? 'Profit & Trends',
                      color: const Color(0xFF059669),
                      onTap: () => context.push(Routes.adminRevenue),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                if (canManagePlans) ...[
                  Expanded(
                    child: _QuickLaunchCard(
                      icon: Icons.assignment_rounded,
                      title: l10n?.plansShort ?? 'Plans',
                      subtitle: l10n?.tiersAndPricing ?? 'Tiers & Pricing',
                      color: const Color(0xFF2563EB),
                      onTap: () => context.push(Routes.adminPlans),
                    ),
                  ),
                ],
                if (enableAnnouncements && (canManageSettings || canManageStudents)) ...[
                  const SizedBox(width: 8),
                  Expanded(
                    child: _QuickLaunchCard(
                      icon: Icons.campaign_rounded,
                      title: l10n?.broadcastShort ?? 'Broadcast',
                      subtitle: l10n?.noticesAndAlerts ?? 'Notices & Alerts',
                      color: const Color(0xFFD97706),
                      onTap: () => context.push(Routes.adminAnnouncements),
                    ),
                  ),
                ],
                if (canManageSettings && enableDailyBackups) ...[
                  const SizedBox(width: 8),
                  Expanded(
                    child: _QuickLaunchCard(
                      icon: Icons.cloud_sync_rounded,
                      title: l10n?.backupShort ?? 'Backup',
                      subtitle: l10n?.databaseBackup ?? 'Database Backup',
                      color: const Color(0xFF7C3AED),
                      onTap: () => context.push(Routes.adminBackup),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // ── Group 1: Operations & Management (Daily Actions → Finance → Setup) ──
          _buildGroupedSection(
            context,
            title: l10n?.operationsAndManagement ?? 'OPERATIONS & MANAGEMENT',
            children: [
              if (canManageRequests) ...[
                _buildSettingsTile(
                  icon: Icons.move_to_inbox_rounded,
                  iconColor: const Color(0xFF2563EB),
                  title: l10n?.admissionsAndSeatRequests ?? 'Admissions & Seat Requests',
                  subtitle: l10n?.admissionsAndSeatRequestsSub ?? 'Approve or reject new registrations & seat changes',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (requestCounts.totalPending > 0)
                        _buildCountBadge(requestCounts.totalPending, color: Colors.red.shade600, suffix: l10n?.pendingSuffix ?? 'Pending'),
                      const SizedBox(width: 4),
                      const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                    ],
                  ),
                  onTap: () => context.push(Routes.adminRequests),
                ),
                const CozySettingsDivider(),
              ],
              if (enableWaitingList && canManageRequests) ...[
                _buildSettingsTile(
                  icon: Icons.hourglass_top_rounded,
                  iconColor: const Color(0xFF6366F1),
                  title: l10n?.waitingListCapacity ?? 'Waiting List & Capacity',
                  subtitle: l10n?.waitingListCapacitySub ?? 'Live queue, seat holding window & capacity rules',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (requestCounts.waitingListCount > 0)
                        _buildCountBadge(requestCounts.waitingListCount, color: const Color(0xFF6366F1), suffix: l10n?.waitingSuffix ?? 'Waiting'),
                      const SizedBox(width: 4),
                      const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                    ],
                  ),
                  onTap: () => context.push(Routes.adminWaitingQueue),
                ),
                const CozySettingsDivider(),
              ],
              if (enableQrScan && (canManageStudents || canRecordPayments)) ...[
                _buildSettingsTile(
                  icon: Icons.qr_code_scanner_rounded,
                  iconColor: const Color(0xFF0D9488),
                  title: l10n?.scanStudentQrPass ?? 'Scan Student QR Pass',
                  subtitle: l10n?.scanStudentQrPassSub ?? 'Verify digital student pass & desk allocation at counter',
                  onTap: () => context.push(Routes.adminQrScanner),
                ),
                const CozySettingsDivider(),
              ],
              if (enableFeedback && canManageStudents) ...[
                _buildSettingsTile(
                  icon: Icons.feedback_rounded,
                  iconColor: const Color(0xFF7C3AED),
                  title: l10n?.studentFeedbackComplaints ?? 'Student Feedback & Complaints',
                  subtitle: l10n?.studentFeedbackComplaintsSub ?? 'Review student suggestions, queries & issues',
                  trailing: Wrap(
                    spacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (requestCounts.openSilentAlertCount > 0)
                        _buildCountBadge(
                          requestCounts.openSilentAlertCount,
                          color: Colors.red.shade600,
                          suffix: '!',
                        ),
                      if (requestCounts.openFeedbackCount > 0)
                        _buildCountBadge(
                          requestCounts.openFeedbackCount,
                          color: const Color(0xFF7C3AED),
                          suffix: l10n?.openSuffix ?? 'Open',
                        ),
                      const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                    ],
                  ),
                  onTap: () => context.push(Routes.adminFeedback),
                ),
                const CozySettingsDivider(),
              ],
              if ((enableRevenue && canViewRevenue) || (canExportData && enableDataExport)) ...[
                _buildSettingsTile(
                  icon: Icons.bar_chart_rounded,
                  iconColor: const Color(0xFF10B981),
                  title: l10n?.financeExpensesReports ?? 'Finance, Expenses & Reports',
                  subtitle: l10n?.revenueAndAnalyticsSub ?? 'Revenue, operating expenses, net profit & CSV/GST exports',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (enableRevenue && canViewRevenue && enableExpenses)
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          tooltip: l10n?.chipExpenses ?? 'Expenses',
                          icon: const Icon(Icons.account_balance_wallet_outlined, size: 18),
                          onPressed: () => context.push(Routes.adminExpenses),
                        ),
                      if (canExportData && enableDataExport)
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          tooltip: l10n?.chipExport ?? 'Export',
                          icon: const Icon(Icons.download_rounded, size: 18),
                          onPressed: () => context.push(Routes.adminDataExport),
                        ),
                      const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                    ],
                  ),
                  onTap: () => context.push(
                    (enableRevenue && canViewRevenue) ? Routes.adminRevenue : Routes.adminDataExport,
                  ),
                ),
                const CozySettingsDivider(),
              ],
              if (canRecordPayments || canViewRevenue) ...[
                _buildSettingsTile(
                  icon: Icons.receipt_rounded,
                  iconColor: const Color(0xFF059669),
                  title: l10n?.receiptsAndInvoices ?? 'Receipts & Invoices',
                  subtitle: l10n?.receiptsAndInvoicesSub ?? 'View, download, and share fee receipts',
                  onTap: () => context.push(Routes.adminReceipts),
                ),
                const CozySettingsDivider(),
              ],
              if (canManagePlans) ...[
                _buildSettingsTile(
                  icon: Icons.assignment_rounded,
                  iconColor: const Color(0xFF2563EB),
                  title: l10n?.membershipPlans ?? 'Membership Plans',
                  subtitle: l10n?.membershipPlansSub ?? 'Pricing tiers, validity durations & discounts',
                  onTap: () => context.push(Routes.adminPlans),
                ),
                const CozySettingsDivider(),
              ],
              if (enableAnnouncements && (canManageSettings || canManageStudents)) ...[
                _buildSettingsTile(
                  icon: Icons.campaign_rounded,
                  iconColor: const Color(0xFFD97706),
                  title: l10n?.announcementsAndNotices ?? 'Announcements & Notices',
                  subtitle: l10n?.announcementsAndNoticesSub ?? 'Publish notice board alerts and banners to students',
                  onTap: () => context.push(Routes.adminAnnouncements),
                ),
                const CozySettingsDivider(),
              ],
              if (enableHolidays && canManageSettings) ...[
                _buildSettingsTile(
                  icon: Icons.calendar_month_rounded,
                  iconColor: const Color(0xFFDC2626),
                  title: l10n?.holidaysAndClosures ?? 'Holidays & Closures',
                  subtitle: l10n?.holidaysAndClosuresSub ?? 'Manage library holidays and closed dates',
                  onTap: () => context.push(Routes.adminHolidays),
                ),
                const CozySettingsDivider(),
              ],
              if (canManageSettings)
                _buildSettingsTile(
                  icon: Icons.tune_rounded,
                  iconColor: const Color(0xFF0EA5E9),
                  title: switch (Localizations.localeOf(context).languageCode) {
                    'mr' => 'ऑपरेशन्स नियम व कस्टमायझेशन',
                    'hi' => 'ऑपरेशंस नियम व कस्टमाइज़ेशन',
                    _ => 'Operations Rules & Customization',
                  },
                  subtitle: switch (Localizations.localeOf(context).languageCode) {
                    'mr' => 'ऑटो-रिन्यूअल, डिस्काउंट, QR फ्लो, सुट्टी बॅनर आणि वेटलिस्ट नियम',
                    'hi' => 'ऑटो-रिन्यूअल, डिस्काउंट, QR फ़्लो, छुट्टी बैनर और वेटलिस्ट नियम',
                    _ => 'Auto-renewal, discounts, QR flow, holiday banner & waitlist rules',
                  },
                  onTap: () => OperationsCustomizationSheet.show(
                    context,
                    activeLib?.id ?? ref.read(currentLibraryIdProvider) ?? '',
                  ),
                ),
            ],
          ),

          // ── Group 2: Library Profile & Templates ──
          if (canManageSettings || isOwner || canManageStudents)
          _buildGroupedSection(
            context,
            title: l10n?.facilityProfileTemplates ?? 'FACILITY PROFILE & TEMPLATES',
            children: [
              if (canManageSettings || isOwner) ...[
                _buildSettingsTile(
                  icon: Icons.business_rounded,
                  iconColor: const Color(0xFF2563EB),
                  title: l10n?.libraryProfileFacilities ?? 'Library Profile & Facilities',
                  subtitle: l10n?.libraryProfileFacilitiesSub ?? 'Name, logo, contact, operating hours & amenities',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (activeLib != null &&
                          (activeLib.phone.trim().isEmpty || activeLib.address.trim().isEmpty))
                        _buildCountBadge(
                          1,
                          color: Colors.amber.shade800,
                          suffix: switch (Localizations.localeOf(context).languageCode) {
                            'mr' => 'अपूर्ण',
                            'hi' => 'अपूर्ण',
                            _ => 'Incomplete',
                          },
                        ),
                      const SizedBox(width: 4),
                      const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                    ],
                  ),
                  onTap: () => context.push(Routes.adminLibraryProfile),
                ),
                const CozySettingsDivider(),
              ],
              _buildSettingsTile(
                icon: Icons.qr_code_2_rounded,
                iconColor: const Color(0xFF059669),
                title: l10n?.entranceQrPoster ?? 'Entrance QR Poster & Portal',
                subtitle: l10n?.entranceQrPosterSub ?? 'Print A4 entrance poster and share live portal link',
                trailing: const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                onTap: () => context.push(Routes.adminQrShare),
              ),
              if (enableCustomIdTemplate && (canManageSettings || isOwner)) ...[
                const CozySettingsDivider(),
                _buildSettingsTile(
                  icon: Icons.badge_rounded,
                  iconColor: const Color(0xFF7C3AED),
                  title: l10n?.studentIdCardTemplate ?? 'Student ID Card Template',
                  subtitle: l10n?.studentIdCardTemplateSub ?? 'Customize card layout, visible fields & back-side rules',
                  onTap: () => context.push(Routes.adminIdCardTemplate),
                ),
              ],
              if (enableCustomReceiptTemplate && (canManageSettings || isOwner)) ...[
                const CozySettingsDivider(),
                _buildSettingsTile(
                  icon: Icons.receipt_long_rounded,
                  iconColor: const Color(0xFFD97706),
                  title: l10n?.receiptTemplateBranding ?? 'Receipt Template & Branding',
                  subtitle: l10n?.receiptTemplateBrandingSub ?? 'Customize layout, digital stamp, watermark & terms',
                  onTap: () => context.push(Routes.adminReceiptTemplate),
                ),
              ],
              if (canManageSettings || isOwner) ...[
                const CozySettingsDivider(),
                _buildSettingsTile(
                  icon: Icons.app_registration_rounded,
                  iconColor: const Color(0xFF0284C7),
                  title: l10n?.admissionFormBuilder ?? 'Admission Form Builder',
                  subtitle: l10n?.admissionFormBuilderSub ?? 'Configure required fields and student signup preview',
                  onTap: () => context.push(Routes.adminFormCustomizer),
                ),
                const CozySettingsDivider(),
                _buildSettingsTile(
                  icon: Icons.payment_rounded,
                  iconColor: const Color(0xFF059669),
                  title: l10n?.paymentMethodsUpi ?? 'Payment Methods & UPI',
                  subtitle: l10n?.paymentMethodsUpiSub ?? 'Configure UPI QR, bank account details & cash desk',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (activeLib != null &&
                          activeLib.id != 'demo_library' &&
                          !UpiIntentService.isValidVpa(activeLib.upiId))
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: Colors.red.withValues(alpha: 0.35)),
                          ),
                          child: Text(
                            switch (Localizations.localeOf(context).languageCode) {
                              'mr' => 'सेटअप आवश्यक',
                              'hi' => 'सेटअप आवश्यक',
                              _ => 'Setup Required',
                            },
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.red.shade700,
                            ),
                          ),
                        ),
                      const SizedBox(width: 4),
                      const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                    ],
                  ),
                  onTap: () => context.push(Routes.adminPaymentMethods),
                ),
              ],
              if (isOwner) ...[
                const CozySettingsDivider(),
                _buildSettingsTile(
                  icon: Icons.add_business_rounded,
                  iconColor: const Color(0xFF0D9488),
                  title: l10n?.addNewBranch ?? 'Add New Branch',
                  subtitle: l10n?.addNewBranchSub ?? 'Create another study centre branch & switch to it',
                  onTap: () {
                    if (!isFeatureEnabled('enableMultiBranch', true)) {
                      showSaasGateSnack(
                        context,
                        'Multi-Branch is disabled on your plan. Contact Super-Admin to enable.',
                      );
                      return;
                    }
                    final owned = ref.read(ownedBranchesProvider).value ?? const [];
                    if (activeLib != null &&
                        !activeLib.isGrandfathered &&
                        activeLib.maxBranches > 0 &&
                        owned.length >= activeLib.maxBranches) {
                      showSaasGateSnack(
                        context,
                        'Branch quota reached (${activeLib.maxBranches} max on ${activeLib.saasPlan.toUpperCase()} plan). Upgrade to add more.',
                      );
                      return;
                    }
                    _showAddBranchDialog(context, activeLib);
                  },
                ),
                const CozySettingsDivider(),
                _buildSettingsTile(
                  icon: Icons.account_tree_outlined,
                  iconColor: const Color(0xFF0284C7),
                  title: l10n?.manageRemoveBranch ?? 'Manage / Remove Branch',
                  subtitle: l10n?.manageRemoveBranchSub ?? 'Switch, archive, or delete secondary branches',
                  onTap: () => ManageBranchesSheet.show(context),
                ),
              ],
            ],
          ),

          // ── Group 3: Preferences & Automation ──
          _buildGroupedSection(
            context,
            title: l10n?.preferencesAndAutomation ?? 'PREFERENCES & AUTOMATION',
            children: [
              if (canManageSettings || canManageStudents)
                _buildSettingsTile(
                  icon: Icons.hub_rounded,
                  iconColor: const Color(0xFF2563EB),
                  title: l10n?.communicationsAutomation ?? 'Communications & Templates',
                  subtitle: l10n?.communicationsAutomationSub ?? 'WhatsApp, SMS channels, auto-alerts & message template studio',
                  trailing: TextButton.icon(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      visualDensity: VisualDensity.compact,
                    ),
                    icon: const Icon(Icons.edit_note_rounded, size: 16),
                    label: Text(l10n?.chipTemplates ?? 'Templates', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                    onPressed: () => context.push(Routes.adminMessageTemplates),
                  ),
                  onTap: () => context.push(Routes.adminCommunications),
                ),
              if (canManageSettings || isOwner) ...[
                const CozySettingsDivider(),
                _buildSettingsTile(
                  icon: Icons.gavel_rounded,
                  iconColor: const Color(0xFFD97706),
                  title: l10n?.libraryPoliciesRules ?? 'Library Policies & Rules',
                  subtitle: l10n?.libraryPoliciesRulesSub ?? 'Grace period, freeze & exit policy, and student conduct rules',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        tooltip: l10n?.chipFreeze ?? 'Freeze & Exit Policy',
                        icon: const Icon(Icons.ac_unit_rounded, size: 18),
                        onPressed: () => _showCancellationPolicyDialog(context, ref),
                      ),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        tooltip: l10n?.chipRules ?? 'Conduct Rules',
                        icon: const Icon(Icons.rule_rounded, size: 18),
                        onPressed: () => context.push(Routes.adminRules),
                      ),
                      const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                    ],
                  ),
                  onTap: () => context.push(Routes.adminGracePeriod),
                ),
              ],
              const CozySettingsDivider(),
              Consumer(
                builder: (context, ref, _) {
                  final sb = ref.watch(soundboxServiceProvider);
                  final statusLabel = !sb.isEnabled ? 'Off' : (sb.isChimeOnly ? 'Chime' : 'On');
                  final statusColor = !sb.isEnabled ? Colors.grey : const Color(0xFF059669);
                  return _buildSettingsTile(
                    icon: Icons.speaker_phone_rounded,
                    iconColor: const Color(0xFF059669),
                    title: l10n?.soundboxCounterAlerts ?? 'Soundbox Counter Alerts',
                    subtitle: l10n?.soundboxCounterAlertsSub ?? 'Paytm/PhonePe style voice announcement & chime on payment',
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: statusColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            statusLabel,
                            style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: statusColor),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                      ],
                    ),
                    onTap: () async {
                      await _showSoundboxSettingsDialog(context, ref);
                      if (mounted) setState(() {});
                    },
                  );
                },
              ),
            ],
          ),

          // ── Group 4: Security & Access Control ──
          _buildGroupedSection(
            context,
            title: l10n?.securityAndAccessControl ?? 'SECURITY & ACCESS CONTROL',
            children: [
              _buildSettingsTile(
                icon: Icons.fingerprint_rounded,
                iconColor: const Color(0xFF2563EB),
                title: l10n?.appLockBiometrics ?? 'App Lock & Biometrics',
                subtitle: l10n?.appLockBiometricsSub ?? 'Fingerprint, PIN, auto-lock & 1-tap instant counter lock',
                trailing: TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFEF4444),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    visualDensity: VisualDensity.compact,
                  ),
                  icon: const Icon(Icons.lock_outline_rounded, size: 16),
                  label: Text(l10n?.chipLockNow ?? 'Lock Now', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                  onPressed: () {
                    QuickControlCenterSheet.triggerInstantLock(
                      context,
                      ref,
                      isStudent: false,
                    );
                  },
                ),
                onTap: () {
                  final user = FirebaseAuth.instance.currentUser;
                  SecuritySettingsDialog.show(
                    context,
                    isStudent: false,
                    authUid: user?.uid,
                  );
                },
              ),
              if (isOwner) ...[
                const CozySettingsDivider(),
                _buildSettingsTile(
                  icon: Icons.admin_panel_settings_rounded,
                  iconColor: const Color(0xFF059669),
                  title: l10n?.staffAndPermissions ?? 'Staff & Permissions',
                  subtitle: l10n?.staffAndPermissionsSub ?? 'Invite team members and configure role-based access',
                  onTap: () => context.push(Routes.adminStaff),
                ),
                const CozySettingsDivider(),
                _buildSettingsTile(
                  icon: Icons.tune_rounded,
                  iconColor: const Color(0xFF0EA5E9),
                  title: l10n?.moduleFeatureToggles ?? 'Module & Feature Toggles',
                  subtitle: l10n?.moduleFeatureTogglesSub ?? 'Enable or hide modules for this library (Revenue, QR, Waitlist, Import)',
                  onTap: () => _showLibraryFeaturesDialog(context, ref),
                ),
              ],
              const CozySettingsDivider(),
              _buildSettingsTile(
                icon: Icons.devices_rounded,
                iconColor: const Color(0xFF7C3AED),
                title: l10n?.deviceSessionSecurity ?? 'Device & Session Security',
                subtitle: l10n?.deviceSessionSecuritySub ?? 'Review active logins, device details & revoke sessions',
                trailing: const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                onTap: () => _showDeviceSessionSecurityDialog(context, ref),
              ),
            ],
          ),

          // ── Group 5: Data & Maintenance ──
          if (canManageSettings || canExportData || canViewAudit || canDeleteStudents || canManageStudents)
          _buildGroupedSection(
            context,
            title: l10n?.dataAndMaintenance ?? 'DATA & MAINTENANCE',
            children: [
              if (canManageStudents && enableBulkImport) ...[
                _buildSettingsTile(
                  icon: Icons.upload_file_rounded,
                  iconColor: const Color(0xFF2563EB),
                  title: l10n?.bulkImportStudentsCsv ?? 'Bulk Import Students (CSV)',
                  subtitle: l10n?.bulkImportStudentsCsvSub ?? 'Import student roster & desk assignments from CSV',
                  onTap: () => context.push(Routes.adminStudentImport),
                ),
                const CozySettingsDivider(),
              ],
              if (canManageSettings || canViewAudit || (canDeleteStudents && enableRecycleBin))
                Consumer(
                  builder: (context, ref, _) {
                    final anomalyCount = ref.watch(sentinelAnomaliesProvider).length;
                    return _buildSettingsTile(
                      icon: Icons.health_and_safety_rounded,
                      iconColor: anomalyCount > 0 ? const Color(0xFFD97706) : const Color(0xFF059669),
                      title: l10n?.systemSafetyAndLogs ?? 'System Safety & Logs',
                      subtitle: anomalyCount > 0
                          ? switch (Localizations.localeOf(context).languageCode) {
                              'mr' => '$anomalyCount तपासणी प्रलंबित · हेल्थ, बॅकअप, ऑडिट लॉग व रीसायकल बिन',
                              'hi' => '$anomalyCount जांच लंबित · हेल्थ, बैकअप, ऑडिट लॉग और रीसायकल बिन',
                              _ => '$anomalyCount issue(s) · Health, Backup, Audit Log & Recycle Bin',
                            }
                          : (l10n?.systemSafetyAndLogsSub ?? 'Health diagnostics, Backup & Restore, Audit Log & Recycle Bin'),
                      trailing: anomalyCount > 0
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.amber.shade700,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    switch (Localizations.localeOf(context).languageCode) {
                                      'mr' => '$anomalyCount तपासणी',
                                      'hi' => '$anomalyCount जांच',
                                      _ => '$anomalyCount Check${anomalyCount == 1 ? '' : 's'}',
                                    },
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                              ],
                            )
                          : const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF94A3B8)),
                      onTap: () => context.push(Routes.adminSafetyHub),
                    );
                  },
                ),
            ],
          ),

          // ── Group 6: System & About ──
          _buildGroupedSection(
            context,
            title: l10n?.systemPreferencesAbout ?? 'SYSTEM PREFERENCES & ABOUT',
            children: [
              Consumer(
                builder: (context, ref, _) {
                  final themeMode = ref.watch(themeNotifierProvider);
                  final isDark = themeMode == ThemeMode.dark;
                  final darkTitle = l10n?.darkTheme ?? 'Dark Theme';
                  if (!_matchesQuery('$darkTitle डार्क थीम डार्क मोड', 'Light Dark Theme')) return const SizedBox.shrink();
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CozySettingsTile(
                        icon: isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                        iconColor: Colors.amber.shade700,
                        title: darkTitle,
                        subtitle: isDark ? (l10n?.darkThemeEnabled ?? 'Dark theme enabled') : (l10n?.lightThemeEnabled ?? 'Light theme enabled'),
                        trailing: Switch(
                          value: isDark,
                          onChanged: (_) => ref.read(themeNotifierProvider.notifier).toggleTheme(),
                        ),
                        onTap: () => ref.read(themeNotifierProvider.notifier).toggleTheme(),
                      ),
                      const CozySettingsDivider(),
                    ],
                  );
                },
              ),
              Consumer(
                builder: (context, ref, _) {
                  final fontSettings = ref.watch(fontSettingsProvider);
                  final typoTitle = l10n?.typographyAndText ?? 'Typography & Text Size';
                  if (!_matchesQuery('$typoTitle फॉन्ट अक्षर आकार', 'Typography Font Text scale')) return const SizedBox.shrink();
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CozySettingsTile(
                        icon: Icons.format_size_rounded,
                        iconColor: const Color(0xFF8B5CF6),
                        title: typoTitle,
                        subtitle: '${fontSettings.scale.label} (${fontSettings.scale.percentage}) · ${fontSettings.family.name}',
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B5CF6).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            fontSettings.scale.percentage,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8B5CF6),
                            ),
                          ),
                        ),
                        onTap: () => TypographySettingsSheet.show(context),
                      ),
                      const CozySettingsDivider(),
                    ],
                  );
                },
              ),
              Consumer(
                builder: (context, ref, _) {
                  final currentCode = ref.watch(localeProvider).languageCode;
                  final innerL10n = AppLocalizations.of(context);
                  final langTitle = innerL10n?.appLanguage ?? 'App Language';
                  if (!_matchesQuery('$langTitle भाषा मराठी हिन्दी English', 'Language Locale Translate')) return const SizedBox.shrink();
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildSettingsTile(
                        icon: Icons.translate_rounded,
                        iconColor: const Color(0xFF0284C7),
                        title: langTitle,
                        subtitle: innerL10n?.languageSubtitle ?? 'Choose your personal display language',
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0284C7).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            LocaleNotifier.displayNameFor(currentCode),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0284C7),
                            ),
                          ),
                        ),
                        onTap: () => showLanguagePickerSheet(context, ref),
                      ),
                      const CozySettingsDivider(),
                    ],
                  );
                },
              ),
              _buildSettingsTile(
                icon: Icons.info_outline_rounded,
                iconColor: const Color(0xFF2563EB),
                title: '${l10n?.aboutPrefix ?? 'About'} ${ref.watch(currentLibraryProvider).value?.name.isNotEmpty == true ? ref.watch(currentLibraryProvider).value!.name : 'Study Library'}',
                subtitle: l10n?.appVersionBuildInfo ?? 'App version, build details & system info',
                onTap: () => _showAboutAppDialog(context, ref, ver, build),
              ),
              const CozySettingsDivider(),
              _buildSettingsTile(
                icon: Icons.system_update_rounded,
                iconColor: const Color(0xFF059669),
                title: l10n?.checkForUpdates ?? 'Check for Updates',
                subtitle: 'v$ver+$build • ${l10n?.checkUpdatesSub ?? 'Tap to check for latest version'}',
                onTap: () => _onCheckForUpdates(context, ref),
              ),
              const CozySettingsDivider(),
              _buildSettingsTile(
                icon: Icons.auto_awesome_rounded,
                iconColor: const Color(0xFF7C3AED),
                title: l10n?.whatsNew ?? "What's New",
                subtitle: l10n?.whatsNewViewNotes ?? 'View recent updates and release notes',
                onTap: () => WhatsNewService.showChangelog(context, isStudent: false),
              ),
              const CozySettingsDivider(),
              _buildSettingsTile(
                icon: Icons.description_outlined,
                iconColor: const Color(0xFF64748B),
                title: l10n?.termsOfService ?? 'Terms of Service',
                subtitle: l10n?.termsSubtitle ?? 'Usage terms and conditions',
                onTap: () => context.push(Routes.terms),
              ),
              const CozySettingsDivider(),
              _buildSettingsTile(
                icon: Icons.shield_outlined,
                iconColor: const Color(0xFF64748B),
                title: l10n?.privacyPolicy ?? 'Privacy Policy',
                subtitle: l10n?.privacySubtitle ?? 'Data protection and privacy guidelines',
                onTap: () => context.push(Routes.privacyPolicy),
              ),
              const CozySettingsDivider(),
              _buildSettingsTile(
                icon: Icons.headset_mic_rounded,
                iconColor: const Color(0xFF059669),
                title: l10n?.supportHelpDesk ?? 'Support & Help Desk',
                subtitle: l10n?.supportHelpDeskSub ?? 'Contact support via WhatsApp, phone, or email',
                onTap: () => _showSupportDialog(context, ref, ver, build),
              ),
              const CozySettingsDivider(),
              if (_matchesQuery('Refresh Cache Sync कॅश रिफ्रेश सिंक', 'cache clear reload sync')) ...[
                _buildSettingsTile(
                  icon: Icons.cleaning_services_rounded,
                  iconColor: const Color(0xFF0EA5E9),
                  title: switch (Localizations.localeOf(context).languageCode) {
                    'mr' => 'कॅश रिफ्रेश आणि सिंक करा',
                    'hi' => 'कैश रिफ्रेश और सिंक करें',
                    _ => 'Refresh Cache & Sync',
                  },
                  subtitle: switch (Localizations.localeOf(context).languageCode) {
                    'mr' => 'नवीनतम लायब्ररी, सेटिंग्ज आणि इमेज कॅश पुन्हा लोड करा',
                    'hi' => 'नवीनतम लाइब्रेरी, सेटिंग्स और इमेज कैश पुनः लोड करें',
                    _ => 'Reload latest library, settings & image cache safely',
                  },
                  onTap: () async {
                    HapticFeedback.lightImpact();
                    final libId = ref.read(currentLibraryProvider).value?.id ?? '';
                    PaintingBinding.instance.imageCache.clear();
                    PaintingBinding.instance.imageCache.clearLiveImages();
                    if (libId.isNotEmpty) {
                      await ref.read(settingsRepositoryProvider).clearCacheForLibrary(libId);
                    }
                    ref.invalidate(currentLibraryProvider);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            switch (Localizations.localeOf(context).languageCode) {
                              'mr' => 'कॅश रिफ्रेश झाला — नवीनतम डेटा सिंक होत आहे.',
                              'hi' => 'कैश रिफ्रेश हो गया — नवीनतम डेटा सिंक हो रहा है।',
                              _ => 'Cache refreshed — latest data syncing.',
                            },
                          ),
                          behavior: SnackBarBehavior.floating,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                  },
                ),
                const CozySettingsDivider(),
              ],
              _buildSettingsTile(
                icon: Icons.star_rounded,
                iconColor: const Color(0xFFF59E0B),
                title: l10n?.rateAndReviewTitle ?? 'Rate & Review LibSpace',
                subtitle: l10n?.rateAndReviewSub ?? 'Share feedback on features & dedicated support',
                onTap: () => OwnerFeedbackDialog.show(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: OutlinedButton.icon(
              onPressed: () => AuthSessionHelper.confirmAndSignOut(
                dialogContext: context,
                ref: ref,
              ),
              icon: const Icon(Icons.logout_rounded, color: Colors.red),
              label: Text(l10n?.signOut ?? 'Sign Out', style: const TextStyle(color: Colors.red)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
            ),
          ),
        ),
      ),
    ),
  );
}

  Widget _buildCountBadge(int count, {Color? color, String? suffix}) {
    if (count <= 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color ?? Colors.red.shade600,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        suffix != null ? '$count $suffix' : '$count',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10.5,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildGroupedSection(BuildContext context, {required String title, required List<Widget> children}) {
    final filtered = <Widget>[];
    for (final w in children) {
      if (w is SizedBox) continue;
      if (w is CozySettingsDivider || w is Divider) {
        if (filtered.isNotEmpty && filtered.last is! CozySettingsDivider && filtered.last is! Divider) {
          filtered.add(w);
        }
      } else {
        filtered.add(w);
      }
    }
    while (filtered.isNotEmpty && (filtered.last is CozySettingsDivider || filtered.last is Divider)) {
      filtered.removeLast();
    }
    if (filtered.isEmpty) return const SizedBox.shrink();
    return CozySettingsCard(title: title, children: filtered);
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? iconColor,
    Widget? trailing,
  }) {
    if (!_matchesQuery(title, subtitle)) return const SizedBox.shrink();
    return CozySettingsTile(
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
      iconColor: iconColor,
      trailing: trailing,
    );
  }

  void _showLibraryFeaturesDialog(BuildContext context, WidgetRef ref) {
    final libraryId = ref.read(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
    final currentMap = Map<String, dynamic>.from(
      ref.read(libraryFeaturesStreamProvider).value ?? const <String, dynamic>{},
    );

    final items = <({String key, String title, String subtitle, bool fallback})>[
      (
        key: 'enableRevenueDashboard',
        title: 'Revenue & Expenses',
        subtitle: 'Analytics dashboard and facility expenses ledger',
        fallback: RemoteConfigService.enableRevenueDashboard,
      ),
      (
        key: 'enableQrScan',
        title: 'QR Pass Scanner',
        subtitle: 'Verify digital student passes & desks at counter',
        fallback: RemoteConfigService.enableQrScan,
      ),
      (
        key: 'enableWaitingList',
        title: 'Waiting List Queue',
        subtitle: 'Allow waitlist registration and seat promotion queue',
        fallback: RemoteConfigService.enableWaitingList,
      ),
      (
        key: 'enableBulkImport',
        title: 'Bulk CSV Import',
        subtitle: 'Import student rosters & desks from CSV files',
        fallback: RemoteConfigService.enableBulkImport,
      ),
      (
        key: 'enableDataExport',
        title: 'Data Export & Reports',
        subtitle: 'Download Excel/CSV reports for students & finances',
        fallback: RemoteConfigService.enableDataExport,
      ),
      (
        key: 'enableRecycleBin',
        title: 'Recycle Bin',
        subtitle: 'Soft-delete recovery for students, plans & sections',
        fallback: RemoteConfigService.enableRecycleBin,
      ),
    ];

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          Future<void> toggleFlag(String key, bool value) async {
            setSheetState(() => currentMap[key] = value);
            await ref.read(settingsRepositoryProvider).saveSetting(
              libraryId,
              'features',
              {key: value},
            );
          }

          return SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 540),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Module & Feature Toggles',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Customize which modules and features are enabled for this library.',
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                        ),
                        const SizedBox(height: 12),
                        for (final item in items)
                          SwitchListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                            subtitle: Text(item.subtitle, style: const TextStyle(fontSize: 12)),
                            value: currentMap[item.key] is bool ? currentMap[item.key] as bool : item.fallback,
                            onChanged: (val) => toggleFlag(item.key, val),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showDeviceSessionSecurityDialog(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final user = FirebaseAuth.instance.currentUser;
    final lastSignIn = user?.metadata.lastSignInTime;
    final creationTime = user?.metadata.creationTime;
    final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (_, scrollController) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: ListView(
            controller: scrollController,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.devices_rounded, color: Colors.blue, size: 28),
                      SizedBox(width: 10),
                      Text(
                        'Device & Session Security',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Current Session Card (Theme-Aware High Contrast)
              Card(
                elevation: 0,
                color: theme.brightness == Brightness.dark
                    ? const Color(0xFF1E293B)
                    : const Color(0xFFEFF6FF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: theme.brightness == Brightness.dark
                        ? const Color(0xFF3B82F6).withValues(alpha: 0.4)
                        : const Color(0xFF93C5FD),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.green.withValues(alpha: 0.15),
                        child: const Icon(Icons.check_circle_rounded, color: Colors.green),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Current Active Session',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.brightness == Brightness.dark
                                    ? Colors.white
                                    : const Color(0xFF1E3A8A),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              user?.email ?? 'Logged In Administrator',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.brightness == Brightness.dark
                                    ? const Color(0xFFCBD5E1)
                                    : const Color(0xFF1E40AF),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Last authenticated: ${lastSignIn != null ? dateFormat.format(lastSignIn.toLocal()) : "Active"} • Created: ${creationTime != null ? dateFormat.format(creationTime.toLocal()) : "Active"}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: 11,
                                color: theme.brightness == Brightness.dark
                                    ? const Color(0xFF94A3B8)
                                    : const Color(0xFF475569),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Remote Logout Action
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.amber.shade300),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.logout_rounded, color: Colors.deepOrange, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Remote Session Invalidation',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Lost a phone or logged in on a public computer? Invalidate tokens on all other devices immediately while staying signed in here.',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (c) => AlertDialog(
                                title: const Text('Revoke Other Sessions?'),
                                content: const Text(
                                  'This will sign out all other devices logged into this account. Continue?',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(c, false),
                                    child: const Text('Cancel'),
                                  ),
                                  FilledButton(
                                    style: FilledButton.styleFrom(backgroundColor: Colors.deepOrange),
                                    onPressed: () => Navigator.pop(c, true),
                                    child: const Text('Revoke Sessions'),
                                  ),
                                ],
                              ),
                            );

                            if (confirm == true) {
                              final user = FirebaseAuth.instance.currentUser;
                              if (user != null) {
                                await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
                                  'revokeSessionsRequestedAt': FieldValue.serverTimestamp(),
                                  'lastSessionRevokedAt': FieldValue.serverTimestamp(),
                                }, SetOptions(merge: true));
                                await user.getIdToken(true);
                              }
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('All other remote sessions invalidated successfully! ✓'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              }
                            }
                          },
                          icon: const Icon(Icons.phonelink_erase_rounded, size: 18),
                          label: const Text('Sign Out All Other Devices'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.deepOrange,
                            side: const BorderSide(color: Colors.deepOrange),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Login History
              Text(
                'Recent Authentications & Devices',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              if (user != null)
                StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: FirebaseFirestore.instance
                      .collection('users')
                      .doc(user.uid)
                      .collection('login_history')
                      .orderBy('timestamp', descending: true)
                      .limit(10)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      );
                    }
                    final docs = snapshot.data?.docs ?? [];
                    if (docs.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: Center(
                          child: Text(
                            'No previous login history recorded yet.',
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          ),
                        ),
                      );
                    }
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: docs.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final data = docs[index].data();
                        final rawTs = data['timestamp'];
                        final ts = rawTs is Timestamp
                            ? rawTs.toDate()
                            : rawTs is DateTime
                                ? rawTs
                                : rawTs is String
                                    ? DateTime.tryParse(rawTs)
                                    : null;
                        final platform = data['platform'] ?? 'Web/Desktop';
                        final method = data['authMethod'] ?? 'Google Sign-In';

                        return ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            platform == 'android'
                                ? Icons.phone_android_rounded
                                : platform == 'iOS'
                                    ? Icons.phone_iphone_rounded
                                    : Icons.laptop_mac_rounded,
                            size: 20,
                            color: Colors.blueGrey,
                          ),
                          title: Text(
                            '$method ($platform)',
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            ts != null ? dateFormat.format(ts.toLocal()) : 'Recently',
                            style: const TextStyle(fontSize: 11),
                          ),
                        );
                      },
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onCheckForUpdates(BuildContext context, WidgetRef ref) async {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
            ),
            SizedBox(width: 12),
            Text('Checking for updates…'),
          ],
        ),
        duration: Duration(milliseconds: 1400),
        behavior: SnackBarBehavior.floating,
      ),
    );

    await ref.read(updateServiceProvider.notifier).checkForUpdate(manualCheck: true);

    if (!context.mounted) return;
    final updateState = ref.read(updateServiceProvider);
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();

    if (updateState.status == UpdateStatus.optionalUpdate ||
        updateState.status == UpdateStatus.forceUpdate) {
      if (kIsWeb) {
        messenger.showSnackBar(
          SnackBar(
            content: const Text('✨ A newer web version is available!'),
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'Reload',
              textColor: Colors.amberAccent,
              onPressed: () => reloadAppWeb(),
            ),
          ),
        );
      } else {
        UpdateReminderDialog.checkAndShow(context, ref, force: true);
      }
    } else if (updateState.status == UpdateStatus.checkFailed) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(updateState.errorMessage ?? 'Could not reach update server. Check your connection.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red.shade700,
          action: SnackBarAction(
            label: 'Retry',
            textColor: Colors.white,
            onPressed: () => _onCheckForUpdates(context, ref),
          ),
        ),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(
          content: Text(updateState.errorMessage ?? (kIsWeb ? 'Web portal is running the latest version.' : 'Your Android app is on the latest version!')),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green.shade700,
        ),
      );
    }
  }

  void _showAboutAppDialog(BuildContext context, WidgetRef ref, String ver, String build) {
    final theme = Theme.of(context);
    final lib = ref.read(currentLibraryProvider).value;
    final staff = ref.read(currentStaffProvider).value;
    final canEditProfile = ref.read(canManageSettingsProvider) || staff == null || staff.role == StaffRole.owner;
    final imageProvider = ImageService.getAvatarProvider(lib?.logoUrl, size: 120);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titlePadding: const EdgeInsets.fromLTRB(20, 16, 16, 0),
        contentPadding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
        title: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: imageProvider != null
                  ? Colors.white
                  : theme.colorScheme.primary.withValues(alpha: 0.14),
              backgroundImage: imageProvider,
              child: (imageProvider == null)
                  ? Icon(
                      Icons.local_library_rounded,
                      color: theme.colorScheme.primary,
                      size: 24,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lib?.name.isNotEmpty == true ? lib!.name : 'Study Centre',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    lib?.tagline.isNotEmpty == true ? lib!.tagline : 'Study Library Management System',
                    style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close_rounded),
              tooltip: AppLocalizations.of(context)?.close ?? 'Close',
              onPressed: () => Navigator.pop(ctx),
            ),
          ],
        ),
        content: SizedBox(
          width: math.min(MediaQuery.of(context).size.width - 32, 480),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                // Library Center Profile Card
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (lib?.address.isNotEmpty == true) ...[
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.location_on_outlined, size: 14, color: theme.colorScheme.primary),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                lib!.address,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ],
                      if (lib?.operatingHours.isNotEmpty == true) ...[
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(Icons.access_time_rounded, size: 14, color: theme.colorScheme.primary),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                'Hours: ${lib!.operatingHours}',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ],
                      if (lib?.effectiveFacilities.isNotEmpty == true) ...[
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: lib!.effectiveFacilities.take(5).map((facility) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                facility,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                      if (canEditProfile) ...[
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                            ),
                            icon: const Icon(Icons.edit_outlined, size: 14),
                            label: const Text('Edit Library Profile', style: TextStyle(fontSize: 12)),
                            onPressed: () {
                              Navigator.pop(ctx);
                              context.push(Routes.adminLibraryProfile);
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                // System Specs Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    children: [
                      _buildInfoRow(context, Icons.verified_outlined, 'Version', 'v$ver (Build $build)'),
                      const SizedBox(height: 8),
                      _buildInfoRow(context, Icons.cloud_done_outlined, 'Backend', 'Firebase Cloud Services (Live)'),
                      const SizedBox(height: 8),
                      _buildInfoRow(context, Icons.devices_rounded, 'Platform', _getSafePlatformName()),
                      const SizedBox(height: 8),
                      _buildInfoRow(context, Icons.copyright_rounded, 'Copyright', '© ${DateTime.now().year} ${lib?.name.isNotEmpty == true ? lib!.name : 'Study Library'}'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          TextButton.icon(
            icon: const Icon(Icons.copy_rounded, size: 16),
            label: const Text('Copy Info'),
            onPressed: () {
              final activeLibName = lib?.name.isNotEmpty == true ? lib!.name : 'Study Library';
              Clipboard.setData(ClipboardData(
                text: '$activeLibName\n'
                    'Version: v$ver (Build $build)\n'
                    'Platform: ${_getSafePlatformVersion()}\n'
                    'Library: $activeLibName (ID: ${lib?.id ?? 'N/A'})',
              ));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('App details copied to clipboard'),
                  behavior: SnackBarBehavior.floating,
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              showLicensePage(
                context: context,
                applicationName: lib?.name.isNotEmpty == true ? lib!.name : 'Study Library',
                applicationVersion: 'v$ver (Build $build)',
              );
            },
            child: const Text('Licenses'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showOrganizationDetailsDialog(BuildContext context, dynamic lib) {
    final theme = Theme.of(context);
    final logoProvider = ImageService.getImageProvider(lib?.logoUrl);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        contentPadding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
        title: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: theme.colorScheme.primaryContainer,
              backgroundImage: logoProvider,
              child: logoProvider == null
                  ? Icon(Icons.business_rounded, color: theme.colorScheme.primary, size: 24)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lib?.name.isNotEmpty == true ? lib!.name : 'Study Library',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Organization Profile',
                    style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(),
            if (lib?.address.isNotEmpty == true) ...[
              _buildInfoRow(context, Icons.location_on_outlined, 'Address', lib!.address),
              const SizedBox(height: 8),
            ],
            if (lib?.contact.isNotEmpty == true || lib?.helplineNumber.isNotEmpty == true) ...[
              _buildInfoRow(
                context,
                Icons.phone_outlined,
                'Helpline',
                lib?.effectiveContact.isNotEmpty == true
                    ? lib!.effectiveContact
                    : (lib?.effectiveHelpline ?? ''),
              ),
              const SizedBox(height: 8),
            ],
            if (lib?.email.isNotEmpty == true) ...[
              _buildInfoRow(context, Icons.email_outlined, 'Email', lib!.email),
              const SizedBox(height: 8),
            ],
            if (lib?.operatingHours.isNotEmpty == true) ...[
              _buildInfoRow(context, Icons.access_time_rounded, 'Hours', lib!.operatingHours),
              const SizedBox(height: 8),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.push(Routes.adminLibraryProfile);
            },
            child: const Text('Edit Profile'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _editDeveloperEmail(BuildContext context, String libraryId, String currentEmail) async {
    final controller = TextEditingController(text: currentEmail);
    final formKey = GlobalKey<FormState>();

    final updated = await showDialog<String>(
      context: context,
      builder: (dlgCtx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.edit_note_rounded, size: 22),
            SizedBox(width: 8),
            Text('Developer Support Email', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Enter the developer or platform support email for receiving bug reports and inquiries:',
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: controller,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Developer Support Email *',
                  hintText: 'e.g. support@example.com',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Please enter a valid email address';
                  }
                  if (!val.contains('@') || !val.contains('.')) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dlgCtx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(dlgCtx, controller.text.trim());
              }
            },
            child: const Text('Save Email'),
          ),
        ],
      ),
    );

    if (updated != null && updated.isNotEmpty && context.mounted) {
      try {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('settings')
            .doc('support')
            .set({
          'developerEmail': updated,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .set({
          'developerEmail': updated,
        }, SetOptions(merge: true));

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Developer support email updated to $updated'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e, actionContext: 'auth'))),
          );
        }
      }
    }
  }

  void _showSupportDialog(BuildContext context, WidgetRef ref, String ver, String build) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Consumer(
        builder: (context, ref, _) {
          final lib = ref.watch(currentLibraryProvider).value;
          final staff = ref.watch(currentStaffProvider).value;
          final canEditSupport = ref.watch(canManageSettingsProvider) || staff == null || staff.role == StaffRole.owner;
          final helpline = lib?.effectiveContact.isNotEmpty == true
              ? lib!.effectiveContact
              : (lib?.effectiveHelpline ?? '');
          final whatsapp = lib?.whatsappNumber.isNotEmpty == true
              ? lib!.whatsappNumber
              : helpline;
          final hours = lib?.operatingHours.isNotEmpty == true
              ? lib!.operatingHours
              : '6:00 AM – 11:00 PM';

          return SafeArea(
            child: Center(
              heightFactor: 1.0,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 540),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  child: SingleChildScrollView(
                    child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.support_agent_rounded, color: theme.colorScheme.primary, size: 26),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Support & Help Desk',
                                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                lib?.name.isNotEmpty == true ? lib!.name : 'Facility & Technical Assistance',
                                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Facility Help Desk Section
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.storefront_rounded, size: 18, color: theme.colorScheme.primary),
                              const SizedBox(width: 8),
                              Text(
                                'Library Member Help Desk',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'Live Desk',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(Icons.access_time_rounded, size: 14, color: theme.colorScheme.onSurfaceVariant),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Desk Hours: $hours',
                                  style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              if (helpline.isNotEmpty)
                                Expanded(
                                  child: OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    ),
                                    icon: const Icon(Icons.phone_outlined, size: 18),
                                    label: const Text('Call Desk', style: TextStyle(fontSize: 13)),
                                    onPressed: () async {
                                      final uri = Uri.parse('tel:$helpline');
                                      if (await canLaunchUrl(uri)) await launchUrl(uri);
                                    },
                                  ),
                                ),
                              if (helpline.isNotEmpty && whatsapp.isNotEmpty)
                                const SizedBox(width: 10),
                              if (whatsapp.isNotEmpty)
                                Expanded(
                                  child: FilledButton.icon(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: const Color(0xFF25D366),
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    ),
                                    icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
                                    label: const Text('WhatsApp', style: TextStyle(fontSize: 13)),
                                    onPressed: () async {
                                      final cleanNum = whatsapp.replaceAll(RegExp(r'[^0-9]'), '');
                                      final msg = Uri.encodeComponent('Hello ${lib?.name ?? 'Library'}, I need assistance.');
                                      final uri = Uri.parse('https://wa.me/$cleanNum?text=$msg');
                                      if (await canLaunchUrl(uri)) await launchUrl(uri);
                                    },
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 8,
                            children: [
                              TextButton.icon(
                                style: TextButton.styleFrom(
                                  visualDensity: VisualDensity.compact,
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                ),
                                icon: const Icon(Icons.star_rounded, size: 15, color: Color(0xFFF59E0B)),
                                label: const Text('Rate Support', style: TextStyle(fontSize: 11.5)),
                                onPressed: () {
                                  Navigator.pop(ctx);
                                  OwnerFeedbackDialog.show(context);
                                },
                              ),
                              if (canEditSupport)
                                TextButton.icon(
                                  style: TextButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                  ),
                                  icon: const Icon(Icons.edit_outlined, size: 14),
                                  label: const Text('Edit Help Desk Details', style: TextStyle(fontSize: 11)),
                                  onPressed: () {
                                    Navigator.pop(ctx);
                                    context.push(Routes.adminLibraryProfile);
                                  },
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Technical Support Section
                    StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                      stream: (lib?.id != null && lib!.id.isNotEmpty)
                          ? FirebaseFirestore.instance
                              .collection('libraries')
                              .doc(lib.id)
                              .collection('settings')
                              .doc('support')
                              .snapshots()
                              .handleError((e) {
                                if (kDebugMode) {
                                  debugPrint('[SupportSettings] stream error: $e');
                                }
                              })
                          : const Stream<DocumentSnapshot<Map<String, dynamic>>>.empty().asBroadcastStream(),
                      builder: (context, supportSnap) {
                        final devEmail = supportSnap.data?.data()?['developerEmail'] as String? ??
                            (lib?.email.isNotEmpty == true ? lib!.email : 'support@studylibrary.app');

                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.terminal_rounded, size: 18, color: theme.colorScheme.secondary),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Platform & Bug Support',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: theme.colorScheme.secondary,
                                    ),
                                  ),
                                  const Spacer(),
                                  if (canEditSupport)
                                    TextButton.icon(
                                      style: TextButton.styleFrom(
                                        visualDensity: VisualDensity.compact,
                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                      ),
                                      icon: const Icon(Icons.edit_outlined, size: 14),
                                      label: const Text('Edit Email', style: TextStyle(fontSize: 11)),
                                      onPressed: () {
                                        if (lib?.id != null) {
                                          _editDeveloperEmail(context, lib!.id, devEmail);
                                        }
                                      },
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                                leading: Icon(Icons.email_outlined, color: theme.colorScheme.primary),
                                title: const Text('Email Developer Support', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                                subtitle: Text(devEmail, style: const TextStyle(fontSize: 12)),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (canEditSupport)
                                      IconButton(
                                        icon: const Icon(Icons.edit_outlined, size: 18),
                                        tooltip: 'Edit Support Email',
                                        onPressed: () {
                                          if (lib?.id != null) {
                                            _editDeveloperEmail(context, lib!.id, devEmail);
                                          }
                                        },
                                      ),
                                    IconButton(
                                      icon: const Icon(Icons.send_rounded, size: 18),
                                      tooltip: 'Send Email',
                                      onPressed: () async {
                                        final subj = Uri.encodeComponent('Support Request - v$ver (Build $build)');
                                        final body = Uri.encodeComponent(
                                          'Library: ${lib?.name ?? 'N/A'} (ID: ${lib?.id ?? 'N/A'})\nPlatform: ${_getSafePlatformVersion()}',
                                        );
                                        final uri = Uri.parse('mailto:$devEmail?subject=$subj&body=$body');
                                        if (await canLaunchUrl(uri)) await launchUrl(uri);
                                      },
                                    ),
                                  ],
                                ),
                                onTap: () async {
                                  final subj = Uri.encodeComponent('Support Request - v$ver (Build $build)');
                                  final body = Uri.encodeComponent(
                                    'Library: ${lib?.name ?? 'N/A'} (ID: ${lib?.id ?? 'N/A'})\nPlatform: ${_getSafePlatformVersion()}',
                                  );
                                  final uri = Uri.parse('mailto:$devEmail?subject=$subj&body=$body');
                                  if (await canLaunchUrl(uri)) await launchUrl(uri);
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
              ),
            ),
          );
        },
      ),
    );
  }

  static Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: theme.textTheme.bodySmall?.copyWith(fontSize: 12),
              children: [
                TextSpan(
                  text: '$label: ',
                  style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface),
                ),
                TextSpan(
                  text: value,
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showCancellationPolicyDialog(BuildContext context, WidgetRef ref) async {
    final user = FirebaseAuth.instance.currentUser;
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    double fee = 100.0;
    int minFreezeDays = 10;
    bool autoRelease = true;

    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('settings')
          .doc('cancellation_policy')
          .get();
      if (doc.exists && doc.data() != null) {
        final d = doc.data()!;
        fee = (d['cancellationFee'] as num?)?.toDouble() ?? 100.0;
        minFreezeDays = (d['minFreezeDays'] as num?)?.toInt() ?? 10;
        autoRelease = d['autoReleaseSeat'] as bool? ?? true;
      }
    } catch (_) {}

    if (!context.mounted) return;

    final feeCtrl = TextEditingController(text: fee.toStringAsFixed(0));
    final minFreezeCtrl = TextEditingController(text: minFreezeDays.toString());

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) {
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.red.shade50,
                  child: const Icon(Icons.assignment_return_rounded, color: Colors.red),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Cancellation & Exit Policy',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: SizedBox(
                width: math.min(MediaQuery.of(context).size.width - 32, 440),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Configure how refunds, early seat exits, and study vacation freezes are processed for your library.',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: feeCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: false),
                      decoration: InputDecoration(
                        labelText: 'Processing / Seat Cancellation Fee (₹)',
                        hintText: 'e.g. 100',
                        prefixIcon: const Icon(Icons.currency_rupee_rounded),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        helperText: 'Deducted from gross refund during mid-cycle exits',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: minFreezeCtrl,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Minimum Study Freeze Days',
                        hintText: 'e.g. 10',
                        prefixIcon: const Icon(Icons.ac_unit_rounded),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        helperText: 'Minimum consecutive vacation days required to extend validity',
                      ),
                    ),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Auto-release seat on exit', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                      subtitle: const Text('Instantly marks the desk as vacant when student early exit is confirmed', style: TextStyle(fontSize: 11.5, color: Colors.grey)),
                      value: autoRelease,
                      onChanged: (val) => setDlgState(() => autoRelease = val),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFEF4444),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.check_rounded, size: 18),
                label: const Text('Save Policy'),
                onPressed: () async {
                  final newFee = double.tryParse(feeCtrl.text.trim()) ?? fee;
                  final newMinFreeze = int.tryParse(minFreezeCtrl.text.trim()) ?? minFreezeDays;
                  try {
                    await FirebaseFirestore.instance
                        .collection('libraries')
                        .doc(libraryId)
                        .collection('settings')
                        .doc('cancellation_policy')
                        .set({
                      'cancellationFee': newFee,
                      'minFreezeDays': newMinFreeze,
                      'autoReleaseSeat': autoRelease,
                      'updatedAt': FieldValue.serverTimestamp(),
                      'updatedBy': user?.email ?? 'admin',
                    }, SetOptions(merge: true));

                    AuditLogger().log(
                      action: AuditAction.updated,
                      entityType: AuditEntity.settings,
                      libraryId: libraryId,
                      entityId: 'cancellation_policy',
                      entityName: 'Cancellation & Study Freeze Policy',
                      summary:
                          'Updated Cancellation Policy (Fee: ₹${newFee.toStringAsFixed(0)}, Min Freeze: ${newMinFreeze}d, Auto-release: $autoRelease)',
                      details: {
                        'cancellationFee': newFee,
                        'minFreezeDays': newMinFreeze,
                        'autoReleaseSeat': autoRelease,
                      },
                    ).ignore();

                    if (context.mounted) {
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Cancellation & study freeze policy updated ✓'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e)), backgroundColor: Colors.red),
                      );
                    }
                  }
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showSoundboxSettingsDialog(BuildContext context, WidgetRef ref) async {
    final soundbox = ref.read(soundboxServiceProvider);
    final libId = ref.read(currentLibraryIdProvider) ?? '';
    final libName = ref.read(currentLibraryProvider).value?.name ?? 'Study Centre';
    if (libId.isNotEmpty) {
      await soundbox.syncFromLibrary(libId);
    }
    if (!context.mounted) return;
    bool enabled = soundbox.isEnabled;
    String activeLang = soundbox.language;
    bool privacyMode = soundbox.isPrivacyMode;
    bool chimeOnly = soundbox.isChimeOnly;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (dialogCtx, setDlgState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          contentPadding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          title: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFF059669).withValues(alpha: 0.15),
                child: const Icon(Icons.speaker_phone_rounded, color: Color(0xFF059669), size: 22),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Soundbox Counter Alerts',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Paytm / PhonePe audio feedback',
                      style: TextStyle(fontSize: 11.5, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Plays a melodic electronic chime and speaks a clear verbal confirmation whenever a fee is recorded at the reception desk.',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Theme.of(dialogCtx).colorScheme.onSurfaceVariant,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 16),
                SwitchListTile.adaptive(
                  value: enabled,
                  contentPadding: EdgeInsets.zero,
                  activeTrackColor: const Color(0xFF059669),
                  title: const Text('Enable Soundbox Audio', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                  subtitle: const Text('Plays chime & voice readout on payment', style: TextStyle(fontSize: 11)),
                  onChanged: (val) async {
                    setDlgState(() => enabled = val);
                    await soundbox.setEnabled(val);
                    if (libId.isNotEmpty) await soundbox.saveToLibrary(libId);
                  },
                ),
                SwitchListTile.adaptive(
                  value: privacyMode,
                  contentPadding: EdgeInsets.zero,
                  activeTrackColor: const Color(0xFF059669),
                  title: const Text('Privacy Mode (Amount Only)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                  subtitle: const Text('Omit student name & desk number at crowded counters', style: TextStyle(fontSize: 11)),
                  onChanged: (enabled && !chimeOnly)
                      ? (val) async {
                          setDlgState(() => privacyMode = val);
                          await soundbox.setPrivacyMode(val);
                          if (libId.isNotEmpty) await soundbox.saveToLibrary(libId);
                        }
                      : null,
                ),
                SwitchListTile.adaptive(
                  value: chimeOnly,
                  contentPadding: EdgeInsets.zero,
                  activeTrackColor: const Color(0xFF059669),
                  title: const Text('Chime-Only Mode', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                  subtitle: const Text('Play ascending chime without spoken voice', style: TextStyle(fontSize: 11)),
                  onChanged: enabled
                      ? (val) async {
                          setDlgState(() => chimeOnly = val);
                          await soundbox.setChimeOnly(val);
                          if (libId.isNotEmpty) await soundbox.saveToLibrary(libId);
                        }
                      : null,
                ),
                const Divider(height: 20),
                const Text(
                  'Announcement Language',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('English (en-IN)'),
                      selected: activeLang == 'en',
                      onSelected: (enabled && !chimeOnly)
                          ? (sel) async {
                                if (sel) {
                                  setDlgState(() => activeLang = 'en');
                                  await soundbox.setLanguage('en');
                                  if (libId.isNotEmpty) await soundbox.saveToLibrary(libId);
                                }
                            }
                          : null,
                    ),
                    ChoiceChip(
                      label: const Text('हिन्दी (Hindi)'),
                      selected: activeLang == 'hi',
                      onSelected: (enabled && !chimeOnly)
                          ? (sel) async {
                                if (sel) {
                                  setDlgState(() => activeLang = 'hi');
                                  await soundbox.setLanguage('hi');
                                  if (libId.isNotEmpty) await soundbox.saveToLibrary(libId);
                                }
                            }
                          : null,
                    ),
                    ChoiceChip(
                      label: const Text('मराठी (Marathi)'),
                      selected: activeLang == 'mr',
                      onSelected: (enabled && !chimeOnly)
                          ? (sel) async {
                                if (sel) {
                                  setDlgState(() => activeLang = 'mr');
                                  await soundbox.setLanguage('mr');
                                  if (libId.isNotEmpty) await soundbox.saveToLibrary(libId);
                                }
                            }
                          : null,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.record_voice_over_rounded, size: 16, color: Color(0xFF059669)),
                          const SizedBox(width: 6),
                          Text(
                            'Live Spoken Preview ($activeLang):',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: Color(0xFF0F172A)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        soundbox.formatAnnouncement(
                          amount: 700,
                          studentName: 'Ashish Wagesh Chaudhari',
                          seatLabel: '14',
                          libraryName: libName,
                          languageOverride: activeLang,
                        ),
                        style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Color(0xFF334155)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.music_note_rounded, size: 16),
                        label: const Text('Test Chime'),
                        onPressed: () => soundbox.playChime(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF059669)),
                        icon: const Icon(Icons.volume_up_rounded, size: 16),
                        label: const Text('Test ₹500'),
                        onPressed: () => soundbox.testAnnouncement(activeLang, libraryName: libName),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddBranchDialog(BuildContext context, LibraryModel? activeLib) {
    BranchSetupWizardSheet.show(context, activeLib);
  }
}


class _QuickLaunchCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickLaunchCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.15 : 0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: isDark ? 0.35 : 0.2)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Cozy3DIconBadge(
              icon: icon,
              color: color,
              size: 36,
              iconSize: 18,
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11,
                color: isDark ? Colors.white : color,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 9,
                color: isDark ? Colors.white60 : Colors.grey.shade600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
