import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../config/tenant_config.dart';
import 'page_transitions.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/models/plan_model.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';
import 'package:study_library/features/dashboard/presentation/screens/finance_hub_screen.dart'
    deferred as deferred_finance_hub;
import '../../features/students/presentation/screens/edit_student_screen.dart';
import '../../features/students/presentation/screens/bulk_import_screen.dart';
import 'admin_shell.dart';
import 'student_shell.dart';

import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/biometric_lock_screen.dart';
import '../../features/auth/presentation/screens/access_restricted_screen.dart';
import '../../features/auth/presentation/screens/admin_whitelist_screen.dart'
    deferred as deferred_admin_whitelist;
import '../../features/onboarding/presentation/screens/setup_wizard_screen.dart'
    deferred as deferred_setup_wizard;

import '../../features/dashboard/presentation/screens/admin_dashboard_screen.dart';
import '../../features/seats/presentation/screens/seat_map_screen.dart';
import '../../features/students/presentation/screens/student_list_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';

import '../../features/seats/presentation/screens/add_section_screen.dart';
import '../../features/seats/presentation/screens/section_detail_screen.dart';
import '../../features/students/presentation/screens/add_student_screen.dart';
// import '../../features/students/presentation/screens/bulk_import_screen.dart';
import '../../features/students/presentation/screens/student_detail_screen.dart';
import '../../features/students/presentation/screens/student_history_screen.dart'
    deferred as deferred_student_history;
import '../../features/plans/presentation/screens/plan_list_screen.dart';
import '../../features/plans/presentation/screens/add_plan_screen.dart';
import '../../features/payments/presentation/screens/record_payment_screen.dart';
import '../../features/receipts/presentation/screens/receipt_list_screen.dart'
    deferred as deferred_receipt_list;
import '../../features/receipts/presentation/screens/receipt_preview_screen.dart'
    deferred as deferred_receipt_preview;
import '../../features/receipts/presentation/screens/receipt_verification_screen.dart'
    deferred as deferred_receipt_verify;
import '../../features/receipts/presentation/screens/generate_receipt_screen.dart'
    deferred as deferred_generate_receipt;
import '../../features/settings/presentation/screens/receipt_template_screen.dart'
    deferred as deferred_receipt_template;
import '../../features/settings/presentation/screens/message_template_studio_screen.dart'
    deferred as deferred_message_studio;
import '../../features/requests/presentation/screens/request_list_screen.dart'
    deferred as deferred_request_list;
import '../../features/requests/presentation/screens/request_detail_screen.dart'
    deferred as deferred_request_detail;
import '../../features/announcements/presentation/screens/announcement_list_screen.dart';
import '../../features/holidays/presentation/screens/holiday_calendar_screen.dart';
import '../../features/feedback/presentation/screens/feedback_list_screen.dart';
import '../../features/settings/presentation/screens/library_profile_screen.dart';
import '../../features/settings/presentation/screens/form_customizer_screen.dart'
    deferred as deferred_form_customizer;
import '../../features/settings/presentation/screens/payment_methods_screen.dart'
    deferred as deferred_payment_methods;
import '../../features/settings/presentation/screens/communications_hub_screen.dart'
    deferred as deferred_communications_hub;
import '../../features/backup/presentation/screens/backup_restore_screen.dart'
    deferred as deferred_backup;
import '../../features/sentinel/presentation/screens/sentinel_diagnostic_screen.dart'
    deferred as deferred_sentinel;
import '../../features/audit_log/presentation/screens/audit_log_screen.dart'
    deferred as deferred_audit_log;
import '../../features/recycle_bin/presentation/screens/recycle_bin_screen.dart'
    deferred as deferred_recycle_bin;
import '../../features/settings/presentation/screens/system_safety_hub_screen.dart'
    deferred as deferred_safety_hub;
import '../../features/settings/presentation/screens/policies_hub_screen.dart'
    deferred as deferred_policies_hub;
import '../../features/waiting_list/presentation/screens/waiting_list_screen.dart'
    deferred as deferred_waiting_list;
import '../../features/staff/presentation/screens/staff_list_screen.dart'
    deferred as deferred_staff_list;
import '../../features/qr_share/presentation/screens/qr_share_screen.dart'
    deferred as deferred_qr_share;
import '../../features/admin_qr/presentation/screens/admin_qr_scanner_screen.dart'
    deferred as deferred_qr_scanner;
import '../../features/settings/presentation/screens/id_card_customizer_screen.dart'
    deferred as deferred_id_customizer;

import '../../features/student_app/presentation/screens/student_home_screen.dart';
import '../../features/student_app/presentation/screens/my_membership_screen.dart';
import '../../features/student_app/presentation/screens/my_receipts_screen.dart';
import '../../features/student_app/presentation/screens/my_profile_screen.dart';
import '../../features/student_app/presentation/screens/my_payment_history_screen.dart';

import '../../features/registration/presentation/screens/student_registration_wizard.dart';
import '../../features/student_app/presentation/screens/student_feedback_screen.dart';
import '../../features/student_app/presentation/screens/renew_plan_screen.dart';
import '../../features/student_app/presentation/screens/my_id_card_screen.dart';
import '../../features/student_app/presentation/screens/student_seat_map_screen.dart';
import '../../features/student_app/presentation/screens/student_announcements_screen.dart';
import '../../features/id_cards/presentation/screens/id_card_preview_screen.dart'
    deferred as deferred_id_card_preview;
import '../../features/students/presentation/providers/student_providers.dart';
import '../../features/settings/presentation/screens/account_deletion_screen.dart'
    deferred as deferred_account_deletion;
import 'package:study_library/features/legal/presentation/screens/onboarding_consent_screen.dart';
import 'package:study_library/features/legal/presentation/screens/terms_screen.dart'
    deferred as deferred_terms;
import 'package:study_library/features/legal/presentation/screens/privacy_policy_screen.dart'
    deferred as deferred_privacy_policy;
import 'package:study_library/features/onboarding/presentation/screens/public_library_micro_site_screen.dart';
import 'package:study_library/features/onboarding/presentation/screens/public_pricing_contracts_screen.dart'
    deferred as deferred_public_pricing;
import 'package:study_library/features/onboarding/presentation/screens/public_system_showcase_screen.dart'
    deferred as deferred_public_showcase;
import 'package:study_library/features/onboarding/presentation/screens/live_demo_preview_screen.dart'
    deferred as deferred_live_demo;
import '../widgets/not_found_screen.dart';

class Routes {
  static const splash = '/splash';
  static const consent = '/consent';
  static const login = '/login';
  static const biometricLock = '/biometric-lock';
  static const setupWizard = '/setup-wizard';
  static const accessRestricted = '/access-restricted';
  static const terms = '/terms';
  static const privacyPolicy = '/privacy-policy';
  static const exploreLibrary = '/explore';
  static const publicPlans = '/plans';
  static const publicFeatures = '/features';
  static const liveDemo = '/demo';
  static const notFound = '/404';

  // Admin routes
  static const adminHome = '/admin/home';
  static const adminSeats = '/admin/seats';
  static const adminStudents = '/admin/students';
  static const adminMore = '/admin/more';
  
  static const adminSeatsSection = '/admin/seats/section/:id';
  static const adminSeatsAddSection = '/admin/seats/add-section';
  
  static const adminStudentDetail = '/admin/students/:id';
  static const adminStudentAdd = '/admin/students/add';
  static const adminStudentEdit = '/admin/students/:id/edit';
  static const adminStudentHistory = '/admin/students/:id/history';
  static const adminStudentImport = '/admin/students/import';
  static const adminStudentIdCard = '/admin/students/:id/id-card';
  
  static const adminPlans = '/admin/plans';
  static const adminPlanAdd = '/admin/plans/add';
  static const adminPlanEdit = '/admin/plans/:id/edit';
  
  static const adminRecordPayment = '/admin/payments/record/:studentId';
  
  static const adminReceipts = '/admin/receipts';
  static const adminExpenses = '/admin/expenses';
  static const adminRevenue = '/admin/revenue';
  static const adminGenerateReceipt = '/admin/receipts/generate/:studentId';
  static const adminReceiptTemplate = '/admin/receipts/template';
  static const adminMessageTemplates = '/admin/settings/message-templates';
  static const adminIdCardTemplate = '/admin/settings/id-card-template';
  static const adminReceiptPreview = '/admin/receipts/:id';
  static const verifyReceipt = '/verify';
  
  static const adminRequests = '/admin/requests';
  static const adminRequestDetail = '/admin/requests/:id';
  
  static const adminAnnouncements = '/admin/announcements';
  static const adminHolidays = '/admin/holidays';
  static const adminFeedback = '/admin/feedback';
  
  static const adminSettings = '/admin/settings';
  static const adminLibraryProfile = '/admin/settings/library-profile';
  static const adminFormCustomizer = '/admin/settings/form-customizer';
  static const adminPaymentMethods = '/admin/settings/payment-methods';
  static const adminCommunications = '/admin/settings/communications';
  static const adminNotifications = '/admin/settings/notifications';
  static const adminMessaging = '/admin/settings/messaging';
  static const adminRules = '/admin/settings/rules';
  static const adminWaitingList = '/admin/settings/waiting-list';
  static const adminWaitingQueue = '/admin/waiting-queue';
  static const adminGracePeriod = '/admin/settings/grace-period';
  static const adminQrShare = '/admin/qr-share';
  static const adminQrScanner = '/admin/qr-scanner';
  static const adminWhitelist = '/admin/settings/admin-whitelist';
  static const adminStaff = '/admin/settings/staff';
  
  static const adminBackup = '/admin/backup';
  static const adminMaintenance = '/admin/maintenance';
  static const sentinelDiagnostics = '/admin/sentinel';
  static const adminSafetyHub = '/admin/safety-hub';
  static const adminDataExport = '/admin/data-export';
  static const adminAuditLog = '/admin/audit-log';
  static const adminRecycleBin = '/admin/recycle-bin';

  // Student routes
  static const studentHome = '/student/home';
  static const studentMembership = '/student/membership';
  static const studentReceipts = '/student/receipts';
  static const studentProfile = '/student/profile';
  static const studentPaymentHistory = '/student/payment-history';
  
  static const studentRegister = '/student/register';
  static const studentSeatMap = '/student/seat-map';
  static const studentFeedback = '/student/feedback';
  static const studentRenew = '/student/renew';
  static const studentIdCard = '/student/id-card';
  static const studentAnnouncements = '/student/announcements';
  static const accountDeletion = '/student/account-deletion';
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();
GlobalKey<NavigatorState> get rootNavigatorKey => _rootNavigatorKey;

/// Deep-link helper for notification tap routing directly to designated screen
void navigateViaRoot(String route) {
  final ctx = _rootNavigatorKey.currentContext;
  if (ctx != null && ctx.mounted) {
    ctx.push(route);
  }
}
final _studentShellNavigatorKey = GlobalKey<NavigatorState>();

class _RouterRefreshNotifier extends ChangeNotifier {
  void refresh() => notifyListeners();
}

final appRouterProvider = Provider<GoRouter>((ref) {
  // Keep GoRouter instance persistent across role/permission updates so users
  // are never bounced back to Routes.splash mid-flow.
  final refreshNotifier = _RouterRefreshNotifier();
  ref.listen<AppUserRole>(userRoleProvider, (_, _) => refreshNotifier.refresh());
  ref.listen<bool>(canViewRevenueProvider, (_, _) => refreshNotifier.refresh());
  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: Routes.splash,
    refreshListenable: refreshNotifier,
    errorBuilder: (context, state) => NotFoundScreen(
      uri: state.uri,
      error: state.error,
    ),
    // ── Security: Role-based redirect guard ─────────────────────────────────
    redirect: (context, state) {
      final role = ref.read(userRoleProvider);
      final canViewRevenue = ref.read(canViewRevenueProvider);
      final uri = state.uri;
      final rawPath = uri.path;

      // Normalize if path starts with root or '/app'
      if (rawPath == '/' || rawPath.isEmpty || rawPath == '/app' || rawPath == '/app/') {
        return Routes.splash;
      }
      if (rawPath.startsWith('/app/')) {
        final stripped = rawPath.substring(4);
        final query = uri.hasQuery ? '?${uri.query}' : '';
        return '$stripped$query';
      }
      if (rawPath == '/privacy') {
        final query = uri.hasQuery ? '?${uri.query}' : '';
        return '${Routes.privacyPolicy}$query';
      }
      if (rawPath == '/pricing' && TenantConfig.isDemoMode) {
        final query = uri.hasQuery ? '?${uri.query}' : '';
        return '${Routes.publicPlans}$query';
      }

      final path = uri.toString();

      // Public routes — always accessible
      final publicRoutes = [
        Routes.splash,
        Routes.consent,
        Routes.login,
        Routes.terms,
        Routes.privacyPolicy,
        Routes.exploreLibrary,
        Routes.publicPlans,
        Routes.publicFeatures,
        Routes.liveDemo,
        Routes.biometricLock,
        Routes.accessRestricted,
        Routes.studentRegister,
        Routes.verifyReceipt,
        Routes.notFound,
      ];
      // LibSpace SaaS Sales Plans & Features Showcase are strictly for Demo App only.
      // Client apps' own plans belong to their students (/explore), never SaaS sales.
      if (!TenantConfig.isDemoMode &&
          (path == Routes.publicPlans ||
              path.startsWith('${Routes.publicPlans}/') ||
              path == Routes.publicFeatures ||
              path.startsWith('${Routes.publicFeatures}/'))) {
        return Routes.exploreLibrary;
      }

      // Enforce LibSpace HQ enablePublicMicroSite flag BEFORE publicRoutes early-return
      if ((rawPath == Routes.exploreLibrary || rawPath.startsWith('${Routes.exploreLibrary}/')) &&
          !(ref.read(currentLibraryProvider).value?.isFeatureEnabled('enablePublicMicroSite') ?? true)) {
        return role == AppUserRole.admin ? Routes.adminHome : Routes.login;
      }

      if (publicRoutes.any((r) => path == r || path.startsWith(r))) {
        return null; // allow
      }

      // Setup wizard route — strictly restricted from student access
      if (path == Routes.setupWizard || path.startsWith(Routes.setupWizard)) {
        if (role == AppUserRole.student) {
          return Routes.studentHome;
        }
        final user = FirebaseAuth.instance.currentUser;
        if (user == null) return Routes.login;
        return null;
      }

      // Admin-only routes
      if (path.startsWith('/admin/')) {
        if (role == AppUserRole.student) {
          return Routes.accessRestricted;
        }
        if (role == AppUserRole.none) {
          final user = FirebaseAuth.instance.currentUser;
          if (user == null) return Routes.login;
          // While role is resolving, allow splash/admin to continue without false denial
          return null;
        }
      }

      // Student-only routes
      if (path.startsWith('/student/')) {
        // Registration wizard is always accessible for prospective students
        if (path == Routes.studentRegister || path.startsWith(Routes.studentRegister)) {
          return null;
        }
        if (role == AppUserRole.admin) {
          return Routes.accessRestricted;
        }
        if (role == AppUserRole.none) {
          final user = FirebaseAuth.instance.currentUser;
          if (user == null) return Routes.login;
          return null;
        }
      }

      // Staff permission & SaaS feature flag guards
      final cleanPath = state.uri.path;
      final activeLib = ref.read(currentLibraryProvider).value;
      bool featureOn(String key) => activeLib?.isFeatureEnabled(key) ?? true;

      if (cleanPath == Routes.adminRevenue &&
          (!canViewRevenue || !featureOn('enableRevenueDashboard'))) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminExpenses &&
          (!canViewRevenue || !featureOn('enableExpenses'))) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminIdCardTemplate && !featureOn('enableCustomIdTemplate')) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminReceiptTemplate && !featureOn('enableCustomReceiptTemplate')) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminAnnouncements && !featureOn('enableAnnouncements')) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminHolidays && !featureOn('enableHolidays')) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminFeedback && !featureOn('enableFeedback')) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminStudentImport &&
          (!ref.read(canManageStudentsProvider) ||
              !featureOn('enableBulkImport') ||
              !featureOn('enableCsvBulkImport'))) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminQrScanner && !featureOn('enableQrScan')) {
        return Routes.adminHome;
      }
      if ((cleanPath == Routes.adminWaitingQueue || cleanPath == Routes.adminWaitingList) &&
          !featureOn('enableWaitingList')) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminDataExport &&
          (!ref.read(canExportDataProvider) ||
              !featureOn('enableDataExport') ||
              !featureOn('enableCsvExport'))) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminStaff && !featureOn('enableStaffRbac')) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminMessageTemplates && !featureOn('enableWhatsappStudio')) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminRecycleBin &&
          (!ref.read(canDeleteStudentsProvider) || !featureOn('enableRecycleBin'))) {
        return Routes.adminHome;
      }
      if ((cleanPath == Routes.adminPlans || cleanPath == Routes.adminPlanAdd) &&
          !ref.read(canManagePlansProvider)) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminRequests && !ref.read(canManageRequestsProvider)) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminAuditLog && !ref.read(canViewAuditLogProvider)) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminSettings && !ref.read(canManageSettingsProvider)) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminStudentAdd && !ref.read(canManageStudentsProvider)) {
        return Routes.adminHome;
      }
      if (cleanPath == Routes.adminSeatsAddSection && !ref.read(canManageSeatsProvider)) {
        return Routes.adminHome;
      }

      return null; // allow
    },
    routes: [
      // ── Web Base Path Normalization & Wildcard Aliases ─────────────────────
      // Transparently maps '/', '/app', and multi-segment '/app/*' paths into the application route hierarchy
      GoRoute(
        path: '/',
        redirect: (context, state) => Routes.splash,
      ),
      GoRoute(
        path: '/app',
        redirect: (context, state) => Routes.splash,
      ),
      GoRoute(
        path: '/app/login',
        redirect: (context, state) => Routes.login,
      ),
      GoRoute(
        path: '/app/splash',
        redirect: (context, state) => Routes.splash,
      ),
      GoRoute(
        path: '/app/:p1',
        redirect: (context, state) {
          final p1 = state.pathParameters['p1'] ?? '';
          final q = state.uri.hasQuery ? '?${state.uri.query}' : '';
          return '/$p1$q';
        },
      ),
      GoRoute(
        path: '/app/:p1/:p2',
        redirect: (context, state) {
          final p1 = state.pathParameters['p1'] ?? '';
          final p2 = state.pathParameters['p2'] ?? '';
          final q = state.uri.hasQuery ? '?${state.uri.query}' : '';
          return '/$p1/$p2$q';
        },
      ),
      GoRoute(
        path: '/app/:p1/:p2/:p3',
        redirect: (context, state) {
          final p1 = state.pathParameters['p1'] ?? '';
          final p2 = state.pathParameters['p2'] ?? '';
          final p3 = state.pathParameters['p3'] ?? '';
          final q = state.uri.hasQuery ? '?${state.uri.query}' : '';
          return '/$p1/$p2/$p3$q';
        },
      ),
      GoRoute(
        path: '/app/:p1/:p2/:p3/:p4',
        redirect: (context, state) {
          final p1 = state.pathParameters['p1'] ?? '';
          final p2 = state.pathParameters['p2'] ?? '';
          final p3 = state.pathParameters['p3'] ?? '';
          final p4 = state.pathParameters['p4'] ?? '';
          final q = state.uri.hasQuery ? '?${state.uri.query}' : '';
          return '/$p1/$p2/$p3/$p4$q';
        },
      ),
      GoRoute(
        path: Routes.notFound,
        pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
          state: state,
          child: NotFoundScreen(uri: state.uri, error: state.error),
        ),
      ),
      GoRoute(
        path: Routes.splash,
        pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
          state: state, child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: Routes.consent,
        pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
          state: state, child: const OnboardingConsentScreen(),
        ),
      ),
      GoRoute(
        path: Routes.login,
        pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
          state: state, child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: Routes.biometricLock,
        pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
          state: state, child: const BiometricLockScreen(),
        ),
      ),
      GoRoute(
        path: Routes.setupWizard,
        pageBuilder: (context, state) => AppPageTransitions.slideUp(
          state: state,
          child: _DeferredRouteLoader(
            loadLibrary: deferred_setup_wizard.loadLibrary,
            builder: () => deferred_setup_wizard.SetupWizardScreen(),
          ),
        ),
      ),
      GoRoute(
        path: Routes.accessRestricted,
        pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
          state: state, child: const AccessRestrictedScreen(),
        ),
      ),
      GoRoute(
        path: Routes.terms,
        pageBuilder: (context, state) => AppPageTransitions.slideRight(
          state: state,
          child: _DeferredRouteLoader(
            loadLibrary: deferred_terms.loadLibrary,
            builder: () => deferred_terms.TermsScreen(
              libraryId: (state.extra as String?) ?? state.uri.queryParameters['libraryId'],
            ),
          ),
        ),
      ),
      GoRoute(
        path: Routes.privacyPolicy,
        pageBuilder: (context, state) => AppPageTransitions.slideRight(
          state: state,
          child: _DeferredRouteLoader(
            loadLibrary: deferred_privacy_policy.loadLibrary,
            builder: () => deferred_privacy_policy.PrivacyPolicyScreen(
              libraryId: (state.extra as String?) ?? state.uri.queryParameters['libraryId'],
            ),
          ),
        ),
      ),
      GoRoute(
        path: Routes.exploreLibrary,
        pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
          state: state,
          child: const PublicLibraryMicroSiteScreen(),
        ),
      ),
      GoRoute(
        path: Routes.publicPlans,
        pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
          state: state,
          child: _DeferredRouteLoader(
            loadLibrary: deferred_public_pricing.loadLibrary,
            builder: () => deferred_public_pricing.PublicPricingContractsScreen(),
          ),
        ),
      ),
      GoRoute(
        path: Routes.publicFeatures,
        pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
          state: state,
          child: _DeferredRouteLoader(
            loadLibrary: deferred_public_showcase.loadLibrary,
            builder: () => deferred_public_showcase.PublicSystemShowcaseScreen(),
          ),
        ),
      ),
      GoRoute(
        path: Routes.liveDemo,
        pageBuilder: (context, state) => AppPageTransitions.slideUp(
          state: state,
          child: _DeferredRouteLoader(
            loadLibrary: deferred_live_demo.loadLibrary,
            builder: () => deferred_live_demo.LiveDemoPreviewScreen(),
          ),
        ),
      ),

      GoRoute(
        path: '/admin/dashboard',
        redirect: (context, state) => Routes.adminHome,
      ),

      // Admin Routes (StatefulShellRoute.indexedStack preserves scroll & state across all tabs)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => AdminShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.adminHome,
                pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
                  state: state,
                  child: const AdminDashboardScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.adminSeats,
                pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
                  state: state,
                  child: const SeatMapScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.adminStudents,
                pageBuilder: (context, state) {
                  final filter = state.uri.queryParameters['filter'];
                  return AppPageTransitions.fadeThrough(
                    state: state,
                    child: StudentListScreen(initialFilter: filter),
                  );
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.adminMore,
                pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
                  state: state,
                  child: const SettingsScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
      
      // Admin Sub-routes
      GoRoute(
        path: Routes.adminSeatsSection,
        pageBuilder: (context, state) => AppPageTransitions.slideRight(
          state: state, child: SectionDetailScreen(sectionId: state.pathParameters['id'] ?? ''),
        ),
      ),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminSeatsAddSection, pageBuilder: (context, state) {
        return AppPageTransitions.slideUp(state: state, child: Consumer(builder: (ctx, ref, _) {
          final libId = ref.watch(currentLibraryIdProvider) ?? '';
          return AddSectionScreen(libraryId: libId);
        }));
      }),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminStudentAdd, pageBuilder: (context, state) => AppPageTransitions.slideUp(
        state: state, child: AddStudentScreen(initialData: state.extra as Map<String, dynamic>?),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminStudentImport, pageBuilder: (context, state) => AppPageTransitions.slideUp(
        state: state,
        child: const BulkImportScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminStudentDetail, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state, child: StudentDetailScreen(
          studentId: state.pathParameters['id'] ?? '',
          preloadedStudent: state.extra as StudentModel?,
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminStudentEdit, pageBuilder: (context, state) => AppPageTransitions.slideUp(
        state: state,
        child: EditStudentScreen(
          studentId: state.pathParameters['id'] ?? '',
          preloadedStudent: state.extra is StudentModel ? state.extra as StudentModel : null,
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminStudentHistory, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_student_history.loadLibrary,
          builder: () => deferred_student_history.StudentHistoryScreen(studentId: state.pathParameters['id'] ?? ''),
        ),
      )),
      GoRoute(
        path: '/admin/id-cards/preview/:id',
        redirect: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return id.isEmpty ? Routes.adminStudents : '/admin/students/$id/id-card';
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: Routes.adminStudentIdCard,
        pageBuilder: (context, state) {
          final studentId = state.pathParameters['id'] ?? '';
          return AppPageTransitions.slideRight(
            state: state,
            child: Consumer(
              builder: (ctx, ref, _) {
                final studentAsync = ref.watch(studentDetailProvider(studentId));
                return studentAsync.when(
                  data: (student) => student != null
                      ? _DeferredRouteLoader(
                          loadLibrary: deferred_id_card_preview.loadLibrary,
                          builder: () => deferred_id_card_preview.IdCardPreviewScreen(student: student),
                        )
                      : const Scaffold(body: Center(child: Text('Student not found'))),
                  loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
                  error: (e, _) => Scaffold(body: Center(child: Text('Error loading ID Card'))),
                );
              },
            ),
          );
        },
      ),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminPlans, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state, child: const PlanListScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminPlanAdd, pageBuilder: (context, state) => AppPageTransitions.slideUp(
        state: state, child: const AddPlanScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminPlanEdit, pageBuilder: (context, state) {
        final planId = state.pathParameters['id'] ?? '';
        return AppPageTransitions.slideUp(state: state, child: Consumer(builder: (ctx, ref, _) {
          final libraryId = ref.watch(currentLibraryIdProvider);
          if (libraryId == null) return const Center(child: CircularProgressIndicator());
          return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
            future: FirebaseFirestore.instance
                .collection('libraries').doc(libraryId)
                .collection('plans').doc(planId).get(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(body: Center(child: CircularProgressIndicator()));
              }
              final snapDoc = snapshot.data;
              final snapData = snapDoc?.data();
              if (snapDoc == null || !snapDoc.exists || snapData == null) {
                return const Scaffold(body: Center(child: Text('Plan not found')));
              }
              final plan = PlanModel.fromJson({...snapData, 'id': snapDoc.id});
              return AddPlanScreen(plan: plan);
            },
          );
        }));
      }),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminRecordPayment, pageBuilder: (context, state) {
        final studentId = state.pathParameters['studentId'] ?? '';
        return AppPageTransitions.slideRight(state: state, child: Consumer(builder: (ctx, ref, _) {
          return _PaymentRouteWrapper(studentId: studentId);
        }));
      }),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminReceipts, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_receipt_list.loadLibrary,
          builder: () => deferred_receipt_list.ReceiptListScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminRevenue, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_finance_hub.loadLibrary,
          builder: () => deferred_finance_hub.FinanceHubScreen(initialTab: 0),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminExpenses, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_finance_hub.loadLibrary,
          builder: () => deferred_finance_hub.FinanceHubScreen(initialTab: 1),
        ),
      )),
      GoRoute(
        path: Routes.adminGenerateReceipt,
        pageBuilder: (context, state) {
          final studentId = state.pathParameters['studentId'] ?? '';
          // amount and paymentMethod may be passed as query params from RecordPaymentScreen
          final amountParam = state.uri.queryParameters['amount'];
          final methodParam = state.uri.queryParameters['method'];
          return AppPageTransitions.slideUp(state: state, child: Consumer(builder: (ctx, ref, _) {
            final libraryId = ref.watch(currentLibraryIdProvider) ?? '';
            return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
              future: FirebaseFirestore.instance
                  .collection('libraries').doc(libraryId)
                  .collection('students').doc(studentId).get(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Scaffold(body: Center(child: CircularProgressIndicator()));
                }
                final data = snapshot.data?.data() ?? {};
                // Use query-param amount if provided, otherwise look up latest payment
                final amount = amountParam != null ? (double.tryParse(amountParam) ?? 0.0) : 0.0;
                final paymentMethod = methodParam ?? 'Cash';
                return _DeferredRouteLoader(
                  loadLibrary: deferred_generate_receipt.loadLibrary,
                  builder: () => deferred_generate_receipt.GenerateReceiptScreen(
                    studentId: studentId,
                    studentName: data['name'] ?? 'Student',
                    studentPhone: data['phone'] ?? '',
                    amount: amount,
                    paymentMethod: paymentMethod,
                  ),
                );
              },
            );
          }));
        },
      ),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminReceiptTemplate, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_receipt_template.loadLibrary,
          builder: () => deferred_receipt_template.ReceiptTemplateScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminMessageTemplates, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_message_studio.loadLibrary,
          builder: () => deferred_message_studio.MessageTemplateStudioScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminIdCardTemplate, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_id_customizer.loadLibrary,
          builder: () => deferred_id_customizer.IdCardCustomizerScreen(),
        ),
      )),
      GoRoute(
        path: Routes.adminReceiptPreview,
        pageBuilder: (context, state) => AppPageTransitions.slideRight(
          state: state,
          child: _DeferredRouteLoader(
            loadLibrary: deferred_receipt_preview.loadLibrary,
            builder: () => deferred_receipt_preview.ReceiptPreviewScreen(receiptId: state.pathParameters['id'] ?? ''),
          ),
        ),
      ),
      GoRoute(
        path: '/receipts/:id',
        redirect: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          final currentRole = ref.read(userRoleProvider);
          if (currentRole == AppUserRole.student || FirebaseAuth.instance.currentUser == null) {
            return '${Routes.verifyReceipt}?id=${Uri.encodeComponent(id)}';
          }
          return '/admin/receipts/$id';
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: Routes.verifyReceipt,
        pageBuilder: (context, state) {
          final qp = state.uri.queryParameters;
          return AppPageTransitions.slideRight(
            state: state,
            child: _DeferredRouteLoader(
              loadLibrary: deferred_receipt_verify.loadLibrary,
              builder: () => deferred_receipt_verify.ReceiptVerificationScreen(
                receiptNumber: qp['rec'],
                receiptId: qp['id'],
                libraryId: qp['lib'],
                amount: qp['amt'],
                date: qp['dt'],
                status: qp['st'],
              ),
            ),
          );
        },
      ),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminRequests, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_request_list.loadLibrary,
          builder: () => deferred_request_list.RequestListScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminRequestDetail, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_request_detail.loadLibrary,
          builder: () => deferred_request_detail.RequestDetailScreen(requestId: state.pathParameters['id'] ?? ''),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminAnnouncements, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state, child: const AnnouncementListScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminHolidays, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state, child: const HolidayCalendarScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminFeedback, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state, child: const FeedbackListScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminSettings, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state, child: const SettingsScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminLibraryProfile, pageBuilder: (context, state) => AppPageTransitions.slideUp(
        state: state, child: const LibraryProfileScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminFormCustomizer, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_form_customizer.loadLibrary,
          builder: () => deferred_form_customizer.FormCustomizerScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminPaymentMethods, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_payment_methods.loadLibrary,
          builder: () => deferred_payment_methods.PaymentMethodsScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminCommunications, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_communications_hub.loadLibrary,
          builder: () => deferred_communications_hub.CommunicationsHubScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminNotifications, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_communications_hub.loadLibrary,
          builder: () => deferred_communications_hub.CommunicationsHubScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminMessaging, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_communications_hub.loadLibrary,
          builder: () => deferred_communications_hub.CommunicationsHubScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminBackup, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_backup.loadLibrary,
          builder: () => deferred_backup.BackupRestoreScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminMaintenance, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_sentinel.loadLibrary,
          builder: () => deferred_sentinel.SentinelDiagnosticScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminSafetyHub, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_safety_hub.loadLibrary,
          builder: () => deferred_safety_hub.SystemSafetyHubScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.sentinelDiagnostics, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_sentinel.loadLibrary,
          builder: () => deferred_sentinel.SentinelDiagnosticScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminDataExport, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_finance_hub.loadLibrary,
          builder: () => deferred_finance_hub.FinanceHubScreen(initialTab: 2),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminAuditLog, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_audit_log.loadLibrary,
          builder: () => deferred_audit_log.AuditLogScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminRecycleBin, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_recycle_bin.loadLibrary,
          builder: () => deferred_recycle_bin.RecycleBinScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminRules, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_policies_hub.loadLibrary,
          builder: () => deferred_policies_hub.PoliciesHubScreen(initialTab: 1),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminWaitingList, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_waiting_list.loadLibrary,
          builder: () => deferred_waiting_list.WaitingListScreen(initialTab: 1),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminWaitingQueue, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_waiting_list.loadLibrary,
          builder: () => deferred_waiting_list.WaitingListScreen(
            autoOpenAdd: state.uri.queryParameters['add'] == '1',
          ),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminWhitelist, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_admin_whitelist.loadLibrary,
          builder: () => deferred_admin_whitelist.AdminWhitelistScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminStaff, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_staff_list.loadLibrary,
          builder: () => deferred_staff_list.StaffListScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminGracePeriod, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_policies_hub.loadLibrary,
          builder: () => deferred_policies_hub.PoliciesHubScreen(initialTab: 0),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminQrShare, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_qr_share.loadLibrary,
          builder: () => deferred_qr_share.QrShareScreen(),
        ),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.adminQrScanner, pageBuilder: (context, state) => AppPageTransitions.slideUp(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_qr_scanner.loadLibrary,
          builder: () => deferred_qr_scanner.AdminQrScannerScreen(),
        ),
      )),

      // Student Routes
      ShellRoute(
        navigatorKey: _studentShellNavigatorKey,
        builder: (context, state, child) => StudentShell(child: child),
        routes: [
          GoRoute(
            path: Routes.studentHome,
            pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
              state: state,
              child: const StudentHomeScreen(),
            ),
          ),
          GoRoute(
            path: Routes.studentMembership,
            pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
              state: state,
              child: const MyMembershipScreen(),
            ),
          ),
          GoRoute(
            path: Routes.studentReceipts,
            pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
              state: state,
              child: const MyReceiptsScreen(),
            ),
          ),
          GoRoute(
            path: Routes.studentProfile,
            pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
              state: state,
              child: const MyProfileScreen(),
            ),
          ),
          GoRoute(
            path: Routes.studentPaymentHistory,
            pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
              state: state,
              child: const MyPaymentHistoryScreen(),
            ),
          ),
        ],
      ),
      
      // Student Sub-routes
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: Routes.studentRegister,
        pageBuilder: (context, state) {
          final qp = state.uri.queryParameters;
          return AppPageTransitions.slideUp(
            state: state,
            child: StudentRegistrationWizard(
              initialLibraryId: qp['lib'],
              initialSectionId: qp['section'],
              initialSeatId: qp['seat'],
            ),
          );
        },
      ),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.studentSeatMap, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state, child: const StudentSeatMapScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.studentFeedback, pageBuilder: (context, state) => AppPageTransitions.slideUp(
        state: state, child: const StudentFeedbackScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.studentRenew, pageBuilder: (context, state) => AppPageTransitions.slideUp(
        state: state, child: const RenewPlanScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.studentIdCard, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state, child: const MyIdCardScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.studentAnnouncements, pageBuilder: (context, state) => AppPageTransitions.slideRight(
        state: state, child: const StudentAnnouncementsScreen(),
      )),
      GoRoute(parentNavigatorKey: _rootNavigatorKey, path: Routes.accountDeletion, pageBuilder: (context, state) => AppPageTransitions.slideUp(
        state: state,
        child: _DeferredRouteLoader(
          loadLibrary: deferred_account_deletion.loadLibrary,
          builder: () => deferred_account_deletion.AccountDeletionScreen(),
        ),
      )),
    ],
  );
});

class _PaymentRouteWrapper extends ConsumerStatefulWidget {
  final String studentId;
  const _PaymentRouteWrapper({required this.studentId});

  @override
  ConsumerState<_PaymentRouteWrapper> createState() => _PaymentRouteWrapperState();
}

class _PaymentRouteWrapperState extends ConsumerState<_PaymentRouteWrapper> {
  StudentModel? _student;
  double _planPrice = 0.0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadStudent();
  }

  Future<void> _loadStudent() async {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty || widget.studentId.isEmpty) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries').doc(libraryId)
          .collection('students').doc(widget.studentId).get();
      final docData = doc.data();
      if (doc.exists && docData != null && mounted) {
        final student = StudentModel.fromJson({...docData, 'id': doc.id});
        double planPrice = 0.0;
        if (student.planId != null && student.planId!.isNotEmpty) {
          try {
            final planDoc = await FirebaseFirestore.instance
                .collection('libraries').doc(libraryId)
                .collection('plans').doc(student.planId!).get();
            if (planDoc.exists) {
              planPrice = (planDoc.data()?['price'] as num?)?.toDouble() ?? 0.0;
            }
          } catch (_) { /* fallback to 0 if plan missing */ }
        }
        if (mounted) {
          setState(() {
            _student = student;
            _planPrice = planPrice;
            _loading = false;
          });
        }
      } else {
        if (mounted) setState(() => _loading = false);
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (_student == null) return Scaffold(appBar: AppBar(), body: const Center(child: Text('Student not found')));
    return RecordPaymentScreen(
      studentId: _student!.id,
      studentName: _student!.name,
      studentPhone: _student!.phone,
      planPrice: _planPrice,
      pendingDue: (_student!.pendingDueBalance != null && _student!.pendingDueBalance! > 0)
          ? _student!.pendingDueBalance
          : null,
    );
  }
}

class _DeferredRouteLoader extends StatefulWidget {
  final Future<void> Function() loadLibrary;
  final Widget Function() builder;

  const _DeferredRouteLoader({
    required this.loadLibrary,
    required this.builder,
  });

  @override
  State<_DeferredRouteLoader> createState() => _DeferredRouteLoaderState();
}

class _DeferredRouteLoaderState extends State<_DeferredRouteLoader> {
  late Future<void> _loadFuture;

  @override
  void initState() {
    super.initState();
    _loadFuture = widget.loadLibrary();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _loadFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done && !snapshot.hasError) {
          return widget.builder();
        }
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.cloud_off_rounded, size: 48, color: Colors.orange),
                    const SizedBox(height: 12),
                    const Text(
                      'Could not load this module. A newer version may have been deployed or your connection dropped.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Try Retry, or hard-refresh the page (Ctrl+Shift+R) to load the latest version.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12.5, color: Theme.of(context).colorScheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () => setState(() {
                        _loadFuture = widget.loadLibrary();
                      }),
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}

