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

  Future<void> _loadPrefs(String libId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final dismissed = prefs.getBool('launch_checklist_dismissed_$libId') ?? false;
      final welcomeSeen = prefs.getBool('welcome_celebration_seen_$libId') ?? false;
      final linkShared = prefs.getBool('launch_link_shared_$libId') ?? false;
      if (!mounted || _loadedForLibId != libId) return;
      setState(() {
        _dismissed = dismissed;
        _welcomeShownOnce = welcomeSeen;
        _linkShared = linkShared;
        _prefsReady = true;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _prefsReady = true);
    }
  }

  Future<void> _markWelcomeSeen(String libId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('welcome_celebration_seen_$libId', true);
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
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F766E).withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.celebration_rounded,
                    color: Color(0xFF0F766E),
                    size: 36,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Congratulations! You\'re Live',
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Welcome to ${lib.name}. Your digital study centre workspace is ready — complete the quick 4-step checklist to invite your first students.',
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
                      const Text(
                        'Your Web Portal',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      SelectableText(
                        '$baseUrl/app/',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                      if (lib.joinCode.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Join Code: ${lib.joinCode}',
                          style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0F766E),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: const Text('Start Setup'),
                  ),
                ),
              ],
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
    if (!_prefsReady || _dismissed) return const SizedBox.shrink();

    final seatsCount = ref.watch(allSeatsProvider).length;
    final plansCount = ref.watch(plansStreamProvider).value?.length ?? 0;
    final hasLogo = library.logoUrl.trim().isNotEmpty;
    final hasSeats = seatsCount > 0;
    final hasPlans = plansCount > 0;

    final completed = (hasLogo ? 1 : 0) +
        (hasSeats ? 1 : 0) +
        (hasPlans ? 1 : 0) +
        (_linkShared ? 1 : 0);

    // Stay completely hidden for established libraries (logo + desks + plans all set)
    if (hasLogo && hasSeats && hasPlans) {
      return const SizedBox.shrink();
    }

    // Show the congratulations popup exactly once on first visit to a fresh library
    if (!_welcomeShownOnce && (!hasSeats || !hasPlans)) {
      _welcomeShownOnce = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _markWelcomeSeen(library.id);
        _showWelcomeModal(context, library);
      });
    }

    final theme = Theme.of(context);
    final progress = completed / 4.0;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF0F766E).withValues(alpha: 0.32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.rocket_launch_rounded, color: Color(0xFF0F766E), size: 20),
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
              color: const Color(0xFF0F766E),
              backgroundColor: const Color(0xFF0F766E).withValues(alpha: 0.14),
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
    final color = done ? const Color(0xFF059669) : const Color(0xFF0F766E);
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
