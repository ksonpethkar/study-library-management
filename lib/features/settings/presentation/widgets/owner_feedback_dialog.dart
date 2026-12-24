import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';

/// Modal dialog letting library owners rate StudyHub (1-5★ + NPS 0-10)
/// and optionally consent to featuring their review for new libraries.
class OwnerFeedbackDialog extends ConsumerStatefulWidget {
  const OwnerFeedbackDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (_) => const OwnerFeedbackDialog(),
    );
  }

  @override
  ConsumerState<OwnerFeedbackDialog> createState() => _OwnerFeedbackDialogState();
}

class _OwnerFeedbackDialogState extends ConsumerState<OwnerFeedbackDialog> {
  int _rating = 5;
  int _nps = 9;
  bool _allowPublic = true;
  bool _submitting = false;
  bool _submitted = false;
  String? _errorText;
  final _commentCtrl = TextEditingController();

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _submitting = true;
      _errorText = null;
    });
    try {
      final lib = ref.read(currentLibraryProvider).value;
      final user = ref.read(currentUserProvider);
      final payload = <String, dynamic>{
        'libraryId': lib?.id ?? '',
        'orgName': lib?.name ?? 'Study Library',
        'ownerName': user?.displayName ?? '',
        'ownerEmail': user?.email ?? '',
        'ownerPhone': lib?.contact ?? '',
        'rating': _rating,
        'npsScore': _nps,
        'comment': _commentCtrl.text.trim(),
        'allowPublicQuote': _allowPublic,
        'isFeatured': false,
        'createdAt': FieldValue.serverTimestamp(),
      };
      // Save inside the library's own collection (always permitted for admins)
      if (lib != null && lib.id.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(lib.id)
            .collection('owner_feedback')
            .add(payload);
      }
      // Also mirror to root saas_feedback for Super-Admin HQ aggregation if permitted
      try {
        await FirebaseFirestore.instance.collection('saas_feedback').add(payload);
      } catch (_) {}

      if (mounted) {
        setState(() {
          _submitting = false;
          _submitted = true;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _submitting = false;
          _errorText = 'Could not submit right now. Please try again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (_submitted) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle_rounded, color: Color(0xFF059669), size: 52),
            const SizedBox(height: 12),
            Text(
              'Thank You!',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            const Text(
              'Your feedback helps us improve StudyHub and support every study centre better.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ],
      );
    }

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text('Rate & Review StudyHub'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'How has your experience been with StudyHub & our support?',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (i) {
                final star = i + 1;
                return IconButton(
                  tooltip: '$star star',
                  onPressed: () => setState(() => _rating = star),
                  icon: Icon(
                    star <= _rating ? Icons.star_rounded : Icons.star_outline_rounded,
                    color: const Color(0xFFF59E0B),
                    size: 32,
                  ),
                );
              }),
            ),
            const SizedBox(height: 6),
            Text(
              'Likelihood to recommend (NPS): $_nps / 10',
              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
            Slider(
              value: _nps.toDouble(),
              min: 0,
              max: 10,
              divisions: 10,
              label: '$_nps',
              onChanged: (v) => setState(() => _nps = v.round()),
            ),
            TextField(
              controller: _commentCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Share a quick comment or suggestion (optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _allowPublic,
              onChanged: (v) => setState(() => _allowPublic = v ?? false),
              title: const Text(
                'Allow us to feature this review for new libraries',
                style: TextStyle(fontSize: 12.5),
              ),
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 6),
              Text(_errorText!, style: const TextStyle(color: Colors.red, fontSize: 12)),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submitting ? null : _submit,
          child: Text(_submitting ? 'Sending...' : 'Submit Feedback'),
        ),
      ],
    );
  }
}

/// Invisible watcher that prompts established non-demo library owners for a
/// quick rating once after 30 days live (and at most once every 90 days).
class OwnerFeedbackMilestoneWatcher extends ConsumerStatefulWidget {
  const OwnerFeedbackMilestoneWatcher({super.key});

  @override
  ConsumerState<OwnerFeedbackMilestoneWatcher> createState() =>
      _OwnerFeedbackMilestoneWatcherState();
}

class _OwnerFeedbackMilestoneWatcherState
    extends ConsumerState<OwnerFeedbackMilestoneWatcher> {
  String? _checkedLibId;

  Future<void> _maybePrompt(String libId, DateTime createdAt, int studentCount) async {
    if (TenantConfig.isDemoMode || studentCount <= 0) return;
    final ageDays = DateTime.now().difference(createdAt).inDays;
    if (ageDays < 30) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final key = 'owner_feedback_last_prompt_$libId';
      final lastMs = prefs.getInt(key) ?? 0;
      if (lastMs > 0) {
        final daysSince = DateTime.now()
            .difference(DateTime.fromMillisecondsSinceEpoch(lastMs))
            .inDays;
        if (daysSince < 90) return;
      }
      await prefs.setInt(key, DateTime.now().millisecondsSinceEpoch);
    } catch (_) {
      return;
    }

    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    await OwnerFeedbackDialog.show(context);
  }

  @override
  Widget build(BuildContext context) {
    if (TenantConfig.isDemoMode) return const SizedBox.shrink();
    final lib = ref.watch(currentLibraryProvider).value;
    final studentsAsync = ref.watch(studentsStreamProvider);
    if (lib == null || !studentsAsync.hasValue) return const SizedBox.shrink();

    final studentsCount = studentsAsync.value?.length ?? 0;
    if (_checkedLibId != lib.id) {
      _checkedLibId = lib.id;
      Future.microtask(() => _maybePrompt(lib.id, lib.createdAt, studentsCount));
    }
    return const SizedBox.shrink();
  }
}
