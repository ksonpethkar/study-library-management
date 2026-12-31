import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';

/// Modal dialog letting library owners, staff, and students rate LibSpace
/// (1-5★ + NPS 0-10) and optionally consent to featuring their review.
class OwnerFeedbackDialog extends ConsumerStatefulWidget {
  final bool isStudent;

  const OwnerFeedbackDialog({super.key, this.isStudent = false});

  static Future<void> show(BuildContext context, {bool isStudent = false}) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) => OwnerFeedbackDialog(isStudent: isStudent),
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
  bool _hqMirrorFailed = false;
  String? _errorText;
  final _commentCtrl = TextEditingController();

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  Map<String, String> _copy(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    final student = widget.isStudent;
    if (code == 'mr') {
      return {
        'title': 'LibSpace ला रेट व रिव्ह्यू द्या',
        'prompt': student
            ? 'LibSpace विद्यार्थी ॲपसोबत तुमचा अनुभव कसा आहे?'
            : 'LibSpace आणि आमच्या सपोर्टसोबत तुमचा अनुभव कसा आहे?',
        'nps': 'इतरांना सुचवण्याची शक्यता (NPS)',
        'commentLabel': 'तुमची प्रतिक्रिया किंवा सूचना (ऐच्छिक)',
        'allowPublic': student
            ? 'माझा रिव्ह्यू इतरांना दाखवण्याची परवानगी द्या'
            : 'नवीन लायब्ररींसाठी हा रिव्ह्यू दाखवण्याची परवानगी द्या',
        'cancel': 'रद्द करा',
        'submit': 'रिव्ह्यू पाठवा',
        'sending': 'पाठवत आहे...',
        'thankYou': 'धन्यवाद!',
        'thankBody':
            'तुमच्या अभिप्रायामुळे आम्हाला LibSpace अधिक उत्तम बनवण्यास मदत होते.',
        'done': 'पूर्ण',
        'timeout':
            'कनेक्शनला जास्त वेळ लागत आहे. कृपया इंटरनेट तपासा आणि पुन्हा प्रयत्न करा.',
        'genericErr': 'आत्ता रिव्ह्यू पाठवता आला नाही. कृपया पुन्हा प्रयत्न करा.',
      };
    }
    if (code == 'hi') {
      return {
        'title': 'LibSpace को रेट और रिव्यू दें',
        'prompt': student
            ? 'LibSpace स्टूडेंट ऐप के साथ आपका अनुभव कैसा रहा?'
            : 'LibSpace और हमारे सपोर्ट के साथ आपका अनुभव कैसा रहा?',
        'nps': 'दूसरों को सुझाव देने की संभावना (NPS)',
        'commentLabel': 'अपनी राय या सुझाव लिखें (वैकल्पिक)',
        'allowPublic': student
            ? 'मेरा रिव्यू अन्य छात्रों के लिए दिखाने की अनुमति दें'
            : 'नई लाइब्रेरी के लिए यह रिव्यू दिखाने की अनुमति दें',
        'cancel': 'रद्द करें',
        'submit': 'रिव्यू भेजें',
        'sending': 'भेज रहे हैं...',
        'thankYou': 'धन्यवाद!',
        'thankBody':
            'आपकी प्रतिक्रिया हमें LibSpace को और बेहतर बनाने में मदद करती है।',
        'done': 'ठीक है',
        'timeout':
            'कनेक्शन में अधिक समय लग रहा है। कृपया इंटरनेट जांचें और फिर प्रयास करें।',
        'genericErr': 'अभी रिव्यू भेजा नहीं जा सका। कृपया पुनः प्रयास करें।',
      };
    }
    return {
      'title': 'Rate & Review LibSpace',
      'prompt': student
          ? 'How has your experience been with the LibSpace student app?'
          : 'How has your experience been with LibSpace & our support?',
      'nps': 'Likelihood to recommend (NPS)',
      'commentLabel': 'Share a quick comment or suggestion (optional)',
      'allowPublic': student
          ? 'Allow LibSpace to feature my review'
          : 'Allow us to feature this review for new libraries',
      'cancel': 'Cancel',
      'submit': 'Submit Feedback',
      'sending': 'Sending...',
      'thankYou': 'Thank You!',
      'thankBody':
          'Your feedback helps us improve LibSpace and support every study centre better.',
      'done': 'Done',
      'timeout':
          'Connection timed out. Please check your internet and try again.',
      'genericErr': 'Could not submit right now. Please try again.',
    };
  }

  Future<void> _submit() async {
    final t = _copy(context);
    setState(() {
      _submitting = true;
      _errorText = null;
    });

    bool savedLib = false;
    bool savedSaas = false;
    Object? lastError;

    try {
      final lib = ref.read(currentLibraryProvider).value;
      final resolvedLibId = (lib?.id.isNotEmpty == true)
          ? lib!.id
          : (ref.read(currentLibraryIdProvider) ?? '');
      final user = ref.read(currentUserProvider);
      final student = widget.isStudent ? ref.read(currentStudentProvider).value : null;
      final role = widget.isStudent ? 'student' : 'owner';

      final comment = _commentCtrl.text.trim();
      final safeComment = comment.length > 1500 ? comment.substring(0, 1500) : comment;

      // Library-scoped private record (includes contact only for owners)
      final libPayload = <String, dynamic>{
        'libraryId': resolvedLibId,
        'orgName': lib?.name ?? 'Study Library',
        'ownerName': widget.isStudent ? (student?.name ?? user?.displayName ?? '') : (user?.displayName ?? ''),
        'ownerEmail': widget.isStudent ? '' : (user?.email ?? ''),
        'ownerPhone': widget.isStudent ? '' : (lib?.contact ?? ''),
        'reviewerRole': role,
        'rating': _rating,
        'npsScore': _nps,
        'comment': safeComment,
        'allowPublicQuote': _allowPublic,
        'isFeatured': false,
        'createdAt': FieldValue.serverTimestamp(),
      };

      // Root Super-Admin HQ record (strictly PII-free for students)
      final saasPayload = <String, dynamic>{
        'libraryId': resolvedLibId,
        'orgName': lib?.name ?? 'Study Library',
        'ownerName': widget.isStudent ? (student?.name ?? user?.displayName ?? 'Student') : (user?.displayName ?? 'Library Owner'),
        'reviewerRole': role,
        'rating': _rating,
        'npsScore': _nps,
        'comment': safeComment,
        'allowPublicQuote': _allowPublic,
        'isFeatured': false,
        'createdAt': FieldValue.serverTimestamp(),
      };

      final futures = <Future<void>>[];

      // 1. Primary write inside the library's own collection
      if (resolvedLibId.isNotEmpty) {
        futures.add(
          FirebaseFirestore.instance
              .collection('libraries')
              .doc(resolvedLibId)
              .collection('owner_feedback')
              .add(libPayload)
              .timeout(const Duration(seconds: 8))
              .then((_) {
            savedLib = true;
          }).catchError((Object e) {
            debugPrint('[OwnerFeedbackDialog] owner_feedback write failed: $e');
            lastError ??= e;
          }),
        );
      } else {
        debugPrint('[OwnerFeedbackDialog] resolvedLibId is empty; skipping owner_feedback');
      }

      // 2. Mirror to root saas_feedback for Super-Admin HQ aggregation (parallel)
      futures.add(
        FirebaseFirestore.instance
            .collection('saas_feedback')
            .add(saasPayload)
            .timeout(const Duration(seconds: 8))
            .then((_) {
          savedSaas = true;
        }).catchError((Object e) {
          debugPrint('[OwnerFeedbackDialog] saas_feedback write failed: $e');
          lastError ??= e;
        }),
      );

      await Future.wait(futures);
    } catch (e) {
      debugPrint('[OwnerFeedbackDialog] unexpected submit error: $e');
      lastError ??= e;
    } finally {
      if (mounted) {
        final savedAny = savedLib || savedSaas;
        if (savedAny) {
          setState(() {
            _submitting = false;
            _submitted = true;
            _hqMirrorFailed = !savedSaas;
          });
        } else {
          final msg = lastError is TimeoutException
              ? t['timeout']!
              : AppErrorFormatter.toUserFriendly(
                  lastError ?? t['genericErr']!,
                  actionContext: 'feedback',
                );
          setState(() {
            _submitting = false;
            _errorText = msg;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = _copy(context);

    if (_submitted) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle_rounded, color: Color(0xFF059669), size: 52),
            const SizedBox(height: 12),
            Text(
              t['thankYou']!,
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              t['thankBody']!,
              textAlign: TextAlign.center,
            ),
            if (_hqMirrorFailed) ...[
              const SizedBox(height: 8),
              Text(
                'Saved locally in your library records. HQ sync will complete on next refresh.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11.5, color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(t['done']!),
          ),
        ],
      );
    }

    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(t['title']!),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t['prompt']!,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 10),
                Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (i) {
                        final star = i + 1;
                        return IconButton(
                          tooltip: '$star star',
                          visualDensity: VisualDensity.compact,
                          constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          onPressed: _submitting ? null : () => setState(() => _rating = star),
                          icon: Icon(
                            star <= _rating ? Icons.star_rounded : Icons.star_outline_rounded,
                            color: const Color(0xFFF59E0B),
                            size: 32,
                          ),
                        );
                      }),
                    ),
                  ),
                ),
            const SizedBox(height: 6),
            Text(
              '${t['nps']}: $_nps / 10',
              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
            Slider(
              value: _nps.toDouble(),
              min: 0,
              max: 10,
              divisions: 10,
              label: '$_nps',
              onChanged: _submitting ? null : (v) => setState(() => _nps = v.round()),
            ),
            TextField(
              controller: _commentCtrl,
              enabled: !_submitting,
              maxLines: 3,
              maxLength: 1500,
              decoration: InputDecoration(
                labelText: t['commentLabel'],
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 4),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _allowPublic,
              onChanged: _submitting ? null : (v) => setState(() => _allowPublic = v ?? false),
              title: Text(
                t['allowPublic']!,
                style: const TextStyle(fontSize: 12.5),
              ),
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline_rounded, color: Colors.red, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _errorText!,
                        style: const TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: Text(t['cancel']!),
        ),
        FilledButton(
          onPressed: _submitting ? null : _submit,
          child: Text(_submitting ? t['sending']! : t['submit']!),
        ),
      ],
    ),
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
