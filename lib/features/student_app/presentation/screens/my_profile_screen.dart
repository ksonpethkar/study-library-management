import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/security/encryption_service.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/models/library_model.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/services/image_service.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/services/form_config_service.dart';
import 'package:study_library/features/settings/presentation/screens/security_settings_dialog.dart';
import 'package:study_library/features/dashboard/presentation/widgets/quick_control_center_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/core/providers/theme_provider.dart';
import 'package:study_library/core/providers/locale_provider.dart';
import 'package:study_library/core/widgets/language_picker_sheet.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/core/error/error_handler.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/core/constants/app_constants.dart';
import 'package:study_library/services/whats_new_service.dart';
import 'package:study_library/services/force_update_service.dart';
import 'package:study_library/core/utils/web_reload_helper.dart';
import 'package:study_library/core/widgets/update_reminder_dialog.dart';
import 'package:study_library/core/widgets/facility_tour_sheet.dart';
import 'package:study_library/core/widgets/cozy_settings_tile.dart';
import 'package:study_library/core/providers/font_settings_provider.dart';
import 'package:study_library/core/widgets/dynamic_form_field_renderer.dart';
import 'package:study_library/core/widgets/student_initials_avatar.dart';
import 'package:study_library/features/settings/presentation/providers/settings_provider.dart';
import 'package:study_library/features/settings/presentation/widgets/typography_settings_sheet.dart';
import 'package:study_library/features/settings/presentation/widgets/owner_feedback_dialog.dart';
import 'package:study_library/services/quick_actions_service.dart';
import 'package:study_library/services/seat_widget_service.dart';

class MyProfileScreen extends ConsumerStatefulWidget {
  const MyProfileScreen({super.key});

  @override
  ConsumerState<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends ConsumerState<MyProfileScreen> {
  bool _isUploadingPhoto = false;

  Future<void> _changePhoto(StudentModel student, String libraryId) async {
    final photoUrl = await ImageService.pickAndUploadImage(
      context: context,
      folder: 'students/${student.id}',
    );

    if (photoUrl != null && mounted) {
      setState(() => _isUploadingPhoto = true);
      try {
        if (photoUrl.length > 500 * 1024) {
          throw Exception('Photo exceeds compressed size limit. Please select a standard portrait photo.');
        }
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('students')
            .doc(student.id)
            .update({
          'photoUrl': photoUrl,
          'avatarType': 'photo',
          'updatedAt': DateTime.now().toIso8601String(),
        });
        final uidToSync = (student.userId != null && student.userId!.isNotEmpty)
            ? student.userId!
            : (FirebaseAuth.instance.currentUser?.uid ?? '');
        if (uidToSync.isNotEmpty) {
          FirebaseFirestore.instance.collection('users').doc(uidToSync).set({
            'photoUrl': photoUrl,
            'updatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true)).ignore();
        }
        if (!mounted) return;
        ref.invalidate(currentStudentProvider);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile photo updated successfully!')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not update profile photo right now. Please try again.')),
          );
        }
      } finally {
        if (mounted) setState(() => _isUploadingPhoto = false);
      }
    }
  }

  void _showHolidaysSheet(String libraryId) {
    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final dateFormat = DateFormat('EEE, dd MMM yyyy');
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          maxChildSize: 0.85,
          builder: (context, scrollController) {
            return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('libraries')
                  .doc(libraryId)
                  .collection('holidays')
                  .snapshots(),
              builder: (context, snapshot) {
                final docs = snapshot.data?.docs ?? [];
                return Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: ListView(
                    controller: scrollController,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          margin: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade400,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.celebration_rounded, color: Theme.of(context).colorScheme.primary),
                          const SizedBox(width: 12),
                          Text('Upcoming Library Holidays', style: Theme.of(context).textTheme.titleLarge),
                        ],
                      ),
                      const Divider(height: 24),
                      if (docs.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(32.0),
                          child: Center(child: Text('No upcoming holidays scheduled. Library is open every day!')),
                        )
                      else
                        ...docs.map((doc) {
                          final data = doc.data();
                          final dateStr = data['date'] as String? ?? '';
                          final date = DateTime.tryParse(dateStr) ?? DateTime.now();
                          final reason = data['reason'] ?? 'Holiday';
                          final isFullDay = data['isFullDay'] ?? true;

                          return Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            child: ListTile(
                              leading: const Icon(Icons.event_busy_rounded, color: Colors.orange),
                              title: Text(reason, style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text(dateFormat.format(date)),
                              trailing: Chip(
                                label: Text(isFullDay ? 'Closed' : 'Half Day', style: const TextStyle(fontSize: 11)),
                                backgroundColor: Colors.orange.withValues(alpha: 0.12),
                              ),
                            ),
                          );
                        }),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Future<void> _contactAdmin(String? phone) async {
    if (phone == null || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Library phone number not configured.')),
      );
      return;
    }
    final url = Uri.parse('tel:$phone');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  void _showPersonnelContactSheet(BuildContext context, ThemeData theme, dynamic library) {
    final personnel = (library is LibraryModel) ? library.populatedPersonnel : <Map<String, String>>[];
    final libName = library?.name.isNotEmpty == true ? library!.name : 'Study Centre';

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 16, 20, 16 + MediaQuery.of(ctx).padding.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Icon(Icons.support_agent_rounded, color: theme.colorScheme.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Library Key Personnel & Support',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          libName,
                          style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (personnel.isEmpty)
                ListTile(
                  leading: const Icon(Icons.phone_rounded, color: Colors.green),
                  title: const Text('Reception Desk'),
                  subtitle: Text(library?.contact ?? 'No phone configured'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.phone, color: Colors.green),
                        onPressed: () => _contactAdmin(library?.contact),
                      ),
                    ],
                  ),
                )
              else
                ...personnel.map((p) {
                  final role = p['role'] ?? 'Staff';
                  final name = p['name'] ?? '';
                  final phone = p['contact'] ?? '';
                  final cleanPhone = phone.replaceAll(RegExp(r'\D'), '');
                  final waPhone = cleanPhone.startsWith('91') || cleanPhone.length > 10 ? cleanPhone : '91$cleanPhone';

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.12),
                          child: Icon(
                            role.toLowerCase().contains('owner')
                                ? Icons.person_pin_rounded
                                : (role.toLowerCase().contains('admin')
                                    ? Icons.admin_panel_settings_rounded
                                    : Icons.support_agent_rounded),
                            size: 20,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  role.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w800,
                                    color: theme.colorScheme.primary,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              Text(phone, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant)),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton.filledTonal(
                              icon: const Icon(Icons.phone_rounded, color: Colors.green, size: 18),
                              tooltip: 'Call $role',
                              onPressed: () => _contactAdmin(phone),
                            ),
                            const SizedBox(width: 6),
                            IconButton.filledTonal(
                              icon: const Icon(Icons.chat_bubble_rounded, color: Color(0xFF25D366), size: 18),
                              tooltip: 'WhatsApp $role',
                              onPressed: () async {
                                final msg = Uri.encodeComponent('Hello $name ($role), I am a student at $libName and need assistance.');
                                final uri = Uri.parse('https://wa.me/$waPhone?text=$msg');
                                if (await canLaunchUrl(uri)) {
                                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                                }
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _checkForUpdates() async {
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

    if (!mounted) return;
    final updateState = ref.read(updateServiceProvider);

    if (updateState.status == UpdateStatus.optionalUpdate ||
        updateState.status == UpdateStatus.forceUpdate) {
      if (kIsWeb) {
        ScaffoldMessenger.of(context).showSnackBar(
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(updateState.errorMessage ?? 'Could not reach update server. Check your connection.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red.shade700,
        ),
      );
    } else if (updateState.errorMessage != null && updateState.errorMessage!.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(updateState.errorMessage!),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.amber.shade800,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(kIsWeb
              ? 'Student portal is running the latest version (${AppConstants.appVersion}).'
              : 'Your app is on the latest version (${AppConstants.appVersion})!'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green.shade700,
        ),
      );
    }
  }

  void _showAboutDialog(dynamic library) {
    final theme = Theme.of(context);
    final libName = (library is LibraryModel && library.name.isNotEmpty) ? library.name : 'Study Library';
    final libAddress = (library is LibraryModel && library.address.isNotEmpty) ? library.address : 'Address not configured';
    final libContact = (library is LibraryModel && library.contact.isNotEmpty) ? library.contact : 'Helpline not configured';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.local_library_rounded, color: Theme.of(ctx).colorScheme.primary, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                libName,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$libName is equipped with dedicated personal desks, ergonomic chairs, high-speed Wi-Fi, and 24/7 security surveillance.',
              style: TextStyle(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(child: Text(libAddress, style: const TextStyle(fontSize: 12))),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.phone_outlined, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(child: Text(libContact, style: const TextStyle(fontSize: 12))),
              ],
            ),
            if (library is LibraryModel && library.operatingHours.isNotEmpty) ...[
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.schedule_outlined, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(child: Text('Hours: ${library.operatingHours}', style: const TextStyle(fontSize: 12))),
                ],
              ),
            ],
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('App Version', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'v${AppConstants.appVersion}+${AppConstants.buildNumber}',
                      textAlign: TextAlign.end,
                      style: const TextStyle(fontSize: 12, fontFamily: 'monospace', fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showSocialLinksSheet(BuildContext context, LibraryModel library) {
    final links = library.socialLinks;
    if (links.isEmpty) return;

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        final theme = Theme.of(sheetCtx);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.share_rounded, color: theme.colorScheme.primary, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Connect with ${library.name}',
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Official community links & social channels',
                            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: links.entries.map((entry) {
                      final platform = entry.key.trim().toLowerCase();
                      final url = entry.value.trim();
                      if (url.isEmpty) return const SizedBox.shrink();

                      IconData icon = Icons.link_rounded;
                      Color color = theme.colorScheme.primary;

                      if (platform.contains('wa') || platform.contains('whatsapp')) {
                        icon = Icons.chat_bubble_rounded;
                        color = const Color(0xFF25D366);
                      } else if (platform.contains('tg') || platform.contains('telegram')) {
                        icon = Icons.send_rounded;
                        color = const Color(0xFF0088CC);
                      } else if (platform.contains('insta') || platform.contains('instagram')) {
                        icon = Icons.camera_alt_rounded;
                        color = const Color(0xFFE4405F);
                      } else if (platform.contains('yt') || platform.contains('youtube')) {
                        icon = Icons.play_circle_filled_rounded;
                        color = const Color(0xFFFF0000);
                      } else if (platform.contains('map') || platform.contains('location')) {
                        icon = Icons.map_rounded;
                        color = const Color(0xFFEA580C);
                      } else if (platform.contains('web') || platform.contains('site')) {
                        icon = Icons.language_rounded;
                        color = const Color(0xFF0284C7);
                      }

                      final label = entry.key[0].toUpperCase() + entry.key.substring(1);

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: color.withValues(alpha: 0.15),
                          child: Icon(icon, color: color, size: 20),
                        ),
                        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Text(
                          url,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        onTap: () async {
                          Navigator.of(sheetCtx).pop();
                          final uri = Uri.tryParse(url.startsWith('http') ? url : 'https://$url');
                          if (uri != null && await canLaunchUrl(uri)) {
                            await launchUrl(uri, mode: LaunchMode.externalApplication);
                          }
                        },
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _signOut() async {
    final lib = ref.read(currentLibraryProvider).value;
    final libName = lib?.name.isNotEmpty == true ? ' from ${lib!.name}' : '';
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sign Out'),
        content: Text('Are you sure you want to sign out$libName?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Sign Out')),
        ],
      ),
    );

    if (confirm == true) {
      if (!mounted) return;
      final currentLibId = ref.read(currentLibraryIdProvider);
      // 1. Sign out of auth repository first so FirebaseAuth.instance.currentUser becomes null
      try {
        await ref.read(authRepositoryProvider).signOut(libraryId: currentLibId);
      } catch (_) {
        await FirebaseAuth.instance.signOut().timeout(const Duration(seconds: 5), onTimeout: () {});
      }
      // 2. Clear role, shortcuts, home widget & cached preferences
      QuickActionsService.clearShortcuts();
      await SeatWidgetService.clearWidget();
      if (!mounted) return;
      ref.read(userRoleProvider.notifier).clear();
      ref.read(currentLibraryIdProvider.notifier).clear();
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('cached_current_user_role');
      await prefs.remove('persisted_role');
      await prefs.remove('persisted_uid');
      await prefs.remove('cached_current_library_id');
      await prefs.remove('last_active_route');
      // 3. Immediately route to Login screen
      if (mounted) {
        context.go(Routes.login);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final studentAsync = ref.watch(currentStudentProvider);
    final libraryAsync = ref.watch(currentLibraryProvider);
    final libraryId = ref.watch(currentLibraryIdProvider) ?? '';
    final library = libraryAsync.value;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(Routes.studentHome);
        }
      },
      child: Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back to Home',
          onPressed: () => context.canPop() ? context.pop() : context.go(Routes.studentHome),
        ),
        title: Text(AppLocalizations.of(context)?.navProfile ?? 'My Profile'),
        centerTitle: true,
        actions: [
          if (studentAsync.value != null)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: 'Edit Profile',
              onPressed: () => _showEditProfileSheet(context, ref, studentAsync.value!),
            ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Sign Out',
            onPressed: _signOut,
          ),
        ],
      ),
      body: studentAsync.when(
        data: (student) {
          if (student == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.person_off_outlined, size: 72, color: theme.colorScheme.outline),
                    const SizedBox(height: 16),
                    Text('Student Profile Not Linked', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(
                      'This account is not associated with an enrolled student yet.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () => context.push(Routes.studentRegister),
                      child: const Text('Register for Admission'),
                    ),
                  ],
                ),
              ),
            );
          }

          final hasPhoto = student.photoUrl.isNotEmpty;
          final libPrefix = ref.watch(currentLibraryProvider).value?.membershipPrefix;
          final prefix = (libPrefix != null && libPrefix.isNotEmpty) ? libPrefix : 'CC';
          final membershipId = student.membershipNumber?.isNotEmpty == true
              ? student.membershipNumber!
              : '$prefix${student.id.length >= 8 ? student.id.substring(0, 8).toUpperCase() : student.id.toUpperCase()}';

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
            children: [
              // 1. Executive Student Passport Header Card
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: theme.brightness == Brightness.dark
                        ? [const Color(0xFF0F172A), const Color(0xFF1E1B4B)]
                        : [const Color(0xFF1E1B4B), const Color(0xFF312E81)],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: const Color(0xFF6366F1).withValues(alpha: 0.35),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF312E81).withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: (student.kycVerified ? const Color(0xFF0284C7) : const Color(0xFFF59E0B)).withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: (student.kycVerified ? const Color(0xFF38BDF8) : const Color(0xFFF59E0B)).withValues(alpha: 0.5),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                student.kycVerified ? Icons.verified_rounded : Icons.pending_outlined,
                                size: 12,
                                color: student.kycVerified ? const Color(0xFF38BDF8) : const Color(0xFFF59E0B),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                student.kycVerified ? 'VERIFIED STUDENT' : 'KYC PENDING',
                                style: TextStyle(
                                  color: student.kycVerified ? const Color(0xFF38BDF8) : const Color(0xFFF59E0B),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if ((student.targetExamName != null && student.targetExamName!.trim().isNotEmpty) ||
                            (student.customFields['prep'] != null && student.customFields['prep'].toString().trim().isNotEmpty))
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF59E0B).withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.4)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.track_changes_rounded, size: 12, color: Color(0xFFFCD34D)),
                                const SizedBox(width: 4),
                                Text(
                                  'Target: ${student.targetExamName?.trim().isNotEmpty == true ? student.targetExamName!.trim() : student.customFields['prep'].toString().trim()}',
                                  style: const TextStyle(
                                    color: Color(0xFFFCD34D),
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Avatar with Camera Upload Icon
                    Center(
                      child: Stack(
                        children: [
                          GestureDetector(
                            onTap: hasPhoto
                                ? () => ImageService.showImageViewer(
                                      context,
                                      imageUrl: student.photoUrl,
                                      title: student.name,
                                    )
                                : null,
                            child: Builder(
                              builder: (context) {
                                final photoProvider = ImageService.getImageProvider(student.photoUrl);
                                return CircleAvatar(
                                  radius: 46,
                                  backgroundColor: const Color(0xFF312E81),
                                  child: ClipOval(
                                    child: photoProvider != null
                                        ? Image(
                                            image: photoProvider,
                                            width: 92,
                                            height: 92,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) =>
                                                StudentInitialsAvatar(
                                              name: student.name,
                                              seed: student.id,
                                              radius: 46,
                                            ),
                                          )
                                        : StudentInitialsAvatar(
                                            name: student.name,
                                            seed: student.id,
                                            radius: 46,
                                          ),
                                  ),
                                );
                              },
                            ),
                          ),
                          if (_isUploadingPhoto)
                            const Positioned.fill(
                              child: CircleAvatar(
                                backgroundColor: Colors.black45,
                                child: CircularProgressIndicator(color: Colors.white),
                              ),
                            ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Material(
                              color: const Color(0xFF6366F1),
                              shape: const CircleBorder(),
                              elevation: 4,
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: () => _changePhoto(student, libraryId),
                                child: const Padding(
                                  padding: EdgeInsets.all(7.0),
                                  child: Icon(Icons.camera_alt_rounded, size: 16, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (!hasPhoto) ...[
                      Center(
                        child: ActionChip(
                          avatar: const Icon(Icons.add_a_photo_rounded, size: 15, color: Colors.white),
                          backgroundColor: const Color(0xFF4F46E5),
                          side: BorderSide.none,
                          label: const Text(
                            'Add your photo for Digital ID',
                            style: TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w600),
                          ),
                          onPressed: () => _changePhoto(student, libraryId),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],

                    Text(
                      student.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (student.college.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        '${student.course.isNotEmpty ? "${student.course} • " : ""}${student.college}',
                        style: const TextStyle(fontSize: 12, color: Color(0xFFC7D2FE)),
                        textAlign: TextAlign.center,
                      ),
                    ],
                    const SizedBox(height: 14),

                    // Chips Row (ID & Seat)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B).withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFF334155)),
                          ),
                          child: Text(
                            'ID: $membershipId',
                            style: const TextStyle(
                              color: Color(0xFFCBD5E1),
                              fontSize: 11,
                              fontFamily: 'monospace',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (student.seatId != null && student.seatId!.isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981).withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.4)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.chair_rounded, size: 12, color: Color(0xFF34D399)),
                                const SizedBox(width: 4),
                                Text(
                                  SeatHelper.formatSeatLabel(seatId: student.seatId),
                                  style: const TextStyle(
                                    color: Color(0xFF34D399),
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (student.dob != null &&
                        student.dob!.month == DateTime.now().month &&
                        student.dob!.day == DateTime.now().day) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFF59E0B), Color(0xFFEA580C)],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          '🎂 Happy Birthday, Scholar!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Live Pending Profile Update Request Banner (Current vs Requested)
              if (libraryId.isNotEmpty)
                StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: FirebaseFirestore.instance
                      .collection('libraries')
                      .doc(libraryId)
                      .collection('requests')
                      .where('studentId', isEqualTo: student.id)
                      .snapshots()
                      .handleError((_) {}),
                  builder: (context, reqSnap) {
                    final docs = reqSnap.data?.docs ?? [];
                    final pendingUpdates = docs.where((d) {
                      final m = d.data();
                      return (m['status'] ?? '').toString().toLowerCase() == 'pending' &&
                          (m['type'] ?? '').toString().toLowerCase() == 'profile_update';
                    }).toList();
                    if (pendingUpdates.isEmpty) return const SizedBox.shrink();

                    final reqData = pendingUpdates.first.data();
                    final cur = reqData['currentData'] is Map ? Map<String, dynamic>.from(reqData['currentData'] as Map) : <String, dynamic>{};
                    final prop = reqData['proposedData'] is Map ? Map<String, dynamic>.from(reqData['proposedData'] as Map) : <String, dynamic>{};
                    final changedRows = <MapEntry<String, String>>[];
                    const labels = {
                      'fatherName': 'Father / Guardian',
                      'bloodGroup': 'Blood Group',
                      'email': 'Email',
                      'emergencyContact': 'Emergency Contact',
                      'address': 'Address',
                      'pincode': 'Pincode',
                      'prep': 'Target Exam',
                      'college': 'College',
                      'course': 'Course',
                      'year': 'Year',
                      'rollNumber': 'Roll No.',
                    };
                    for (final entry in labels.entries) {
                      if (!prop.containsKey(entry.key)) continue;
                      final oldV = (cur[entry.key] ?? '').toString().trim();
                      final newV = (prop[entry.key] ?? '').toString().trim();
                      if (oldV != newV) {
                        changedRows.add(MapEntry(entry.value, '${oldV.isEmpty ? "—" : oldV} → ${newV.isEmpty ? "—" : newV}'));
                      }
                    }

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.amber.withValues(alpha: 0.45)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.hourglass_top_rounded, color: Color(0xFFD97706), size: 18),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  'Profile Update Pending Admin Approval',
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5, color: Color(0xFFB45309)),
                                ),
                              ),
                            ],
                          ),
                          if (changedRows.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            ...changedRows.map((r) => Padding(
                                  padding: const EdgeInsets.only(bottom: 3),
                                  child: Text(
                                    '• ${r.key}: ${r.value}',
                                    style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                                  ),
                                )),
                          ],
                        ],
                      ),
                    );
                  },
                ),

              // 2. Bento Info Grid (Gated by Form Builder visibility & showOnProfile)
              Builder(
                builder: (context) {
                  final formFields = ref.watch(formConfigStreamProvider).value ?? FormConfigService.defaultBuiltinFields;
                  bool vis(String id) => FormConfigService.isFieldVisibleOnSurface(formFields, id, profile: true);
                  String lbl(String id, String def) => FormConfigService.getFieldLabel(formFields, id, def);

                  final showContactTile = vis('phone') || (vis('email') && student.email.isNotEmpty);
                  final showEmergTile = vis('emergencyContact') || vis('fatherName');
                  final showGovBloodTile = vis('govId') || vis('bloodGroup');
                  final showResTile = vis('address') || vis('pincode');

                  final targetExam = FormConfigService.resolveStudentFieldValue(student, 'prep');
                  final rollNo = FormConfigService.resolveStudentFieldValue(student, 'rollNumber');
                  final showAcademicRow =
                      (vis('prep') && targetExam.isNotEmpty) ||
                      (vis('college') && student.college.isNotEmpty) ||
                      (vis('course') && student.course.isNotEmpty) ||
                      (vis('year') && student.year.isNotEmpty) ||
                      (vis('rollNumber') && rollNo.isNotEmpty);

                  final customProfileFields = FormConfigService.getSurfaceFields(
                    formFields,
                    onProfile: true,
                    builtinFilter: false,
                  ).where((f) {
                    final fid = (f['id'] ?? '').toString();
                    return fid.isNotEmpty &&
                        !FormConfigService.isInternalKey(fid) &&
                        (student.customFields[fid]?.toString().trim().isNotEmpty ?? false);
                  }).toList();

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if ((vis('dob') && student.dob != null) || vis('gender')) ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                          ),
                          child: Row(
                            children: [
                              if (vis('dob') && student.dob != null)
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        lbl('dob', 'Date of Birth').toUpperCase(),
                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.5,
                                          color: theme.colorScheme.primary,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        DateFormat('dd MMM yyyy').format(student.dob!),
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                              if (vis('gender'))
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        lbl('gender', 'Gender').toUpperCase(),
                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.5,
                                          color: theme.colorScheme.primary,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        student.gender.name.toUpperCase(),
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                      if (showContactTile || showEmergTile) ...[
                        Row(
                          children: [
                            if (showContactTile)
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surfaceContainerLow,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(Icons.phone_outlined, size: 14, color: theme.colorScheme.primary),
                                          const SizedBox(width: 4),
                                          Text(
                                            'DIRECT CONTACT',
                                            style: TextStyle(
                                              fontSize: 9,
                                              fontWeight: FontWeight.w800,
                                              letterSpacing: 0.5,
                                              color: theme.colorScheme.primary,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      if (vis('phone'))
                                        Text(student.phone, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                      if (vis('email') && student.email.isNotEmpty)
                                        Text(student.email, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant), overflow: TextOverflow.ellipsis),
                                    ],
                                  ),
                                ),
                              ),
                            if (showContactTile && showEmergTile) const SizedBox(width: 10),
                            if (showEmergTile)
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surfaceContainerLow,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Row(
                                        children: [
                                          Icon(Icons.emergency_outlined, size: 14, color: Colors.red),
                                          SizedBox(width: 4),
                                          Text(
                                            'EMERGENCY',
                                            style: TextStyle(
                                              fontSize: 9,
                                              fontWeight: FontWeight.w800,
                                              letterSpacing: 0.5,
                                              color: Colors.red,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      if (vis('emergencyContact'))
                                        Text(
                                          student.emergencyContact.isNotEmpty ? student.emergencyContact : 'Not Provided',
                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                        ),
                                      if (vis('fatherName'))
                                        Text(
                                          '${lbl('fatherName', 'Guardian')}: ${student.fatherName.isNotEmpty ? student.fatherName : "Not Provided"}',
                                          style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                      ],
                      if (showGovBloodTile || showResTile) ...[
                        Row(
                          children: [
                            if (showGovBloodTile)
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surfaceContainerLow,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Row(
                                        children: [
                                          Icon(Icons.badge_outlined, size: 14, color: Colors.amber),
                                          SizedBox(width: 4),
                                          Text(
                                            'GOVT ID & BLOOD',
                                            style: TextStyle(
                                              fontSize: 9,
                                              fontWeight: FontWeight.w800,
                                              letterSpacing: 0.5,
                                              color: Colors.amber,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      if (vis('govId'))
                                        Builder(
                                          builder: (context) {
                                            final raw = student.govIdNumber.trim();
                                            String effectiveId = '';
                                            if (raw.isNotEmpty) {
                                              String attempt = EncryptionService.safeDecryptGovId(raw, libraryId);
                                              if (attempt.contains('=') || attempt.length > 20) {
                                                attempt = EncryptionService.safeDecryptGovId(attempt, libraryId);
                                              }
                                              if (attempt.isNotEmpty && attempt != '••••••••' && !attempt.contains('=') && attempt.length <= 20) {
                                                effectiveId = attempt;
                                              } else if (!raw.contains('=') && raw.length <= 20) {
                                                effectiveId = raw;
                                              } else {
                                                effectiveId = '••••••••';
                                              }
                                            }

                                            String formattedGovId;
                                            final cleanGov = effectiveId.replaceAll(' ', '');
                                            if (cleanGov.isEmpty) {
                                              formattedGovId = 'ID: Not Provided';
                                            } else if (cleanGov.length == 12 && RegExp(r'^\d+$').hasMatch(cleanGov)) {
                                              formattedGovId = 'ID: •••• •••• ${cleanGov.substring(8)}';
                                            } else if (cleanGov.length == 10 && RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$').hasMatch(cleanGov)) {
                                              formattedGovId = 'PAN: ••••••${cleanGov.substring(6)}';
                                            } else if (cleanGov.length > 4 && cleanGov != '••••••••' && !cleanGov.contains('=') && cleanGov.length <= 20) {
                                              formattedGovId = 'ID: •••• ${cleanGov.substring(cleanGov.length - 4)}';
                                            } else {
                                              formattedGovId = 'ID: Verified';
                                            }

                                            return Text(
                                              formattedGovId,
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, fontFamily: 'monospace'),
                                            );
                                          },
                                        ),
                                      if (vis('bloodGroup'))
                                        Text(
                                          '${lbl('bloodGroup', 'Blood Group')}: ${(student.bloodGroup?.trim().isNotEmpty == true) ? student.bloodGroup! : "Not Set"}',
                                          style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            if (showGovBloodTile && showResTile) const SizedBox(width: 10),
                            if (showResTile)
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surfaceContainerLow,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Row(
                                        children: [
                                          Icon(Icons.location_on_outlined, size: 14, color: Colors.green),
                                          SizedBox(width: 4),
                                          Text(
                                            'RESIDENCE',
                                            style: TextStyle(
                                              fontSize: 9,
                                              fontWeight: FontWeight.w800,
                                              letterSpacing: 0.5,
                                              color: Colors.green,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      if (vis('address'))
                                        Text(
                                          student.address.isNotEmpty ? student.address : 'Not Provided',
                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      if (vis('pincode'))
                                        Text(
                                          student.pincode.isNotEmpty
                                              ? '${lbl('pincode', 'Pincode')}: ${student.pincode}'
                                              : '${lbl('pincode', 'Pincode')}: Not Provided',
                                          style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                      ],
                      if (showAcademicRow || customProfileFields.isNotEmpty) ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.school_outlined, size: 14, color: theme.colorScheme.primary),
                                  const SizedBox(width: 4),
                                  Text(
                                    'ACADEMICS & ADDITIONAL DETAILS',
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.5,
                                      color: theme.colorScheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (vis('prep') && targetExam.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text('${lbl('prep', 'Target Exam')}: $targetExam', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                                ),
                              if (vis('college') && student.college.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text('${lbl('college', 'College')}: ${student.college}', style: const TextStyle(fontSize: 12)),
                                ),
                              if (vis('course') && student.course.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text(
                                    '${lbl('course', 'Course')}: ${student.course}${(vis('year') && student.year.isNotEmpty) ? " (${student.year})" : ""}',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              if (vis('year') && student.course.isEmpty && student.year.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text('${lbl('year', 'Year / Sem')}: ${student.year}', style: const TextStyle(fontSize: 12)),
                                ),
                              if (vis('rollNumber') && rollNo.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text('${lbl('rollNumber', 'Roll No.')}: $rollNo', style: const TextStyle(fontSize: 12)),
                                ),
                              for (final cf in customProfileFields)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text(
                                    '${cf['label'] ?? cf['id']}: ${student.customFields[cf['id']]}',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),

              // 3. Modern Settings Group 1: Access & Pass
              CozySettingsCard(
                margin: EdgeInsets.zero,
                children: [
                  CozySettingsTile(
                    icon: Icons.fingerprint_rounded,
                    iconColor: const Color(0xFF4F46E5),
                    title: AppLocalizations.of(context)?.securitySettings ?? 'Biometric & PIN App Lock',
                    subtitle: 'Protect pass, receipts & records with PIN',
                    onTap: () => SecuritySettingsDialog.show(
                      context,
                      isStudent: true,
                      studentId: student.id,
                      authUid: student.userId ?? FirebaseAuth.instance.currentUser?.uid,
                      libraryId: libraryId,
                    ),
                  ),
                  const CozySettingsDivider(),
                  CozySettingsTile(
                    icon: Icons.lock_outline_rounded,
                    iconColor: const Color(0xFFEF4444),
                    title: 'Instant Screen Lock',
                    subtitle: 'Immediately shield my pass, seat & details now',
                    trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                    onTap: () {
                      QuickControlCenterSheet.triggerInstantLock(
                        context,
                        ref,
                        isStudent: true,
                        studentId: student.id,
                        authUid: student.userId ?? FirebaseAuth.instance.currentUser?.uid,
                        libraryId: libraryId,
                      );
                    },
                  ),
                  const CozySettingsDivider(),
                  CozySettingsTile(
                    icon: Icons.calendar_today_rounded,
                    iconColor: const Color(0xFFD97706),
                    title: AppLocalizations.of(context)?.upcomingHolidays ?? 'Upcoming Library Holidays',
                    subtitle: AppLocalizations.of(context)?.upcomingHolidaysSubtitle ?? 'View scheduled maintenance & closures',
                    onTap: () => _showHolidaysSheet(libraryId),
                  ),
                  const CozySettingsDivider(),
                  CozySettingsTile(
                    icon: Icons.support_agent_rounded,
                    iconColor: const Color(0xFF059669),
                    title: (library is LibraryModel && library.populatedPersonnel.isNotEmpty)
                        ? '${library.populatedPersonnel.first['role']}: ${library.populatedPersonnel.first['name']}'
                        : (library?.adminName.isNotEmpty == true ? 'Helpline: ${library!.adminName}' : 'Reception Helpline'),
                    subtitle: (library is LibraryModel && library.populatedPersonnel.length > 1)
                        ? '${library.populatedPersonnel.length} Contacts (Owner, Admin, Manager) • Tap to view'
                        : (library?.contact ?? 'Call library team'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.phone_rounded, color: Colors.green, size: 20),
                        if (library is LibraryModel && library.populatedPersonnel.length > 1) ...[
                          const SizedBox(width: 4),
                          const Icon(Icons.chevron_right_rounded, size: 20),
                        ],
                      ],
                    ),
                    onTap: () {
                      if (library is LibraryModel && library.populatedPersonnel.isNotEmpty) {
                        _showPersonnelContactSheet(context, theme, library);
                      } else {
                        _contactAdmin(library?.contact);
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // 4. Modern Settings Group 2: Guidelines, Feedback & Theme
              CozySettingsCard(
                margin: EdgeInsets.zero,
                children: [
                  if (library is LibraryModel && library.operatingHours.trim().isNotEmpty) ...[
                    CozySettingsTile(
                      icon: Icons.schedule_rounded,
                      iconColor: const Color(0xFF0D9488),
                      title: 'Operating Hours',
                      subtitle: library.operatingHours,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('🕒 Study Centre Open Hours: ${library.operatingHours}'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                    const CozySettingsDivider(),
                  ],
                  if (library is LibraryModel && library.googleMapsUrl.trim().isNotEmpty) ...[
                    CozySettingsTile(
                      icon: Icons.map_rounded,
                      iconColor: const Color(0xFFEA580C),
                      title: 'Location & Directions',
                      subtitle: 'Find ${library.name} on Google Maps',
                      onTap: () async {
                        final uri = Uri.tryParse(library.googleMapsUrl);
                        if (uri != null && await canLaunchUrl(uri)) {
                          await launchUrl(uri, mode: LaunchMode.externalApplication);
                        } else if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Unable to open Google Maps location.')),
                          );
                        }
                      },
                    ),
                    const CozySettingsDivider(),
                  ],
                  if (library is LibraryModel && library.socialLinks.isNotEmpty) ...[
                    CozySettingsTile(
                      icon: Icons.share_rounded,
                      iconColor: const Color(0xFF2563EB),
                      title: 'Social & Community Links',
                      subtitle: 'Connect with community pages & channels',
                      onTap: () => _showSocialLinksSheet(context, library),
                    ),
                    const CozySettingsDivider(),
                  ],
                  CozySettingsTile(
                    icon: Icons.gavel_rounded,
                    iconColor: const Color(0xFF7C3AED),
                    title: AppLocalizations.of(context)?.libraryFacilitiesTour ?? 'Library Facilities & Rules Tour',
                    subtitle: AppLocalizations.of(context)?.libraryFacilitiesTourSubtitle ?? 'Code of conduct, silence hours & guidelines',
                    onTap: () => FacilityTourSheet.show(context, force: true),
                  ),
                  const CozySettingsDivider(),
                  CozySettingsTile(
                    icon: Icons.rate_review_rounded,
                    iconColor: const Color(0xFFDB2777),
                    title: AppLocalizations.of(context)?.sendFeedback ?? 'Send Feedback / Suggestion',
                    subtitle: AppLocalizations.of(context)?.sendFeedbackSubtitle ?? 'Share your ideas or report a facility issue',
                    onTap: () => context.push(Routes.studentFeedback),
                  ),
                  const CozySettingsDivider(),
                  Consumer(
                    builder: (context, ref, _) {
                      final themeMode = ref.watch(themeNotifierProvider);
                      final isDark = themeMode == ThemeMode.dark;
                      return CozySettingsTile(
                        icon: isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                        iconColor: Colors.amber.shade700,
                        title: AppLocalizations.of(context)?.darkMode ?? 'Dark Mode',
                        subtitle: isDark
                            ? (AppLocalizations.of(context)?.darkThemeEnabled ?? 'Dark theme enabled')
                            : (AppLocalizations.of(context)?.lightThemeEnabled ?? 'Light theme enabled'),
                        trailing: Switch(
                          value: isDark,
                          onChanged: (_) {
                            HapticFeedback.lightImpact();
                            ref.read(themeNotifierProvider.notifier).toggleTheme();
                          },
                        ),
                        onTap: () {
                          HapticFeedback.lightImpact();
                          ref.read(themeNotifierProvider.notifier).toggleTheme();
                        },
                      );
                    },
                  ),
                  const CozySettingsDivider(),
                  Consumer(
                    builder: (context, ref, _) {
                      final fontSettings = ref.watch(fontSettingsProvider);
                      return CozySettingsTile(
                        icon: Icons.format_size_rounded,
                        iconColor: const Color(0xFF8B5CF6),
                        title: AppLocalizations.of(context)?.typographyAndText ?? 'Typography & Text Size',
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
                        onTap: () {
                          HapticFeedback.lightImpact();
                          TypographySettingsSheet.show(context);
                        },
                      );
                    },
                  ),
                  const CozySettingsDivider(),
                  Consumer(
                    builder: (context, ref, _) {
                      final currentCode = ref.watch(localeProvider).languageCode;
                      final l10n = AppLocalizations.of(context);
                      return CozySettingsTile(
                        icon: Icons.translate_rounded,
                        iconColor: const Color(0xFF0284C7),
                        title: l10n?.appLanguage ?? 'App Language',
                        subtitle: l10n?.languageSubtitle ?? 'Choose your personal display language',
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
                        onTap: () {
                          HapticFeedback.lightImpact();
                          showLanguagePickerSheet(context, ref);
                        },
                      );
                    },
                  ),
                  const CozySettingsDivider(),
                  CozySettingsTile(
                    icon: Icons.auto_awesome_rounded,
                    iconColor: const Color(0xFF7C3AED),
                    title: '${AppLocalizations.of(context)?.whatsNew ?? "What's New"} • ${library?.name.isNotEmpty == true ? library!.name : AppConstants.appName}',
                    subtitle: AppLocalizations.of(context)?.whatsNewSubtitle ?? 'Explore latest student tools & automations',
                    onTap: () => WhatsNewService.showChangelog(context, isStudent: true),
                  ),
                  const CozySettingsDivider(),
                  CozySettingsTile(
                    icon: Icons.system_update_rounded,
                    iconColor: const Color(0xFF0284C7),
                    title: AppLocalizations.of(context)?.checkForUpdatesTitle ?? 'Check for Updates',
                    subtitle: 'v${AppConstants.appVersion}+${AppConstants.buildNumber} • Tap to check',
                    onTap: _checkForUpdates,
                  ),
                  const CozySettingsDivider(),
                  CozySettingsTile(
                    icon: Icons.description_outlined,
                    iconColor: const Color(0xFF4F46E5),
                    title: AppLocalizations.of(context)?.termsOfService ?? 'Terms of Service',
                    subtitle: AppLocalizations.of(context)?.termsSubtitle ?? 'Study hall guidelines & membership policy',
                    onTap: () => context.push(Routes.terms),
                  ),
                  const CozySettingsDivider(),
                  CozySettingsTile(
                    icon: Icons.shield_outlined,
                    iconColor: const Color(0xFF10B981),
                    title: AppLocalizations.of(context)?.privacyPolicy ?? 'Privacy Policy',
                    subtitle: AppLocalizations.of(context)?.privacySubtitle ?? 'Data protection & privacy guidelines',
                    onTap: () => context.push(Routes.privacyPolicy),
                  ),
                  const CozySettingsDivider(),
                  CozySettingsTile(
                    icon: Icons.star_rate_rounded,
                    iconColor: const Color(0xFFF59E0B),
                    title: switch (Localizations.localeOf(context).languageCode) {
                      'mr' => 'LibSpace ला रेट व रिव्ह्यू द्या',
                      'hi' => 'LibSpace को रेट और रिव्यू दें',
                      _ => 'Rate & Review LibSpace',
                    },
                    subtitle: switch (Localizations.localeOf(context).languageCode) {
                      'mr' => 'तुमचा ॲप अनुभव व सूचना शेअर करा (1–5★)',
                      'hi' => 'अपना ऐप अनुभव और सुझाव साझा करें (1–5★)',
                      _ => 'Share your app experience & suggestions (1–5★)',
                    },
                    onTap: () => OwnerFeedbackDialog.show(context, isStudent: true),
                  ),
                  const CozySettingsDivider(),
                  CozySettingsTile(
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
                      final libId = library?.id ?? '';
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
                  CozySettingsTile(
                    icon: Icons.info_outline_rounded,
                    iconColor: const Color(0xFF2563EB),
                    title: 'About ${library?.name.isNotEmpty == true ? library!.name : AppConstants.appName}',
                    subtitle: 'Facility details & system info',
                    onTap: () => _showAboutDialog(library),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 6. Danger Zone Sign Out
              OutlinedButton.icon(
                icon: const Icon(Icons.logout_rounded, color: Color(0xFFEF4444), size: 18),
                label: Text('Sign Out from ${library?.name ?? "Study Centre"}', style: const TextStyle(color: Color(0xFFEF4444), fontWeight: FontWeight.bold)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFEF4444)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: _signOut,
              ),
              const SizedBox(height: 32),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.sync_problem_rounded, size: 54, color: theme.colorScheme.primary),
                const SizedBox(height: 14),
                Text(
                  'Profile Syncing',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  ErrorHandler.handleError(err),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Retry'),
                  onPressed: () {
                    ref.invalidate(currentStudentProvider);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }
}

class _GovIdTile extends StatefulWidget {
  final String label;
  final String rawId;
  final String libraryId;

  const _GovIdTile({
    required this.label,
    required this.rawId,
    required this.libraryId,
  });

  @override
  State<_GovIdTile> createState() => _GovIdTileState();
}

class _GovIdTileState extends State<_GovIdTile> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final raw = widget.rawId.trim();
    String effectiveId = '';
    if (raw.isNotEmpty) {
      String attempt = EncryptionService.safeDecryptGovId(raw, widget.libraryId);
      if (attempt.contains('=') || attempt.length > 20) {
        attempt = EncryptionService.safeDecryptGovId(attempt, widget.libraryId);
      }
      if (attempt.isNotEmpty && attempt != '••••••••' && !attempt.contains('=') && attempt.length <= 20) {
        effectiveId = attempt;
      } else if (!raw.contains('=') && raw.length <= 20) {
        effectiveId = raw;
      } else {
        effectiveId = '••••••••';
      }
    }

    // Format display string cleanly: if hidden, show masked format e.g. •••• •••• 1234
    String displayValue;
    if (_revealed) {
      displayValue = effectiveId;
    } else {
      final clean = effectiveId.replaceAll(' ', '');
      if (clean.length == 12 && RegExp(r'^\d+$').hasMatch(clean)) {
        displayValue = '•••• •••• ${clean.substring(8)}';
      } else if (clean.length == 10 && RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$').hasMatch(clean)) {
        displayValue = '••••••${clean.substring(6)}';
      } else if (clean.length > 4 && clean != '••••••••') {
        displayValue = '•••• •••• ${clean.substring(clean.length - 4)}';
      } else {
        displayValue = '••••••••';
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.badge_rounded, size: 20, color: theme.colorScheme.outline),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.label,
                  style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.outline),
                ),
                const SizedBox(height: 2),
                Text(
                  displayValue,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.1,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              _revealed ? Icons.visibility_off_rounded : Icons.visibility_rounded,
              size: 20,
              color: theme.colorScheme.primary,
            ),
            tooltip: _revealed ? 'Hide ID Number' : 'Show ID Number',
            visualDensity: VisualDensity.compact,
            onPressed: () => setState(() => _revealed = !_revealed),
          ),
          IconButton(
            icon: Icon(Icons.copy_rounded, size: 18, color: theme.colorScheme.outline),
            tooltip: 'Copy ID Number',
            visualDensity: VisualDensity.compact,
            onPressed: () {
              Clipboard.setData(ClipboardData(text: effectiveId));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('ID Number copied to clipboard'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

Future<void> _showEditProfileSheet(BuildContext context, WidgetRef ref, StudentModel student) async {
  final libraryId = ref.read(currentLibraryIdProvider) ?? '';
  final streamFields = ref.read(formConfigStreamProvider).value;
  List<Map<String, dynamic>> allFormFields = (streamFields != null && streamFields.isNotEmpty)
      ? List<Map<String, dynamic>>.from(streamFields)
      : List<Map<String, dynamic>>.from(FormConfigService.defaultBuiltinFields);
  if ((streamFields == null || streamFields.isEmpty) && libraryId.isNotEmpty) {
    try {
      allFormFields = await FormConfigService.fetchFormConfig(libraryId);
    } catch (_) { /* intentionally silent */ }
  }
  final customFields = FormConfigService.getSurfaceFields(
    allFormFields,
    onProfile: true,
    builtinFilter: false,
  ).where((f) => !FormConfigService.isInternalKey((f['id'] ?? '').toString())).toList();

  if (!context.mounted) return;

  bool vis(String id) => FormConfigService.isFieldVisibleOnSurface(allFormFields, id, profile: true);
  bool locked(String id) => FormConfigService.isReadOnlyForStudent(allFormFields, id);
  String lbl(String id, String fallback) {
    final l = FormConfigService.getFieldLabel(allFormFields, id, fallback);
    final req = FormConfigService.isFieldRequired(allFormFields, id);
    return '$l${req ? ' *' : ''}${locked(id) ? ' (Locked)' : ''}';
  }

  final editFormKey = GlobalKey<FormState>();
  final fatherNameCtrl = TextEditingController(text: student.fatherName);
  final bloodGroupCtrl = TextEditingController(text: student.bloodGroup ?? '');
  final emailCtrl = TextEditingController(text: student.email);
  final emergencyCtrl = TextEditingController(text: student.emergencyContact);
  final collegeCtrl = TextEditingController(text: student.college);
  final courseCtrl = TextEditingController(text: student.course);
  final yearCtrl = TextEditingController(text: student.year);
  final prepCtrl = TextEditingController(
    text: student.targetExamName?.isNotEmpty == true
        ? student.targetExamName!
        : (student.customFields['prep']?.toString() ?? ''),
  );
  final rollCtrl = TextEditingController(
    text: student.rollNumber?.isNotEmpty == true
        ? student.rollNumber!
        : (student.customFields['rollNumber']?.toString() ?? ''),
  );
  final addressCtrl = TextEditingController(text: student.address);
  final pincodeCtrl = TextEditingController(text: student.pincode);
  final Map<String, TextEditingController> customCtrls = {};
  syncCustomFieldControllers(customFields, customCtrls, initialValues: student.customFields);

  bool saving = false;

  await showModalBottomSheet(
    useRootNavigator: true,
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSheetState) => Padding(
        padding: EdgeInsets.only(
          left: 20, right: 20, top: 20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Form(
            key: editFormKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('Edit Profile', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const Spacer(),
                    IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(ctx)),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 8),
                if (vis('fatherName')) ...[
                  TextFormField(
                    controller: fatherNameCtrl,
                    readOnly: locked('fatherName'),
                    decoration: InputDecoration(labelText: lbl('fatherName', "Father's / Guardian's Name"), prefixIcon: const Icon(Icons.family_restroom_outlined)),
                  ),
                  const SizedBox(height: 12),
                ],
                if (vis('bloodGroup')) ...[
                  TextFormField(
                    controller: bloodGroupCtrl,
                    readOnly: locked('bloodGroup'),
                    decoration: InputDecoration(labelText: lbl('bloodGroup', 'Blood Group'), prefixIcon: const Icon(Icons.bloodtype_outlined)),
                  ),
                  const SizedBox(height: 12),
                ],
                if (vis('email')) ...[
                  TextFormField(
                    controller: emailCtrl,
                    readOnly: locked('email'),
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(labelText: lbl('email', 'Email Address'), prefixIcon: const Icon(Icons.email_outlined)),
                  ),
                  const SizedBox(height: 12),
                ],
                if (vis('emergencyContact')) ...[
                  TextFormField(
                    controller: emergencyCtrl,
                    readOnly: locked('emergencyContact'),
                    decoration: InputDecoration(labelText: lbl('emergencyContact', 'Emergency Contact'), prefixIcon: const Icon(Icons.emergency)),
                  ),
                  const SizedBox(height: 12),
                ],
                if (vis('address')) ...[
                  TextFormField(
                    controller: addressCtrl,
                    readOnly: locked('address'),
                    maxLines: 2,
                    decoration: InputDecoration(labelText: lbl('address', 'Residential Address'), prefixIcon: const Icon(Icons.home_outlined)),
                  ),
                  const SizedBox(height: 12),
                ],
                if (vis('pincode')) ...[
                  TextFormField(
                    controller: pincodeCtrl,
                    readOnly: locked('pincode'),
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(labelText: lbl('pincode', 'Pincode'), prefixIcon: const Icon(Icons.pin_drop_outlined)),
                  ),
                  const SizedBox(height: 12),
                ],
                if (vis('prep')) ...[
                  TextFormField(
                    controller: prepCtrl,
                    readOnly: locked('prep'),
                    decoration: InputDecoration(labelText: lbl('prep', 'Target Exam / Goal'), prefixIcon: const Icon(Icons.track_changes_rounded)),
                  ),
                  const SizedBox(height: 12),
                ],
                if (vis('college')) ...[
                  TextFormField(
                    controller: collegeCtrl,
                    readOnly: locked('college'),
                    decoration: InputDecoration(labelText: lbl('college', 'College / Institution'), prefixIcon: const Icon(Icons.school)),
                  ),
                  const SizedBox(height: 12),
                ],
                if (vis('course')) ...[
                  TextFormField(
                    controller: courseCtrl,
                    readOnly: locked('course'),
                    decoration: InputDecoration(labelText: lbl('course', 'Course'), prefixIcon: const Icon(Icons.book)),
                  ),
                  const SizedBox(height: 12),
                ],
                if (vis('year')) ...[
                  TextFormField(
                    controller: yearCtrl,
                    readOnly: locked('year'),
                    decoration: InputDecoration(labelText: lbl('year', 'Year / Semester'), prefixIcon: const Icon(Icons.calendar_today)),
                  ),
                  const SizedBox(height: 12),
                ],
                if (vis('rollNumber')) ...[
                  TextFormField(
                    controller: rollCtrl,
                    readOnly: locked('rollNumber'),
                    decoration: InputDecoration(labelText: lbl('rollNumber', 'Roll / Enroll No.'), prefixIcon: const Icon(Icons.numbers_rounded)),
                  ),
                  const SizedBox(height: 12),
                ],
                if (customFields.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text('Additional Information', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey)),
                  const SizedBox(height: 8),
                  ...customFields.map((f) {
                    final fid = f['id']?.toString() ?? '';
                    final ctrl = customCtrls[fid];
                    if (ctrl == null) return const SizedBox.shrink();
                    return DynamicFormFieldRenderer(
                      field: f,
                      controller: ctrl,
                      forceReadOnly: f['readOnlyForStudent'] == true,
                      bottomPadding: 12,
                      onChanged: () => setSheetState(() {}),
                    );
                  }),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: FilledButton(
                    onPressed: saving ? null : () async {
                      if (editFormKey.currentState?.validate() != true) return;
                      setSheetState(() => saving = true);
                      try {
                        if (libraryId.isEmpty) throw Exception('Library ID not found');

                        final proposedCustom = <String, dynamic>{};
                        for (final entry in customCtrls.entries) {
                          final fieldMeta = customFields.where((f) => f['id'] == entry.key).firstOrNull;
                          if (entry.key.isNotEmpty && fieldMeta?['readOnlyForStudent'] != true) {
                            proposedCustom[entry.key] = entry.value.text.trim();
                          }
                        }

                        final currentDataMap = <String, dynamic>{
                          'fatherName': student.fatherName,
                          'bloodGroup': student.bloodGroup ?? '',
                          'email': student.email,
                          'emergencyContact': student.emergencyContact,
                          'address': student.address,
                          'pincode': student.pincode,
                          'college': student.college,
                          'course': student.course,
                          'year': student.year,
                          'prep': student.targetExamName ?? student.customFields['prep'] ?? '',
                          'rollNumber': student.rollNumber ?? student.customFields['rollNumber'] ?? '',
                          'customFields': student.customFields,
                        };
                        final proposedDataMap = <String, dynamic>{
                          if (vis('fatherName') && !locked('fatherName'))
                            'fatherName': fatherNameCtrl.text.trim(),
                          if (vis('bloodGroup') && !locked('bloodGroup'))
                            'bloodGroup': bloodGroupCtrl.text.trim(),
                          if (vis('email') && !locked('email'))
                            'email': emailCtrl.text.trim(),
                          if (vis('emergencyContact') && !locked('emergencyContact'))
                            'emergencyContact': emergencyCtrl.text.trim(),
                          if (vis('address') && !locked('address'))
                            'address': addressCtrl.text.trim(),
                          if (vis('pincode') && !locked('pincode'))
                            'pincode': pincodeCtrl.text.trim(),
                          if (vis('prep') && !locked('prep'))
                            'prep': prepCtrl.text.trim(),
                          if (vis('college') && !locked('college'))
                            'college': collegeCtrl.text.trim(),
                          if (vis('course') && !locked('course'))
                            'course': courseCtrl.text.trim(),
                          if (vis('year') && !locked('year'))
                            'year': yearCtrl.text.trim(),
                          if (vis('rollNumber') && !locked('rollNumber'))
                            'rollNumber': rollCtrl.text.trim(),
                          'customFields': proposedCustom,
                        };

                        bool hasChanges = false;
                        for (final entry in proposedDataMap.entries) {
                          if (entry.key == 'customFields') {
                            for (final ce in proposedCustom.entries) {
                              if ((student.customFields[ce.key] ?? '').toString().trim() != ce.value.toString().trim()) {
                                hasChanges = true;
                                break;
                              }
                            }
                          } else if ((currentDataMap[entry.key] ?? '').toString().trim() != entry.value.toString().trim()) {
                            hasChanges = true;
                            break;
                          }
                        }

                        if (!hasChanges) {
                          setSheetState(() => saving = false);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('No profile changes detected to submit.'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                          return;
                        }

                        final requestRef = FirebaseFirestore.instance
                            .collection('libraries')
                            .doc(libraryId)
                            .collection('requests')
                            .doc();

                        await requestRef.set({
                          'id': requestRef.id,
                          'studentId': student.id,
                          'studentUserId': student.userId ?? FirebaseAuth.instance.currentUser?.uid ?? '',
                          'studentName': student.name,
                          'studentPhone': student.phone,
                          'type': 'profile_update',
                          'title': 'Profile Information Update',
                          'description': 'Student requested profile update',
                          'currentData': currentDataMap,
                          'proposedData': proposedDataMap,
                          'status': 'pending',
                          'createdAt': FieldValue.serverTimestamp(),
                        });

                      await AppNotificationService.sendNotification(
                        libraryId: libraryId,
                        title: 'Profile Update Request',
                        body: '${student.name} requested profile updates.',
                        type: 'profile_update_request',
                        targetRole: 'admin',
                        actionRoute: '${Routes.adminRequests}/${requestRef.id}',
                        metadata: {
                          'requestId': requestRef.id,
                          'studentId': student.id,
                          'studentName': student.name,
                        },
                      );

                      await FirebaseFirestore.instance
                          .collection('libraries')
                          .doc(libraryId)
                          .collection('admin_notifications')
                          .add({
                        'type': 'profile_update_request',
                        'title': 'Profile Update Request',
                        'body': '${student.name} requested profile updates.',
                        'createdAt': FieldValue.serverTimestamp(),
                        'read': false,
                      });

                      if (ctx.mounted) Navigator.pop(ctx);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Profile update request submitted to admin for approval ✓'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    } catch (e) {
                      setSheetState(() => saving = false);
                      if (ctx.mounted) {
                        AppErrorFormatter.showErrorSnackBar(ctx, e, actionContext: 'student');
                      }
                    }
                  },
                  child: saving
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Text('Submit Profile Update', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
            ),
          ),
        ),
      ),
    ),
  );

  emergencyCtrl.dispose();
  collegeCtrl.dispose();
  courseCtrl.dispose();
  yearCtrl.dispose();
  prepCtrl.dispose();
  rollCtrl.dispose();
  addressCtrl.dispose();
  pincodeCtrl.dispose();
  for (final c in customCtrls.values) {
    c.dispose();
  }
}
