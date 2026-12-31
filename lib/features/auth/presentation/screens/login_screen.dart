import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/providers/locale_provider.dart';
import 'package:study_library/core/widgets/language_picker_sheet.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/core/utils/web_favicon_helper.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/auth/services/admin_whitelist_service.dart';
import 'package:study_library/features/auth/services/auth_role_service.dart';
import 'package:study_library/models/library_model.dart';
import 'package:study_library/services/biometric_service.dart';
import 'package:study_library/services/notification_service.dart';
import 'package:study_library/services/image_service.dart';
import 'package:study_library/features/registration/presentation/providers/registration_provider.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/core/utils/external_link_helper.dart';
import 'package:study_library/core/utils/secure_screen_mixin.dart';
import 'package:study_library/core/widgets/cozy_pressable.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/models/sales_catalog_models.dart';
import 'package:study_library/core/services/demo_library_seeder.dart';
import 'package:study_library/core/services/sales_catalog_service.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  bool _isLoading = false;
  String _loadingStatus = 'Verifying your access…';
  String _libraryName = 'Study Library';
  String? _libraryLogoUrl;
  String? _libraryTagline = 'Smart Study Library & Co-Working Hub';
  bool _isTrialBranding = false;

  static const String _prefLogoUrl = 'last_library_logo_url';
  static const String _prefLibName = 'last_library_name';
  static const String _prefTagline = 'last_library_tagline';

  @override
  void initState() {
    super.initState();
    // Warm up native Google Sign In in advance so first tap succeeds immediately
    ref.read(authRepositoryProvider).warmUpGoogleSignIn();
    _restoreCachedBranding(); // Show cached logo instantly
    _loadBranding();           // Then refresh from Firestore

    // Handle return from Google Sign-In redirect on Web without triggering a second signIn call
    if (kIsWeb) {
      FirebaseAuth.instance.getRedirectResult().then((result) {
        if (result.user != null && mounted) {
          _handleSignIn(redirectedUser: result.user);
        }
      }).catchError((e) {
        if (kDebugMode) debugPrint('Redirect result on LoginScreen: $e');
      });
    }
  }

  /// Restore last-known branding from SharedPreferences only if it belongs
  /// to the currently active libraryId (prevents Client 1 logo leaking to Client 2).
  Future<void> _restoreCachedBranding() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final activeLibId = CurrentLibraryNotifier.defaultLibraryId;
      final cachedForLib = prefs.getString('cached_branding_lib_id');
      if (cachedForLib != null && cachedForLib != activeLibId) return;
      final cachedLogo = prefs.getString('cached_library_logo_url') ?? prefs.getString(_prefLogoUrl);
      final cachedName = prefs.getString('cached_library_name') ?? prefs.getString(_prefLibName);
      final cachedTagline = prefs.getString('cached_library_tagline') ?? prefs.getString(_prefTagline);
      if (mounted && (cachedLogo != null || cachedName != null || cachedTagline != null)) {
        setState(() {
          if (cachedLogo != null && cachedLogo.isNotEmpty) _libraryLogoUrl = cachedLogo;
          if (cachedName != null && cachedName.isNotEmpty) _libraryName = cachedName;
          if (cachedTagline != null && cachedTagline.isNotEmpty) _libraryTagline = cachedTagline;
        });
      }
    } catch (_) { /* intentionally silent */ }
  }

  Future<void> _loadBranding() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(CurrentLibraryNotifier.defaultLibraryId)
          .get();
      if (doc.exists && mounted) {
        final data = doc.data()!;
        final name = (data['name'] as String?)?.trim().isNotEmpty == true
            ? data['name'] as String
            : 'Study Library';
        final rawLogo = data['logoUrl'] ?? data['logoDataUrl'] ?? data['brandLogoUrl'] ?? data['logo'];
        final logoUrl = rawLogo is String ? rawLogo.trim() : null;
        final tagline = (data['tagline'] as String?)?.trim().isNotEmpty == true
            ? data['tagline'] as String
            : (data['welcomeMessage'] as String?)?.trim().isNotEmpty == true
                ? data['welcomeMessage'] as String
                : 'Smart Study Library & Co-Working Hub';
        final rawStatus = (data['subscriptionStatus'] ?? '').toString().trim().toLowerCase();
        final accent = data['accentColor'] is num ? (data['accentColor'] as num).toInt() : null;

        setState(() {
          _libraryName = name;
          _libraryLogoUrl = logoUrl;
          _libraryTagline = tagline;
          _isTrialBranding = rawStatus == 'trialing';
        });

        setWebTabBranding(
          logoUrl: (logoUrl != null && logoUrl.isNotEmpty) ? logoUrl : null,
          title: name,
          accentColor: accent,
        );

        // Cache to SharedPreferences scoped to this libraryId
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('cached_branding_lib_id', CurrentLibraryNotifier.defaultLibraryId);
        await prefs.setString('cached_library_name', name);
        await prefs.setString(_prefLibName, name);
        if (logoUrl != null &&
            logoUrl.isNotEmpty &&
            (!logoUrl.startsWith('data:image') || logoUrl.length <= 49152)) {
          await prefs.setString('cached_library_logo_url', logoUrl);
          await prefs.setString(_prefLogoUrl, logoUrl);
        }
        await prefs.setString('cached_library_tagline', tagline);
        await prefs.setString(_prefTagline, tagline);
      }
    } catch (_) { /* intentionally silent */ }
  }

  Future<void> _handleDemoAdminLaunch() async {
    if (_isLoading) return;
    setState(() {
      _isLoading = true;
      _loadingStatus = 'Preparing live Admin Demo workspace…';
    });
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        try {
          final cred = await FirebaseAuth.instance.signInAnonymously();
          user = cred.user;
        } catch (_) {
          // Anonymous auth may be disabled in Firebase Console; proceed as demo_visitor.
        }
      }
      final uid = user?.uid ?? 'demo_visitor';
      await DemoLibrarySeeder.seedOrResetDemoLibrary(
        ownerUid: uid,
        ownerEmail: (user?.email?.trim().isNotEmpty == true)
            ? user!.email!.trim().toLowerCase()
            : 'demo@example.com',
      );
      ref.read(currentLibraryIdProvider.notifier).set(DemoLibrarySeeder.demoLibraryId);
      ref.read(userRoleProvider.notifier).setRole(AppUserRole.admin);
      if (mounted) context.go(Routes.adminHome);
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e, actionContext: 'auth')), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _handleDemoStudentLaunch() async {
    if (_isLoading) return;
    setState(() {
      _isLoading = true;
      _loadingStatus = 'Preparing live Student Demo pass…';
    });
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        try {
          final cred = await FirebaseAuth.instance.signInAnonymously();
          user = cred.user;
        } catch (_) {
          // Anonymous auth may be disabled in Firebase Console; proceed as demo_visitor.
        }
      }
      final uid = user?.uid ?? 'demo_visitor';
      await DemoLibrarySeeder.seedOrResetDemoLibrary(
        ownerUid: uid,
        ownerEmail: (user?.email?.trim().isNotEmpty == true)
            ? user!.email!.trim().toLowerCase()
            : 'demo@example.com',
      );
      try {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(DemoLibrarySeeder.demoLibraryId)
            .collection('students')
            .doc('demo_stu_1')
            .set({'userId': uid}, SetOptions(merge: true));
      } catch (e) { if (kDebugMode) debugPrint('[login_screen] note: $e'); }
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(
          'cached_student_doc_id_${DemoLibrarySeeder.demoLibraryId}_$uid',
          'demo_stu_1',
        );
      } catch (e) { if (kDebugMode) debugPrint('[login_screen] note: $e'); }
      ref.read(currentLibraryIdProvider.notifier).set(DemoLibrarySeeder.demoLibraryId);
      ref.read(userRoleProvider.notifier).setRole(AppUserRole.student);
      if (mounted) context.go(Routes.studentHome);
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e, actionContext: 'auth')), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _handleSignIn({User? redirectedUser}) async {
    if (_isLoading) return; // Guard against double-tap
    setState(() {
      _isLoading = true;
      _loadingStatus = redirectedUser != null
          ? 'Restoring Google sign-in session…'
          : 'Signing in with Google…';
    });

    try {
      final authRepo = ref.read(authRepositoryProvider);
      if (redirectedUser == null) {
        await authRepo.signInWithGoogle();
        if (!mounted) return;
      }

      final user = redirectedUser ?? authRepo.getCurrentUser();
      if (user == null) {
        setState(() => _isLoading = false);
        return;
      }

      // If the applicant was mid-registration before a mobile-web OAuth redirect,
      // resume the registration wizard with their saved draft rather than bouncing to Account Not Found.
      if (await RegistrationDraftStorage.hasPendingRedirectDraft()) {
        if (mounted) context.go(Routes.studentRegister);
        return;
      }

      setState(() => _loadingStatus = 'Verifying admission records…');

      final rawEmail = user.email?.trim() ?? '';
      final normalizedEmail = rawEmail.toLowerCase();
      final defaultLibId = CurrentLibraryNotifier.defaultLibraryId;

      // ── Step 0: Priority Master Admin / Whitelist check ───────────────
      if (normalizedEmail.isNotEmpty) {
        final isWhitelisted = await AdminWhitelistService.isEmailWhitelisted(normalizedEmail)
            .timeout(const Duration(seconds: 4), onTimeout: () => false);
        if (isWhitelisted) {
          await _goAdmin(user: user, libId: defaultLibId);
          return;
        }
      }

      // ── Step 0a: Super-Admin Demo Email Whitelist & Validity Timer ──────
      if (TenantConfig.isDemoMode && normalizedEmail.isNotEmpty) {
        try {
          final demoDoc = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(DemoLibrarySeeder.demoLibraryId)
              .get()
              .timeout(const Duration(seconds: 4));
          final rawAccess = demoDoc.data()?['demoAccessEmails'];
          if (rawAccess is Map && rawAccess.containsKey(normalizedEmail)) {
            final entry = rawAccess[normalizedEmail];
            final entryMap = entry is Map ? Map<String, dynamic>.from(entry) : <String, dynamic>{};
            final expiresStr = entryMap['expiresAt']?.toString() ?? '';
            final expiresAt = expiresStr.isNotEmpty ? DateTime.tryParse(expiresStr) : null;
            if (expiresAt != null && expiresAt.isBefore(DateTime.now())) {
              if (mounted) {
                setState(() => _isLoading = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Your demo access has expired. Contact LibSpace to extend or activate.'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
              return;
            }
            await DemoLibrarySeeder.seedOrResetDemoLibrary(
              ownerUid: user.uid,
              ownerEmail: 'ksonpethkar@gmail.com',
            );
            final demoRole = (entryMap['role'] ?? 'admin').toString().toLowerCase();
            if (demoRole == 'student') {
              await _goStudent(user: user, libId: DemoLibrarySeeder.demoLibraryId);
            } else {
              await _goAdmin(user: user, libId: DemoLibrarySeeder.demoLibraryId);
            }
            return;
          }
        } catch (e) { if (kDebugMode) debugPrint('[login_screen] note: $e'); }
      }

      // ── Step 0b: Enrolled Student Precedence & Auto-Healing ─────────────
      // In professional SaaS apps (e.g. Mindbody, ClassPass), enrolled student
      // identity always takes strict precedence over orphan test workspaces.
      final wasStudentHealed = await AuthRoleService.healEnrolledStudentRole(
        ref,
        navigate: false,
      ).timeout(const Duration(seconds: 5), onTimeout: () => false);
      if (wasStudentHealed) {
        await _goStudent(user: user, libId: defaultLibId);
        return;
      }

      // ── Step 1: Check persisted role (fastest path for returning users - 0ms if cached) ──
      final persisted = await readPersistedUserRole(user.uid)
          .timeout(const Duration(seconds: 4), onTimeout: () => null);
      if (!mounted) return;

      if (persisted != null && persisted['role'] != null) {
        final roleStr = persisted['role'] as String;
        final libId = (persisted['libraryId'] ?? '') as String;

        if (roleStr == AppUserRole.admin.name) {
          // Strictly verify staff membership before granting admin access
          final isStaff = libId.isNotEmpty &&
                  !CurrentLibraryNotifier.isBlockedDemoLibrary(libId)
              ? await FirebaseFirestore.instance
                  .collection('libraries').doc(libId)
                  .collection('staff').doc(user.uid).get()
                  .then((d) => d.exists && (d.data()?['isActive'] ?? true) == true, onError: (_) => false)
                  .timeout(const Duration(seconds: 4), onTimeout: () => false)
              : false;
          if (isStaff) {
            if (!mounted) return;
            ref.read(currentLibraryIdProvider.notifier).set(libId);
            ref.read(userRoleProvider.notifier).setRole(AppUserRole.admin);
            final isLocked = await BiometricService.isLockEnabled(isAdmin: true)
                .timeout(const Duration(seconds: 2), onTimeout: () => false);
            if (!mounted) return;
            context.go(isLocked ? Routes.biometricLock : Routes.adminHome);
            return;
          }
          // Not staff or whitelisted — purge illegitimate admin role
          if (!mounted) return;
          ref.read(userRoleProvider.notifier).clear();
          final prefs = await SharedPreferences.getInstance();
          await prefs.remove('cached_current_user_role');
          await prefs.remove('persisted_role');
          await prefs.remove('persisted_uid');
        }

        if (roleStr == AppUserRole.student.name) {
          final effectiveLibId = libId.isNotEmpty ? libId : defaultLibId;

          // Quick parallel verification of enrolled profile (strictly in students collection)
          try {
            final checkResults = await Future.wait([
              FirebaseFirestore.instance
                  .collection('libraries').doc(effectiveLibId)
                  .collection('students').where('userId', isEqualTo: user.uid)
                  .limit(1).get(),
              (normalizedEmail.isNotEmpty
                  ? FirebaseFirestore.instance
                      .collection('libraries').doc(effectiveLibId)
                      .collection('students').where('email', isEqualTo: normalizedEmail)
                      .limit(1).get()
                  : Future<QuerySnapshot?>.value(null)),
            ]).timeout(const Duration(seconds: 4));

            final studentByUid = checkResults[0];
            final studentByEmail = checkResults.length > 1 ? checkResults[1] : null;

            final validStudentDoc = (studentByUid?.docs.isNotEmpty == true)
                ? studentByUid!.docs.first
                : (studentByEmail?.docs.isNotEmpty == true ? studentByEmail!.docs.first : null);

            if (validStudentDoc != null) {
              if ((validStudentDoc.data() as Map<String, dynamic>?)?['userId'] != user.uid) {
                validStudentDoc.reference.update({'userId': user.uid}).ignore();
              }
              await _goStudent(user: user, libId: effectiveLibId);
              return;
            } else {
              // Stale or ghost role in cache — purge it immediately!
              ref.read(userRoleProvider.notifier).clear();
              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('cached_current_user_role');
              await prefs.remove('persisted_role');
              await prefs.remove('persisted_uid');
              await FirebaseFirestore.instance.collection('users').doc(user.uid).delete().catchError((_) {});
            }
          } catch (e) { if (kDebugMode) debugPrint('[login_screen] note: $e'); }
        }
      }

      // ── Step 2: High-Speed Parallel Discovery (< 800ms total) ───────────
      // Run Library Owner, Local Student, Local Request, and Staff checks IN PARALLEL!
      final discoveryResults = await Future.wait<dynamic>([
        // [0] Check if user owns a library
        ref.read(libraryRepositoryProvider).getLibraryByOwnerId(user.uid)
            .timeout(const Duration(seconds: 6), onTimeout: () => null),

        // [1] Check if student is in default library by userId
        FirebaseFirestore.instance
            .collection('libraries').doc(defaultLibId)
            .collection('students').where('userId', isEqualTo: user.uid)
            .limit(1).get()
            .then<QuerySnapshot?>((v) => v, onError: (_) => null)
            .timeout(const Duration(seconds: 6), onTimeout: () => null),

        // [2] Check if student is in default library by normalized email
        (normalizedEmail.isNotEmpty
            ? FirebaseFirestore.instance
                .collection('libraries').doc(defaultLibId)
                .collection('students').where('email', isEqualTo: normalizedEmail)
                .limit(1).get()
                .then<QuerySnapshot?>((v) => v, onError: (_) => null)
            : Future<QuerySnapshot?>.value(null))
            .timeout(const Duration(seconds: 6), onTimeout: () => null),

        // [3] Check if student is in default library by raw email (case-insensitive fallback)
        (rawEmail.isNotEmpty && rawEmail != normalizedEmail
            ? FirebaseFirestore.instance
                .collection('libraries').doc(defaultLibId)
                .collection('students').where('email', isEqualTo: rawEmail)
                .limit(1).get()
                .then<QuerySnapshot?>((v) => v, onError: (_) => null)
            : Future<QuerySnapshot?>.value(null))
            .timeout(const Duration(seconds: 6), onTimeout: () => null),

        // [4] Check if user has an existing admission request in default library by studentId
        FirebaseFirestore.instance
            .collection('libraries').doc(defaultLibId)
            .collection('requests').where('studentId', isEqualTo: user.uid)
            .limit(1).get()
            .then<QuerySnapshot?>((v) => v, onError: (_) => null)
            .timeout(const Duration(seconds: 6), onTimeout: () => null),

        // [5] Check if user has an existing admission request in default library by normalized or raw email
        (normalizedEmail.isNotEmpty
            ? FirebaseFirestore.instance
                .collection('libraries').doc(defaultLibId)
                .collection('requests').where('email', isEqualTo: normalizedEmail)
                .limit(1).get()
                .then<QuerySnapshot?>((v) => v, onError: (_) => null)
            : Future<QuerySnapshot?>.value(null))
            .timeout(const Duration(seconds: 6), onTimeout: () => null),

        // [6] Check if user has an existing admission request by raw mixed-case email fallback
        (rawEmail.isNotEmpty && rawEmail != normalizedEmail
            ? FirebaseFirestore.instance
                .collection('libraries').doc(defaultLibId)
                .collection('requests').where('email', isEqualTo: rawEmail)
                .limit(1).get()
                .then<QuerySnapshot?>((v) => v, onError: (_) => null)
            : Future<QuerySnapshot?>.value(null))
            .timeout(const Duration(seconds: 6), onTimeout: () => null),

        // [7] Check staff by email
        (normalizedEmail.isNotEmpty
            ? FirebaseFirestore.instance
                .collectionGroup('staff')
                .where('email', isEqualTo: normalizedEmail)
                .limit(1).get()
                .then<QuerySnapshot?>((v) => v, onError: (_) => null)
            : Future<QuerySnapshot?>.value(null))
            .timeout(const Duration(seconds: 6), onTimeout: () => null),
      ]).timeout(const Duration(seconds: 8), onTimeout: () => [null, null, null, null, null, null, null, null]);

      if (!mounted) return;

      final ownedLibrary = discoveryResults[0] as LibraryModel?;
      final studentByUid = discoveryResults[1] as QuerySnapshot?;
      final studentByNormEmail = discoveryResults[2] as QuerySnapshot?;
      final studentByRawEmail = discoveryResults[3] as QuerySnapshot?;
      final reqByUid = discoveryResults[4] as QuerySnapshot?;
      final reqByEmail = discoveryResults[5] as QuerySnapshot?;
      final reqByRawEmail = discoveryResults[6] as QuerySnapshot?;
      final staffByEmail = discoveryResults[7] as QuerySnapshot?;

      // Check Owner match (Supports both default library and multi-tenant SaaS library owners)
      if (ownedLibrary != null) {
        await _goAdmin(user: user, libId: ownedLibrary.id);
        return;
      }

      // Check Staff match
      if (staffByEmail != null && staffByEmail.docs.isNotEmpty) {
        final staffDoc = staffByEmail.docs.first;
        final libId = staffDoc.reference.parent.parent?.id ?? defaultLibId;
        await _goAdmin(user: user, libId: libId, staffResult: staffByEmail);
        return;
      }

      // Check Student match (by UID or Email)
      final matchedStudentDoc = (studentByUid?.docs.isNotEmpty == true)
          ? studentByUid!.docs.first
          : ((studentByNormEmail?.docs.isNotEmpty == true)
              ? studentByNormEmail!.docs.first
              : ((studentByRawEmail?.docs.isNotEmpty == true)
                  ? studentByRawEmail!.docs.first
                  : null));

      if (matchedStudentDoc != null) {
        final libId = matchedStudentDoc.reference.parent.parent?.id ?? defaultLibId;
        // Link userId if it was matched by email
        if ((matchedStudentDoc.data() as Map<String, dynamic>?)?['userId'] != user.uid) {
          matchedStudentDoc.reference.update({'userId': user.uid}).ignore();
        }
        await _goStudent(user: user, libId: libId);
        return;
      }

      // Comprehensive student search by Phone / UID fallback via AuthRoleService
      final deepStudentDoc = await AuthRoleService.findStudentDocumentForUser(user, defaultLibId);
      if (deepStudentDoc != null && deepStudentDoc.exists) {
        final libId = deepStudentDoc.reference.parent.parent?.id ?? defaultLibId;
        if ((deepStudentDoc.data() as Map<String, dynamic>?)?['userId'] != user.uid) {
          deepStudentDoc.reference.update({'userId': user.uid}).ignore();
        }
        await _goStudent(user: user, libId: libId);
        return;
      }

      // Check Admission Request match (covers pending, approved, desk_payment_pending, etc.)
      final matchedReqDoc = (reqByUid?.docs.isNotEmpty == true)
          ? reqByUid!.docs.first
          : ((reqByEmail?.docs.isNotEmpty == true)
              ? reqByEmail!.docs.first
              : (reqByRawEmail?.docs.isNotEmpty == true ? reqByRawEmail!.docs.first : null));

      final reqData = matchedReqDoc?.data() as Map<String, dynamic>?;
      if (matchedReqDoc != null && reqData != null) {
        final reqStatus = (reqData['status'] ?? '').toString().toLowerCase();
        final createdStudentId = (reqData['createdStudentId'] ?? '').toString().trim();

        // 1. If request was already approved and created a student record, link UID and admit immediately!
        if (createdStudentId.isNotEmpty) {
          final studentDocRef = FirebaseFirestore.instance
              .collection('libraries')
              .doc(defaultLibId)
              .collection('students')
              .doc(createdStudentId);
          final studentDocSnap = await studentDocRef.get();
          if (studentDocSnap.exists) {
            final sData = studentDocSnap.data() ?? {};
            if (sData['userId'] != user.uid) {
              await studentDocRef.update({'userId': user.uid}).catchError((_) {});
            }
            await _goStudent(user: user, libId: defaultLibId);
            return;
          }
        }

        // 2. If request is active (pending, approved, or payment pending), admit student to portal
        if (reqStatus == 'pending' ||
            reqStatus == 'approved' ||
            reqStatus == 'desk_payment_pending' ||
            reqStatus == 'payment_pending' ||
            reqStatus.contains('pending')) {
          if (reqData['studentId'] != user.uid) {
            matchedReqDoc.reference.update({'studentId': user.uid}).ignore();
          }
          await _goStudent(user: user, libId: defaultLibId);
          return;
        }
      }

      // ── Step 3: Fast Multi-Library Fallback (collectionGroup) only if not in default library ──
      try {
        final multiLibResults = await Future.wait([
          FirebaseFirestore.instance
              .collectionGroup('students')
              .where('userId', isEqualTo: user.uid)
              .limit(1).get()
              .then<QuerySnapshot?>((v) => v, onError: (_) => null),
          if (normalizedEmail.isNotEmpty)
            FirebaseFirestore.instance
                .collectionGroup('students')
                .where('email', isEqualTo: normalizedEmail)
                .limit(1).get()
                .then<QuerySnapshot?>((v) => v, onError: (_) => null)
          else
            Future<QuerySnapshot?>.value(null),
        ]).timeout(const Duration(milliseconds: 1500));

        final globalStudentByUid = multiLibResults[0];
        final globalStudentByEmail = multiLibResults.length > 1 ? multiLibResults[1] : null;

        final globalMatch = (globalStudentByUid?.docs.isNotEmpty == true)
            ? globalStudentByUid!.docs.first
            : (globalStudentByEmail?.docs.isNotEmpty == true ? globalStudentByEmail!.docs.first : null);

        if (globalMatch != null) {
          final libId = globalMatch.reference.parent.parent?.id ?? defaultLibId;
          if ((globalMatch.data() as Map<String, dynamic>?)?['userId'] != user.uid) {
            globalMatch.reference.update({'userId': user.uid}).ignore();
          }
          await _goStudent(user: user, libId: libId);
          return;
        }
      } catch (e) { if (kDebugMode) debugPrint('[login_screen] note: $e'); }

      // ── Step 4: No admission record found — Show dialog (NO ghost student write!) ──
      if (!mounted) return;
      await _showAccountNotFoundDialog(user);
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'auth');
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _showAccountNotFoundDialog(User user) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.person_search_rounded, color: Colors.brown, size: 28),
            SizedBox(width: 10),
            Expanded(child: Text('Account Not Found', style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'No registered admission profile was found for:\n${user.email ?? ''}',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            const SizedBox(height: 12),
            const Text(
              '• If you are a new applicant, tap "Register New" to submit your admission application.\n\n• If you already have an enrolled admission under a different email address, tap "Other Email" to switch accounts.',
              style: TextStyle(height: 1.4, fontSize: 13, color: Colors.black87),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await FirebaseAuth.instance.signOut().timeout(const Duration(seconds: 5), onTimeout: () {});
              ref.read(userRoleProvider.notifier).clear();
            },
            child: const Text('Other Email'),
          ),
          FilledButton.icon(
            onPressed: () {
              Navigator.pop(ctx);
              _startNewRegistration(user);
            },
            icon: const Icon(Icons.assignment_ind_rounded),
            label: const Text('Register New'),
          ),
        ],
      ),
    );
  }

  void _startNewRegistration(User? user) {
    ref.read(currentLibraryIdProvider.notifier).set(CurrentLibraryNotifier.defaultLibraryId);
    ref.read(registrationStepProvider.notifier).reset();
    ref.read(registrationNotifierProvider.notifier).clear();
    ref.read(ocrResultProvider.notifier).clear();
    ref.read(selectedSeatProvider.notifier).clear();
    ref.read(selectedSeatDetailsProvider.notifier).clear();
    if (user != null) {
      ref.read(registrationNotifierProvider.notifier).updateFields({
        'name': user.displayName ?? '',
        'email': user.email ?? '',
        'photoUrl': user.photoURL ?? '',
      });
    }
    context.push(Routes.studentRegister);
  }

  Future<void> _handleNewStudentRegisterClick() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      _startNewRegistration(user);
      return;
    }

    // Prompt Google sign in first
    final proceed = await showModalBottomSheet<bool>(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40, height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2)),
              ),
              const Icon(Icons.assignment_ind_rounded, size: 48, color: Colors.brown),
              const SizedBox(height: 12),
              const Text(
                'Student Admission Registration',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in with Google to quickly autofill your personal details, secure your application, and get live updates on admission approval.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.4),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => Navigator.pop(ctx, true),
                  icon: _buildGoogleLogoBadge(size: 18),
                  label: const Text('Continue with Google'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx, false);
                    _startNewRegistration(null);
                  },
                  icon: const Icon(Icons.edit_note_rounded, size: 18),
                  label: const Text('Fill Form Manually without Google'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      ),
    );

    if (proceed == true) {
      setState(() => _isLoading = true);
      try {
        final authRepo = ref.read(authRepositoryProvider);
        await authRepo.signInWithGoogle();
        final signedInUser = authRepo.getCurrentUser();
        if (signedInUser != null) {
          _startNewRegistration(signedInUser);
        }
      } catch (e) {
        if (mounted) {
          AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'auth');
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _goAdmin({
    required dynamic user,
    required String libId,
    QuerySnapshot? staffResult,
  }) async {
    ref.read(currentLibraryIdProvider.notifier).set(libId);
    ref.read(userRoleProvider.notifier).setRole(AppUserRole.admin);
    await persistUserRole(
      uid: user.uid as String,
      email: user.email ?? '',
      displayName: user.displayName ?? '',
      role: AppUserRole.admin,
      libraryId: libId,
    ).timeout(const Duration(seconds: 4), onTimeout: () {});
    AuditLogger().log(
      action: AuditAction.login,
      entityType: AuditEntity.library,
      libraryId: libId,
      details: {'email': FirebaseAuth.instance.currentUser?.email ?? ''},
    ).ignore();
    // Save FCM token and subscribe to admin topic in background (never block login navigation)
    Future<void>(() async {
      try {
        final token = await NotificationService.getToken()
            .timeout(const Duration(seconds: 4), onTimeout: () => null);
        if (token != null && libId.isNotEmpty) {
          await FirebaseFirestore.instance
              .collection('libraries')
              .doc(libId)
              .update({
                'adminFcmToken': token,
                'adminFcmUpdatedAt': FieldValue.serverTimestamp(),
              })
              .timeout(const Duration(seconds: 4));
        }
        await NotificationService.subscribeToLibraryTopics(
          libraryId: libId,
          isAdmin: true,
        ).timeout(const Duration(seconds: 4), onTimeout: () {});
      } catch (_) { /* intentionally silent */ }
      if (libId.isNotEmpty && user.uid != null && user.email != null) {
        try {
          final repo = ref.read(staffRepositoryProvider);
          await repo
              .ensureStaffDocKeyedByUid(
                libId,
                user.uid as String,
                user.email as String,
              )
              .timeout(const Duration(seconds: 4));
        } catch (_) { /* intentionally silent */ }
      }
    }).ignore();
    // Guarantee Admin Portal stays screenshot-enabled
    applyNativeSecureFlag(false).ignore();
    if (!mounted) return;
    final isLocked = await BiometricService.isLockEnabled(isAdmin: true)
        .timeout(const Duration(seconds: 2), onTimeout: () => false);
    if (!mounted) return;
    context.go(isLocked ? Routes.biometricLock : Routes.adminHome);
  }

  Future<void> _goStudent({
    required dynamic user,
    required String libId,
  }) async {
    final effectiveLibId =
        libId.isNotEmpty ? libId : CurrentLibraryNotifier.defaultLibraryId;
    ref.read(currentLibraryIdProvider.notifier).set(effectiveLibId);
    ref.read(userRoleProvider.notifier).setRole(AppUserRole.student);
    await persistUserRole(
      uid: user.uid as String,
      email: user.email ?? '',
      displayName: user.displayName ?? '',
      role: AppUserRole.student,
      libraryId: effectiveLibId,
    ).timeout(const Duration(seconds: 4), onTimeout: () {});
    AuditLogger().log(
      action: AuditAction.login,
      entityType: AuditEntity.library,
      libraryId: libId,
      details: {'email': FirebaseAuth.instance.currentUser?.email ?? ''},
    ).ignore();

    final authUid = user.uid as String;
    // Save FCM token, topic subscriptions & remote student security sync in background
    // so Google Sign-In NEVER gets stuck on "Loading..." waiting for network/FCM.
    Future<void>(() async {
      String resolvedStudentId = authUid;
      try {
        final token = await NotificationService.getToken()
            .timeout(const Duration(seconds: 4), onTimeout: () => null);
        if (effectiveLibId.isNotEmpty) {
          final q = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(effectiveLibId)
              .collection('students')
              .where('userId', isEqualTo: authUid)
              .limit(1)
              .get()
              .timeout(const Duration(seconds: 4));
          if (q.docs.isNotEmpty) {
            resolvedStudentId = q.docs.first.id;
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString(
              'cached_student_doc_id_${effectiveLibId}_$authUid',
              resolvedStudentId,
            );
            if (token != null) {
              q.docs.first.reference.update({
                'fcmToken': token,
                'fcmUpdatedAt': FieldValue.serverTimestamp(),
              }).ignore();
            }
          } else if (user.email != null && (user.email as String).trim().isNotEmpty) {
            final cleanEmail = (user.email as String).trim().toLowerCase();
            final qEmail = await FirebaseFirestore.instance
                .collection('libraries')
                .doc(effectiveLibId)
                .collection('students')
                .where('email', isEqualTo: cleanEmail)
                .limit(1)
                .get()
                .timeout(const Duration(seconds: 4));
            if (qEmail.docs.isNotEmpty) {
              resolvedStudentId = qEmail.docs.first.id;
              final updateData = <String, dynamic>{'userId': authUid};
              if (token != null) {
                updateData['fcmToken'] = token;
                updateData['fcmUpdatedAt'] = FieldValue.serverTimestamp();
              }
              qEmail.docs.first.reference.update(updateData).ignore();
              final prefs = await SharedPreferences.getInstance();
              await prefs.setString(
                'cached_student_doc_id_${effectiveLibId}_$authUid',
                resolvedStudentId,
              );
            }
          }
        }
        await NotificationService.subscribeToLibraryTopics(
          libraryId: effectiveLibId,
          isAdmin: false,
        ).timeout(const Duration(seconds: 4), onTimeout: () {});
      } catch (_) { /* intentionally silent */ }
      try {
        await BiometricService.restoreStudentSecurityFromFirestore(
          libraryId: effectiveLibId,
          studentId: resolvedStudentId,
          authUid: authUid,
          candidateIds: [resolvedStudentId, authUid],
        ).timeout(const Duration(seconds: 4), onTimeout: () => false);
      } catch (_) { /* intentionally silent */ }
    }).ignore();

    loadScreenshotProtectionFromFirestore(effectiveLibId).ignore();
    final isLocked = await BiometricService.isLockEnabled(
      userId: authUid,
      authUid: authUid,
      libraryId: effectiveLibId,
      candidateIds: [authUid],
    ).timeout(const Duration(seconds: 2), onTimeout: () => false);
    if (!mounted) return;
    context.go(isLocked ? Routes.biometricLock : Routes.studentHome);
  }

  Widget _buildGoogleLogoBadge({double size = 20}) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFDADCE0), width: 1),
      ),
      child: Text(
        'G',
        style: TextStyle(
          color: const Color(0xFF4285F4),
          fontWeight: FontWeight.w800,
          fontSize: size * 0.68,
          height: 1.0,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeLib = ref.watch(currentLibraryProvider).value;
    final isTrial = _isTrialBranding ||
        (activeLib?.subscriptionStatus.trim().toLowerCase() == 'trialing');

    final formPane = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 18.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isTrial)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFBEB),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFD97706).withValues(alpha: 0.45)),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.science_outlined, size: 15, color: Color(0xFFB45309)),
                          SizedBox(width: 6),
                          Text(
                            'TRIAL / TESTING MODE',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                              color: Color(0xFFB45309),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                Align(
                  alignment: Alignment.centerRight,
                  child: ActionChip(
                    avatar: Icon(Icons.translate_rounded, size: 16, color: theme.colorScheme.primary),
                    label: Text(
                      LocaleNotifier.displayNameFor(ref.watch(localeProvider).languageCode),
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    onPressed: () => showLanguagePickerSheet(context, ref),
                  ),
                ),
                const SizedBox(height: 8),
                // App icon — dynamic org branding using ImageService (handles base64 and URLs)
                Builder(
                  builder: (context) {
                    final imageProvider = ImageService.getImageProvider(_libraryLogoUrl);
                    return Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer,
                        shape: BoxShape.circle,
                        image: imageProvider != null
                            ? DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: imageProvider == null
                          ? Icon(
                              Icons.local_library_rounded,
                              size: 56,
                              color: theme.colorScheme.primary,
                            )
                          : null,
                    );
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  _libraryName,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(
                  _libraryTagline ?? 'Smart Study Library & Co-Working Hub',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 56),

                // Single sign-in button — industry standard
                if (_isLoading)
                  Column(
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 16),
                      Text(
                        _loadingStatus,
                        style: TextStyle(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _handleSignIn,
                      icon: _buildGoogleLogoBadge(size: 20),
                      label: Text(
                        AppLocalizations.of(context)?.signInWithGoogle ?? 'Sign in with Google',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(
                            color: theme.colorScheme.outline.withValues(alpha: 0.5)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                const SizedBox(height: 14),

                // Direct Registration for New Students (auto-switches to Waiting List badge when full)
                if (!_isLoading)
                  FutureBuilder<bool>(
                    future: () async {
                      final libId = ref.read(currentLibraryIdProvider) ??
                          CurrentLibraryNotifier.defaultLibraryId;
                      if (libId.isEmpty) return false;
                      final secSnap = await FirebaseFirestore.instance
                          .collection('libraries')
                          .doc(libId)
                          .collection('sections')
                          .get();
                      if (secSnap.docs.isEmpty) return false;
                      int total = 0;
                      int avail = 0;
                      final seatSnaps = await Future.wait(
                        secSnap.docs.map((s) => s.reference.collection('seats').get()),
                      );
                      for (final snap in seatSnaps) {
                        total += snap.size;
                        avail += snap.docs
                            .where((d) => (d.data()['status'] ?? 'available') == 'available')
                            .length;
                      }
                      return total > 0 && avail == 0;
                    }(),
                    builder: (context, capSnap) {
                      final isFull = capSnap.data == true;
                      return SizedBox(
                        width: double.infinity,
                        child: FilledButton.tonalIcon(
                          onPressed: _handleNewStudentRegisterClick,
                          icon: Icon(
                            isFull ? Icons.hourglass_top_rounded : Icons.how_to_reg_rounded,
                            size: 20,
                            color: isFull ? const Color(0xFFB45309) : null,
                          ),
                          label: Text(
                            isFull
                                ? 'Library Full • Join Waiting List'
                                : (AppLocalizations.of(context)?.newStudentRegisterCta ??
                                    'New Student? Register Application'),
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: isFull ? const Color(0xFF92400E) : null,
                            ),
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: isFull ? const Color(0xFFFEF3C7) : null,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                const SizedBox(height: 12),
                if (TenantConfig.isDemoMode && !_isLoading) ...[
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _handleDemoAdminLaunch,
                          icon: const Icon(Icons.rocket_launch_rounded, size: 16),
                          label: const Text('Admin Demo', overflow: TextOverflow.ellipsis),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: _handleDemoStudentLaunch,
                          icon: const Icon(Icons.badge_rounded, size: 16),
                          label: const Text('Student Demo', overflow: TextOverflow.ellipsis),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => context.push(Routes.publicPlans),
                          icon: const Icon(Icons.sell_outlined, size: 16),
                          label: const Text('Plans & Contract', overflow: TextOverflow.ellipsis),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => context.push(Routes.publicFeatures),
                          icon: const Icon(Icons.auto_awesome_outlined, size: 16),
                          label: const Text('Features & ROI', overflow: TextOverflow.ellipsis),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                ],
                Center(
                  child: TextButton.icon(
                    onPressed: () => context.push(Routes.exploreLibrary),
                    icon: const Icon(Icons.storefront_outlined, size: 16),
                    label: Text(
                      TenantConfig.isDemoMode ? 'View Demo Library Info' : 'Library Info & Plans',
                      style: const TextStyle(fontSize: 12.5),
                    ),
                  ),
                ),
                if (TenantConfig.isDemoMode)
                  Builder(
                    builder: (context) {
                      final catalog = ref.watch(salesCatalogProvider).asData?.value ??
                          SalesCatalogConfig.defaultConfig();
                      if (!catalog.salesContact.showOwnerDock) {
                        return const SizedBox.shrink();
                      }
                      final contact = catalog.salesContact;
                      return Container(
                        margin: const EdgeInsets.only(top: 8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '${contact.ownerName} • ${contact.ownerTitle}',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${contact.email} • +91 ${contact.cleanPhone}',
                              style: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 11.5),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    'Verified Dedicated Support',
                                    style: TextStyle(color: Color(0xFFFDE68A), fontSize: 10.5, fontWeight: FontWeight.w600),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    'Direct WhatsApp & Onboarding',
                                    style: TextStyle(color: Color(0xFFBBF7D0), fontSize: 10.5, fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ],
                            ),
                            // Auto-render approved owner testimonials from Reviews & NPS
                            StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                              stream: FirebaseFirestore.instance
                                  .collection('saas_feedback')
                                  .where('isFeatured', isEqualTo: true)
                                  .limit(2)
                                  .snapshots(),
                              builder: (context, snap) {
                                final docs = snap.data?.docs ?? const [];
                                if (docs.isEmpty) return const SizedBox.shrink();
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Column(
                                    children: docs.map((d) {
                                      final m = d.data();
                                      final rating = (m['rating'] as num?)?.toInt() ?? 5;
                                      final org = (m['orgName'] ?? '').toString();
                                      final quote = (m['comment'] ?? '').toString().trim();
                                      if (quote.isEmpty) return const SizedBox.shrink();
                                      return Container(
                                        width: double.infinity,
                                        margin: const EdgeInsets.only(top: 6),
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withValues(alpha: 0.08),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Text(
                                          '${'★' * rating.clamp(1, 5)} "$quote" — $org',
                                          style: const TextStyle(
                                            color: Color(0xFFE2E8F0),
                                            fontSize: 11,
                                            fontStyle: FontStyle.italic,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: FilledButton.icon(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: const Color(0xFF16A34A),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    onPressed: () => ExternalLinkHelper.openWhatsApp(
                                      context,
                                      phone: contact.cleanWhatsapp,
                                      message:
                                          'Hi ${contact.ownerName}, I am testing the LibSpace Demo and want to discuss plans!',
                                    ),
                                    icon: const Icon(Icons.chat_bubble_outline, size: 14),
                                    label: const Text('Get Quote', style: TextStyle(fontSize: 12), overflow: TextOverflow.ellipsis),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      side: const BorderSide(color: Colors.white38),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    onPressed: () => ExternalLinkHelper.dialPhone(
                                      context,
                                      phone: contact.cleanPhone,
                                    ),
                                    icon: const Icon(Icons.phone_outlined, size: 14),
                                    label: const Text('Call Helpline', style: TextStyle(fontSize: 12), overflow: TextOverflow.ellipsis),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                const SizedBox(height: 24),

                // Smart Unified Trust Badge (Centered & Responsive)
                // Clean Smart Portal Security Capsule (Line-by-line hierarchy)
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.verified_user_rounded,
                              size: 14,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              AppLocalizations.of(context)?.smartPortalAccess ??
                                  'Smart Portal Access',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.onSurface,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          AppLocalizations.of(context)?.secureInstantSignIn ??
                              'Secure & Instant Sign-In',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Legal & Compliance Footer (Clean, elegant, line-by-line)
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppLocalizations.of(context)?.byContinuingAgree ??
                            'By continuing, you agree to our',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CozyPressable(
                            onTap: () => context.push(Routes.terms),
                            pressScale: 0.95,
                            child: Text(
                              AppLocalizations.of(context)?.termsOfService ??
                                  'Terms (नियम)',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.primary,
                                decoration: TextDecoration.underline,
                                decorationColor: theme.colorScheme.primary.withValues(alpha: 0.4),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text(
                              '•',
                              style: TextStyle(
                                fontSize: 12,
                                color: theme.colorScheme.outlineVariant,
                              ),
                            ),
                          ),
                          CozyPressable(
                            onTap: () => context.push(Routes.privacyPolicy),
                            pressScale: 0.95,
                            child: Text(
                              AppLocalizations.of(context)?.privacyPolicy ??
                                  'Privacy Policy (गोपनीयता धोरण)',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.primary,
                                decoration: TextDecoration.underline,
                                decorationColor: theme.colorScheme.primary.withValues(alpha: 0.4),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ).animate()
              .fadeIn(duration: 600.ms, curve: Curves.easeOut)
              .slideY(begin: 0.05, end: 0, duration: 600.ms, curve: Curves.easeOutCubic),
            ),
          ),
        ),
      );

    final isDesktop = MediaQuery.sizeOf(context).width >= 900;
    if (!isDesktop) {
      return Scaffold(
        body: SafeArea(child: formPane),
      );
    }

    final cs = theme.colorScheme;
    final logoImg = ImageService.getImageProvider(_libraryLogoUrl);
    return Scaffold(
      body: Row(
        children: [
          // Left full-height branded panel (Desktop Web only — zero mobile impact)
          Expanded(
            flex: 5,
            child: Container(
              height: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    cs.primary,
                    Color.lerp(cs.primary, Colors.black, 0.28) ?? cs.primary,
                  ],
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 56, vertical: 48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: logoImg != null
                        ? Image(image: logoImg, fit: BoxFit.contain)
                        : Icon(Icons.menu_book_rounded, size: 46, color: cs.primary),
                  ),
                  const SizedBox(height: 28),
                  if (isTrial) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.amber.shade200),
                      ),
                      child: const Text(
                        'TRIAL / TESTING PORTAL',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  Text(
                    _libraryName,
                    style: theme.textTheme.displaySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      height: 1.12,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _libraryTagline ?? 'Smart Study Library & Co-Working Hub',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 36),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final feat in const [
                        (Icons.event_seat_rounded, 'Live Desk Map'),
                        (Icons.badge_outlined, 'Digital ID Pass'),
                        (Icons.receipt_long_rounded, 'Instant Receipts'),
                      ])
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(feat.$1, size: 17, color: Colors.white),
                              const SizedBox(width: 8),
                              Text(
                                feat.$2,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Right login form pane
          Expanded(
            flex: 6,
            child: SafeArea(child: formPane),
          ),
        ],
      ),
    );
  }
}
