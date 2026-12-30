import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/services/badge_service.dart';
import 'package:study_library/services/quick_actions_service.dart';
import 'package:study_library/services/seat_widget_service.dart';

/// Shared, safe sign-out confirmation & session cleanup helper
/// used by both [QuickControlCenterSheet] and [SettingsScreen].
class AuthSessionHelper {
  static Future<void> confirmAndSignOut({
    required BuildContext dialogContext,
    required WidgetRef ref,
    String? fallbackLibraryId,
  }) async {
    // Capture Riverpod dependencies BEFORE any caller pops a bottom sheet.
    final authRepo = ref.read(authRepositoryProvider);
    final roleNotifier = ref.read(userRoleProvider.notifier);
    final libNotifier = ref.read(currentLibraryIdProvider.notifier);
    final currentLibId = ref.read(currentLibraryIdProvider) ?? fallbackLibraryId ?? '';
    final l10n = AppLocalizations.of(dialogContext);

    final confirm = await showDialog<bool>(
      context: dialogContext,
      builder: (ctx) => AlertDialog(
        title: Text(l10n?.signOut ?? 'Sign Out'),
        content: Text(
          l10n?.signOutConfirm ?? 'Are you sure you want to sign out of this session?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n?.cancel ?? 'Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n?.signOut ?? 'Sign Out'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await authRepo.signOut(
        libraryId: currentLibId.isNotEmpty ? currentLibId : null,
      );
    } catch (_) {
      await FirebaseAuth.instance.signOut().timeout(const Duration(seconds: 5), onTimeout: () {});
    }

    await BadgeService.clearBadge();
    QuickActionsService.clearShortcuts();
    await SeatWidgetService.clearWidget();
    roleNotifier.clear();
    libNotifier.clear();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cached_current_user_role');
    await prefs.remove('persisted_role');
    await prefs.remove('persisted_uid');
    await prefs.remove('cached_current_library_id');
    await prefs.remove('last_active_route');

    if (dialogContext.mounted) {
      dialogContext.go(Routes.login);
    }
  }
}
