import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/models/library_model.dart';

/// Shows a first-time "Congratulations! Your Study Centre Is Live" welcome modal
/// and a dismissible 4-step Launch Checklist for newly delivered client libraries.
/// Automatically stays hidden on established libraries where logo, seats, and plans
/// are already configured.
class NewClientWelcomeChecklist extends ConsumerStatefulWidget {
  const NewClientWelcomeChecklist({super.key});

  @override
  ConsumerState<NewClientWelcomeChecklist> createState() =>
      _NewClientWelcomeChecklistState();
}

class _NewClientWelcomeChecklistState
    extends ConsumerState<NewClientWelcomeChecklist> {
  String? _loadedForLibId;
  bool _dismissed = false;
  bool _welcomeShownOnce = false;
  bool _linkShared = false;
  bool _prefsReady = false;

  bool _firestoreWelcomeSeen = false;
  bool _firestoreCheckDone = false;
  String _welcomeLang = 'en';

  Future<void> _loadPrefs(String libId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final dismissed = prefs.getBool('launch_checklist_dismissed_$libId') ?? false;
      final welcomeSeen = prefs.getBool('welcome_celebration_seen_$libId') ?? false;
      final linkShared = prefs.getBool('launch_link_shared_$libId') ?? false;
      bool fsSeen = false;
      try {
        final doc = await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libId)
            .get();
        final data = doc.data();
        if (data != null) {
          final statusStr = data['onboardingStatus']?.toString().toLowerCase() ?? '';
          final isReplay = statusStr == 'replay';
          if (isReplay) {
            fsSeen = false;
            await prefs.setBool('welcome_celebration_seen_$libId', false);
            await prefs.setBool('launch_checklist_dismissed_$libId', false);
          } else {
            fsSeen = data['onboardingWelcomeShownAt'] != null ||
                data['onboardingCompletedAt'] != null ||
                statusStr == 'live';
            if (fsSeen && !welcomeSeen) {
              await prefs.setBool('welcome_celebration_seen_$libId', true);
            }
          }
        }
      } catch (_) {}
      if (!mounted || _loadedForLibId != libId) return;
      setState(() {
        _dismissed = dismissed;
        _welcomeShownOnce = welcomeSeen || fsSeen;
        _firestoreWelcomeSeen = fsSeen;
        _firestoreCheckDone = true;
        _linkShared = linkShared;
        _prefsReady = true;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _prefsReady = true;
        _firestoreCheckDone = true;
      });
    }
  }

  Future<void> _markWelcomeSeen(String libId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('welcome_celebration_seen_$libId', true);
    } catch (_) {}
    try {
      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libId)
          .set({
        'onboardingWelcomeShownAt': FieldValue.serverTimestamp(),
        'onboardingStatus': 'in_setup',
      }, SetOptions(merge: true));
    } catch (_) {}
  }

  Future<void> _markLibraryEstablished(String libId) async {
    if (_firestoreWelcomeSeen) return;
    _firestoreWelcomeSeen = true;
    try {
      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libId)
          .set({
        'onboardingWelcomeShownAt': FieldValue.serverTimestamp(),
        'onboardingStatus': 'live',
      }, SetOptions(merge: true));
    } catch (_) {}
  }

  Future<void> _dismiss(String libId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('launch_checklist_dismissed_$libId', true);
    } catch (_) {}
    if (mounted) setState(() => _dismissed = true);
  }

  Future<void> _sharePortalLink(LibraryModel lib) async {
    final baseUrl = TenantConfig.webBaseUrl.replaceAll(RegExp(r'/$'), '');
    final msg = 'Welcome to ${lib.name}!\n'
        'Register online or view your digital pass:\n$baseUrl/app/\n'
        'Download app:\n$baseUrl/download/';
    try {
      await Clipboard.setData(ClipboardData(text: msg));
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('launch_link_shared_${lib.id}', true);
      if (mounted) {
        setState(() => _linkShared = true);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Portal link copied! Ready to share with students.'),
            backgroundColor: Color(0xFF059669),
          ),
        );
      }
      final waUri = Uri.https('wa.me', '/', {'text': msg});
      if (await canLaunchUrl(waUri)) {
        await launchUrl(waUri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {}
  }

  void _showWelcomeModal(BuildContext context, LibraryModel lib) {
    final baseUrl = TenantConfig.webBaseUrl.replaceAll(RegExp(r'/$'), '');
    final primary = Theme.of(context).colorScheme.primary;
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: StatefulBuilder(
              builder: (ctx, setDlg) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                Wrap(
                  spacing: 6,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final entry in const {
                      'en': 'EN',
                      'mr': 'मराठी',
                      'hi': 'हिन्दी',
                    }.entries)
                      ChoiceChip(
                        label: Text(entry.value, style: const TextStyle(fontSize: 11.5)),
                        selected: _welcomeLang == entry.key,
                        visualDensity: VisualDensity.compact,
                        onSelected: (_) => setDlg(() => _welcomeLang = entry.key),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.celebration_rounded,
                    color: primary,
                    size: 36,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  _welcomeLang == 'mr'
                      ? 'अभिनंदन! तुमचे स्टडी सेंटर सुरू झाले आहे'
                      : _welcomeLang == 'hi'
                          ? 'बधाई हो! आपका स्टडी सेंटर लाइव है'
                          : 'Congratulations! You\'re Live',
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  _welcomeLang == 'mr'
                      ? '${lib.name} मध्ये मनःपूर्वक स्वागत! तुमचे डिजिटल वर्कस्पेस तयार आहे — पहिले विद्यार्थी जोडण्यासाठी ४ सोप्या स्टेप्स पूर्ण करा.'
                      : _welcomeLang == 'hi'
                          ? '${lib.name} में हार्दिक स्वागत है! आपका डिजिटल वर्कस्पेस तैयार है — पहले छात्र जोड़ने के लिए 4 आसान स्टेप्स पूरे करें।'
                          : 'Welcome to ${lib.name}. Your digital study centre workspace is ready — complete the quick 4-step checklist to invite your first students.',
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(ctx).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _welcomeLang == 'mr'
                            ? 'तुमचे वेब पोर्टल'
                            : _welcomeLang == 'hi'
                                ? 'आपका वेब पोर्टल'
                                : 'Your Web Portal',
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      SelectableText(
                        '$baseUrl/app/',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: primary,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: Text(
                      _welcomeLang == 'mr'
                          ? 'सेटअप सुरू करा'
                          : _welcomeLang == 'hi'
                              ? 'सेटअप शुरू करें'
                              : 'Start Setup',
                    ),
                  ),
                ),
              ],
            );
          },
        ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final library = ref.watch(currentLibraryProvider).value;
    if (library == null || library.id.isEmpty) return const SizedBox.shrink();

    if (_loadedForLibId != library.id) {
      _loadedForLibId = library.id;
      _prefsReady = false;
      Future.microtask(() => _loadPrefs(library.id));
      return const SizedBox.shrink();
    }
    if (!_prefsReady || !_firestoreCheckDone || _dismissed) {
      return const SizedBox.shrink();
    }

    final plansAsync = ref.watch(plansStreamProvider);
    final sectionsAsync = ref.watch(sectionsProvider);
    final studentsAsync = ref.watch(studentsStreamProvider);

    // Wait for ALL core streams (plans, sections, students, AND each section's seats)
    // before ever deciding a library is brand new.
    if (plansAsync.isLoading ||
        !plansAsync.hasValue ||
        sectionsAsync.isLoading ||
        !sectionsAsync.hasValue ||
        studentsAsync.isLoading ||
        !studentsAsync.hasValue) {
      return const SizedBox.shrink();
    }

    final sections = sectionsAsync.value ?? const [];
    for (final sec in sections) {
      final secSeatsAsync = ref.watch(seatsProvider(sec.id));
      if (secSeatsAsync.isLoading || !secSeatsAsync.hasValue) {
        return const SizedBox.shrink();
      }
    }

    final studentsCount = studentsAsync.value?.length ?? 0;
    final seatsCount = ref.watch(allSeatsProvider).length;
    final plansCount = plansAsync.value?.length ?? 0;
    final hasLogo = library.logoUrl.trim().isNotEmpty;
    final hasSeats = seatsCount > 0;
    final hasPlans = plansCount > 0;

    final completed = (hasLogo ? 1 : 0) +
        (hasSeats ? 1 : 0) +
        (hasPlans ? 1 : 0) +
        (_linkShared ? 1 : 0);

    // Established libraries (any existing students, OR both seats & plans configured)
    // must NEVER see the first-time welcome popup or launch checklist.
    if (studentsCount > 0 || (hasSeats && hasPlans)) {
      _markLibraryEstablished(library.id);
      return const SizedBox.shrink();
    }

    // Show the congratulations popup strictly once on a genuinely fresh library
    if (!_welcomeShownOnce && studentsCount == 0 && (!hasSeats || !hasPlans)) {
      _welcomeShownOnce = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _markWelcomeSeen(library.id);
        _showWelcomeModal(context, library);
      });
    }

    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final progress = completed / 4.0;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: primary.withValues(alpha: 0.32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.rocket_launch_rounded, color: primary, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Quick Launch Checklist ($completed/4)',
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              TextButton(
                onPressed: () => _showWelcomeModal(context, library),
                child: const Text('Welcome'),
              ),
              IconButton(
                tooltip: 'Dismiss checklist',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.close_rounded, size: 18),
                onPressed: () => _dismiss(library.id),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              color: primary,
              backgroundColor: primary.withValues(alpha: 0.14),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _stepChip(
                done: hasLogo,
                label: 'Upload Logo',
                onTap: () => context.push(Routes.adminLibraryProfile),
              ),
              _stepChip(
                done: hasSeats,
                label: 'Add Desks',
                onTap: () => context.go(Routes.adminSeats),
              ),
              _stepChip(
                done: hasPlans,
                label: 'Add Plans',
                onTap: () => context.push(Routes.adminPlans),
              ),
              _stepChip(
                done: _linkShared,
                label: 'Share Link',
                onTap: () => _sharePortalLink(library),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stepChip({
    required bool done,
    required String label,
    required VoidCallback onTap,
  }) {
    final color = done ? const Color(0xFF059669) : Theme.of(context).colorScheme.primary;
    return ActionChip(
      avatar: Icon(
        done ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
        size: 16,
        color: color,
      ),
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          decoration: done ? TextDecoration.lineThrough : null,
          color: color,
        ),
      ),
      backgroundColor: color.withValues(alpha: 0.08),
      side: BorderSide(color: color.withValues(alpha: 0.28)),
      onPressed: onTap,
    );
  }
}
