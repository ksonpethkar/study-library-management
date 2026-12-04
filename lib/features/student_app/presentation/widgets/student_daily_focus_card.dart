import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/services/notification_service.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/features/student_app/presentation/widgets/ergonomic_micro_break_sheet.dart';

enum _FocusTimerStatus { idle, running, paused, completed }

/// Pure-utility daily study card for Student Home (Target & Focus tab):
/// - Today's Dynamic Study Topics (add/edit/delete/check, resets daily, zero streaks/gamification)
/// - Today's Target Subject 1-line note
/// - Fully Custom Desk Focus Timer (15m/25m/45m/50m/60m/90m, Custom 1–240m, Stopwatch,
///   Start/Pause/Resume/Stop/Cancel/Dismiss, topic-linked focus logging, & background persistence)
/// - Opt-in offline Daily Study Briefing notification
class StudentDailyFocusCard extends StatefulWidget {
  final StudentModel student;
  final String seatLabel;

  const StudentDailyFocusCard({
    super.key,
    required this.student,
    required this.seatLabel,
  });

  @override
  State<StudentDailyFocusCard> createState() => _StudentDailyFocusCardState();
}

class _StudentDailyFocusCardState extends State<StudentDailyFocusCard> {
  static const List<int> _presetMinutes = [15, 25, 45, 50, 60, 90];

  List<Map<String, dynamic>> _goals = [];
  String _todaySubject = '';
  bool _morningBriefingEnabled = false;

  bool _isStopwatchMode = false;
  bool _isBreakSession = false;
  int _selectedDurationSec = 25 * 60;
  int _remainingSec = 25 * 60;
  int _elapsedSec = 0;
  int _todayStudiedSec = 0;
  int? _activeTopicIndex;
  _FocusTimerStatus _timerStatus = _FocusTimerStatus.idle;
  int? _lastCompletedSec;
  Timer? _timer;

  String get _todayKey => DateFormat('yyyy-MM-dd').format(DateTime.now());
  String get _goalsPrefKey => 'student_daily_goals_${widget.student.id}_$_todayKey';
  String get _subjectPrefKey => 'student_daily_subject_${widget.student.id}';
  String get _studiedTodayPrefKey => 'student_daily_studied_sec_${widget.student.id}_$_todayKey';
  String get _timerStatePrefKey => 'student_focus_timer_state_${widget.student.id}';

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final rawGoals = prefs.getString(_goalsPrefKey);
      List<Map<String, dynamic>> parsed = [
        {'title': 'Complete morning revision block', 'done': false, 'focusedSec': 0},
        {'title': 'Solve 1 practice / PYQ set', 'done': false, 'focusedSec': 0},
        {'title': 'Review mistakes before leaving desk', 'done': false, 'focusedSec': 0},
      ];
      if (rawGoals != null && rawGoals.isNotEmpty) {
        final decoded = jsonDecode(rawGoals);
        if (decoded is List) {
          parsed = decoded
              .whereType<Map>()
              .map((e) => {
                    'title': e['title']?.toString() ?? '',
                    'done': e['done'] == true,
                    'focusedSec': (e['focusedSec'] as num?)?.toInt() ?? 0,
                  })
              .toList();
        }
      }

      final subject = prefs.getString(_subjectPrefKey) ?? '';
      final briefing = prefs.getBool('student_daily_morning_briefing') ?? false;
      final studiedToday = prefs.getInt(_studiedTodayPrefKey) ?? 0;

      // Restore any in-progress or paused timer across tab switches / app restarts
      bool restoredRunning = false;
      _FocusTimerStatus restoredStatus = _FocusTimerStatus.idle;
      bool restoredStopwatch = false;
      bool restoredBreak = false;
      int restoredSelectedSec = 25 * 60;
      int restoredRemainingSec = 25 * 60;
      int restoredElapsedSec = 0;
      int? restoredTopicIdx;

      final rawTimerState = prefs.getString(_timerStatePrefKey);
      if (rawTimerState != null && rawTimerState.isNotEmpty) {
        final tMap = jsonDecode(rawTimerState);
        if (tMap is Map) {
          final statusName = tMap['status']?.toString() ?? 'idle';
          restoredStopwatch = tMap['isStopwatch'] == true;
          restoredBreak = tMap['isBreak'] == true;
          restoredSelectedSec = (tMap['selectedSec'] as num?)?.toInt() ?? (25 * 60);
          restoredTopicIdx = (tMap['topicIndex'] as num?)?.toInt();
          if (restoredTopicIdx != null && (restoredTopicIdx < 0 || restoredTopicIdx >= parsed.length)) {
            restoredTopicIdx = null;
          }

          if (statusName == 'paused') {
            restoredStatus = _FocusTimerStatus.paused;
            restoredRemainingSec = (tMap['remainingSec'] as num?)?.toInt() ?? restoredSelectedSec;
            restoredElapsedSec = (tMap['elapsedSec'] as num?)?.toInt() ?? 0;
          } else if (statusName == 'running') {
            final nowMs = DateTime.now().millisecondsSinceEpoch;
            if (restoredStopwatch) {
              final startEpochMs = (tMap['startEpochMs'] as num?)?.toInt() ?? nowMs;
              restoredElapsedSec = ((nowMs - startEpochMs) ~/ 1000).clamp(0, 86400);
              restoredStatus = _FocusTimerStatus.running;
              restoredRunning = true;
            } else {
              final endEpochMs = (tMap['endEpochMs'] as num?)?.toInt() ?? nowMs;
              final rem = ((endEpochMs - nowMs) / 1000).ceil();
              if (rem > 0) {
                restoredRemainingSec = rem;
                restoredElapsedSec = (restoredSelectedSec - rem).clamp(0, restoredSelectedSec);
                restoredStatus = _FocusTimerStatus.running;
                restoredRunning = true;
              } else {
                // Completed while away
                restoredRemainingSec = 0;
                restoredElapsedSec = restoredSelectedSec;
                restoredStatus = _FocusTimerStatus.completed;
              }
            }
          } else {
            restoredRemainingSec = restoredStopwatch ? 0 : restoredSelectedSec;
          }
        }
      }

      if (!mounted) return;
      setState(() {
        _goals = parsed;
        _todaySubject = subject;
        _morningBriefingEnabled = briefing;
        _todayStudiedSec = studiedToday;
        _isStopwatchMode = restoredStopwatch;
        _isBreakSession = restoredBreak;
        _selectedDurationSec = restoredSelectedSec;
        _remainingSec = restoredRemainingSec;
        _elapsedSec = restoredElapsedSec;
        _activeTopicIndex = restoredTopicIdx;
        _timerStatus = restoredStatus;
      });

      if (restoredStatus == _FocusTimerStatus.completed && restoredSelectedSec > 0) {
        _onTimerCompleted(autoFromRestore: true);
      } else if (restoredRunning) {
        _startTicking();
      }
    } catch (_) {}
  }

  Future<void> _saveGoals() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_goalsPrefKey, jsonEncode(_goals));
    } catch (_) {}
  }

  Future<void> _saveStudiedToday() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_studiedTodayPrefKey, _todayStudiedSec);
    } catch (_) {}
  }

  Future<void> _saveTimerState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_timerStatus == _FocusTimerStatus.idle || _timerStatus == _FocusTimerStatus.completed) {
        await prefs.remove(_timerStatePrefKey);
        return;
      }
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      final payload = <String, dynamic>{
        'status': _timerStatus.name,
        'isStopwatch': _isStopwatchMode,
        'isBreak': _isBreakSession,
        'selectedSec': _selectedDurationSec,
        'remainingSec': _remainingSec,
        'elapsedSec': _elapsedSec,
        'topicIndex': _activeTopicIndex,
        'endEpochMs': nowMs + (_remainingSec * 1000),
        'startEpochMs': nowMs - (_elapsedSec * 1000),
      };
      await prefs.setString(_timerStatePrefKey, jsonEncode(payload));
    } catch (_) {}
  }

  Future<void> _editSubjectNote() async {
    final ctrl = TextEditingController(text: _todaySubject);
    final saved = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          AppLocalizations.of(context)?.todaysTargetSubject ?? "Today's Target Subject",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'e.g. Polity Ch. 4–6 / Organic Chemistry',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppLocalizations.of(context)?.cancel ?? 'Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: Text(AppLocalizations.of(context)?.saveLabel ?? 'Save'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (saved == null) return;
    setState(() => _todaySubject = saved);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_subjectPrefKey, saved);
    } catch (_) {}
  }

  Future<void> _addNewTopic() async {
    final ctrl = TextEditingController();
    final created = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Study Topic', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'e.g. Modern History Revision / Mock Test #4',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: const Text('Add Topic'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (created == null || created.isEmpty) return;
    setState(() {
      _goals.add({'title': created, 'done': false, 'focusedSec': 0});
    });
    await _saveGoals();
  }

  Future<void> _editGoalTitle(int index) async {
    final ctrl = TextEditingController(text: _goals[index]['title']?.toString() ?? '');
    final updated = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Study Topic ${index + 1}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'What do you want to finish today?',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppLocalizations.of(context)?.cancel ?? 'Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: Text(AppLocalizations.of(context)?.updateLabel ?? 'Update'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (updated == null || updated.isEmpty) return;
    setState(() => _goals[index]['title'] = updated);
    await _saveGoals();
  }

  Future<void> _deleteTopic(int index) async {
    setState(() {
      _goals.removeAt(index);
      if (_activeTopicIndex == index) {
        _activeTopicIndex = null;
      } else if (_activeTopicIndex != null && _activeTopicIndex! > index) {
        _activeTopicIndex = _activeTopicIndex! - 1;
      }
    });
    await _saveGoals();
    await _saveTimerState();
  }

  Future<void> _openCustomDurationPicker() async {
    int customMinutes = (_selectedDurationSec / 60).round().clamp(1, 240);
    final textCtrl = TextEditingController(text: customMinutes.toString());

    final picked = await showDialog<int>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          void setMins(int val) {
            final clamped = val.clamp(1, 240);
            setModalState(() {
              customMinutes = clamped;
              textCtrl.text = clamped.toString();
            });
          }

          return AlertDialog(
            title: const Text('Custom Focus Timer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _formatDurationBadge(customMinutes * 60),
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Theme.of(ctx).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Slider(
                    value: customMinutes.toDouble(),
                    min: 1,
                    max: 240,
                    divisions: 239,
                    label: '$customMinutes min',
                    onChanged: (v) => setMins(v.round()),
                  ),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    alignment: WrapAlignment.center,
                    children: [
                      OutlinedButton(onPressed: () => setMins(customMinutes - 10), child: const Text('-10m')),
                      OutlinedButton(onPressed: () => setMins(customMinutes - 5), child: const Text('-5m')),
                      OutlinedButton(onPressed: () => setMins(customMinutes + 5), child: const Text('+5m')),
                      OutlinedButton(onPressed: () => setMins(customMinutes + 10), child: const Text('+10m')),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: textCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'Minutes (1 to 240)',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    onChanged: (val) {
                      final parsed = int.tryParse(val);
                      if (parsed != null && parsed >= 1 && parsed <= 240) {
                        setModalState(() => customMinutes = parsed);
                      }
                    },
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
              FilledButton(
                onPressed: () {
                  final parsed = int.tryParse(textCtrl.text.trim()) ?? customMinutes;
                  Navigator.pop(ctx, parsed.clamp(1, 240));
                },
                child: const Text('Set Timer'),
              ),
            ],
          );
        },
      ),
    );

    textCtrl.dispose();
    if (picked == null) return;
    _selectPreset(picked * 60);
  }

  void _startTicking() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_isStopwatchMode) {
        setState(() => _elapsedSec++);
      } else {
        if (_remainingSec <= 1) {
          _timer?.cancel();
          setState(() {
            _remainingSec = 0;
            _elapsedSec = _selectedDurationSec;
            _timerStatus = _FocusTimerStatus.completed;
          });
          _onTimerCompleted();
        } else {
          setState(() {
            _remainingSec--;
            _elapsedSec++;
          });
        }
      }
    });
  }

  Future<void> _onTimerCompleted({bool autoFromRestore = false}) async {
    final completedSec = _selectedDurationSec;
    if (!_isBreakSession && completedSec > 0) {
      _todayStudiedSec += completedSec;
      if (_activeTopicIndex != null && _activeTopicIndex! >= 0 && _activeTopicIndex! < _goals.length) {
        final prev = (_goals[_activeTopicIndex!]['focusedSec'] as num?)?.toInt() ?? 0;
        _goals[_activeTopicIndex!]['focusedSec'] = prev + completedSec;
        await _saveGoals();
      }
      await _saveStudiedToday();
    }
    if (!autoFromRestore) {
      HapticFeedback.heavyImpact();
    }
    if (mounted) {
      setState(() {
        _timerStatus = _FocusTimerStatus.completed;
        _lastCompletedSec = completedSec;
      });
      if (!autoFromRestore && !_isBreakSession) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            ErgonomicMicroBreakSheet.show(context);
          }
        });
      }
    }
    await _saveTimerState();
  }

  void _startTimer({int? topicIndex}) {
    if (_timerStatus == _FocusTimerStatus.running) return;
    setState(() {
      if (topicIndex != null) {
        _activeTopicIndex = topicIndex;
        _isBreakSession = false;
      }
      if (_timerStatus == _FocusTimerStatus.completed) {
        _remainingSec = _isStopwatchMode ? 0 : _selectedDurationSec;
        _elapsedSec = 0;
      }
      _timerStatus = _FocusTimerStatus.running;
      _lastCompletedSec = null;
    });
    _startTicking();
    _saveTimerState();
  }

  void _pauseTimer() {
    if (_timerStatus != _FocusTimerStatus.running) return;
    _timer?.cancel();
    setState(() => _timerStatus = _FocusTimerStatus.paused);
    _saveTimerState();
  }

  Future<void> _stopAndSaveEarly() async {
    _timer?.cancel();
    final loggedSec = _elapsedSec;
    if (!_isBreakSession && loggedSec >= 10) {
      _todayStudiedSec += loggedSec;
      if (_activeTopicIndex != null && _activeTopicIndex! >= 0 && _activeTopicIndex! < _goals.length) {
        final prev = (_goals[_activeTopicIndex!]['focusedSec'] as num?)?.toInt() ?? 0;
        _goals[_activeTopicIndex!]['focusedSec'] = prev + loggedSec;
        await _saveGoals();
      }
      await _saveStudiedToday();
    }
    setState(() {
      _timerStatus = _FocusTimerStatus.idle;
      _remainingSec = _isStopwatchMode ? 0 : _selectedDurationSec;
      _elapsedSec = 0;
      _isBreakSession = false;
      _lastCompletedSec = null;
    });
    await _saveTimerState();
    if (mounted && loggedSec >= 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Session stopped · Logged ${_formatDurationBadge(loggedSec)} of focus.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _cancelTimer() async {
    _timer?.cancel();
    setState(() {
      _timerStatus = _FocusTimerStatus.idle;
      _remainingSec = _isStopwatchMode ? 0 : _selectedDurationSec;
      _elapsedSec = 0;
      _isBreakSession = false;
      _lastCompletedSec = null;
    });
    await _saveTimerState();
  }

  Future<void> _dismissCompletion() async {
    _timer?.cancel();
    setState(() {
      _timerStatus = _FocusTimerStatus.idle;
      _isBreakSession = false;
      _remainingSec = _isStopwatchMode ? 0 : _selectedDurationSec;
      _elapsedSec = 0;
      _lastCompletedSec = null;
    });
    await _saveTimerState();
  }

  void _startShortBreak() {
    _timer?.cancel();
    setState(() {
      _isStopwatchMode = false;
      _isBreakSession = true;
      _selectedDurationSec = 5 * 60;
      _remainingSec = 5 * 60;
      _elapsedSec = 0;
      _timerStatus = _FocusTimerStatus.running;
      _lastCompletedSec = null;
    });
    _startTicking();
    _saveTimerState();
  }

  void _selectPreset(int seconds) {
    _timer?.cancel();
    setState(() {
      _isStopwatchMode = false;
      _isBreakSession = false;
      _timerStatus = _FocusTimerStatus.idle;
      _selectedDurationSec = seconds;
      _remainingSec = seconds;
      _elapsedSec = 0;
      _lastCompletedSec = null;
    });
    _saveTimerState();
  }

  void _selectStopwatchMode() {
    _timer?.cancel();
    setState(() {
      _isStopwatchMode = true;
      _isBreakSession = false;
      _timerStatus = _FocusTimerStatus.idle;
      _elapsedSec = 0;
      _remainingSec = 0;
      _lastCompletedSec = null;
    });
    _saveTimerState();
  }

  String _formatClock(int totalSec) {
    final h = totalSec ~/ 3600;
    final m = (totalSec % 3600) ~/ 60;
    final s = totalSec % 60;
    if (h > 0) {
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  String _formatDurationBadge(int totalSec) {
    final mins = totalSec ~/ 60;
    if (mins < 1) return '${totalSec}s';
    final h = mins ~/ 60;
    final m = mins % 60;
    if (h > 0 && m > 0) return '${h}h ${m}m';
    if (h > 0) return '${h}h';
    return '${m}m';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final doneCount = _goals.where((g) => g['done'] == true).length;
    final isCustomSelected =
        !_isStopwatchMode && !_presetMinutes.any((m) => m * 60 == _selectedDurationSec);
    final activeTopicTitle = (_activeTopicIndex != null &&
            _activeTopicIndex! >= 0 &&
            _activeTopicIndex! < _goals.length)
        ? (_goals[_activeTopicIndex!]['title']?.toString() ?? '')
        : '';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Today's Target Subject Note
          InkWell(
            onTap: _editSubjectNote,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: isDark ? 0.16 : 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(Icons.menu_book_rounded, size: 18, color: theme.colorScheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "TODAY'S TARGET SUBJECT",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _todaySubject.isEmpty
                              ? 'Tap to set today\'s subject or chapter...'
                              : _todaySubject,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: _todaySubject.isEmpty ? FontWeight.normal : FontWeight.w600,
                            color: _todaySubject.isEmpty
                                ? theme.colorScheme.onSurfaceVariant
                                : theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.edit_outlined, size: 16, color: theme.colorScheme.primary),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // 2. Custom Desk Focus Timer Header & Presets
          Row(
            children: [
              const Icon(Icons.timer_outlined, size: 18),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  'Desk Focus Timer',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 6),
              InkWell(
                onTap: () => ErgonomicMicroBreakSheet.show(context),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D9488).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF0D9488).withValues(alpha: 0.35),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.accessibility_new_rounded, size: 13, color: Color(0xFF0D9488)),
                      SizedBox(width: 4),
                      Text(
                        '30s Stretch',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0D9488),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_todayStudiedSec > 0) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Today: ${_formatDurationBadge(_todayStudiedSec)}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final mins in _presetMinutes)
                ChoiceChip(
                  label: Text('${mins}m', style: const TextStyle(fontSize: 11.5)),
                  selected: !_isStopwatchMode && _selectedDurationSec == mins * 60,
                  visualDensity: VisualDensity.compact,
                  onSelected: (_) => _selectPreset(mins * 60),
                ),
              ChoiceChip(
                label: Text(
                  isCustomSelected ? 'Custom (${_formatDurationBadge(_selectedDurationSec)})' : 'Custom',
                  style: const TextStyle(fontSize: 11.5),
                ),
                selected: isCustomSelected,
                visualDensity: VisualDensity.compact,
                onSelected: (_) => _openCustomDurationPicker(),
              ),
              ChoiceChip(
                label: const Text('Stopwatch', style: TextStyle(fontSize: 11.5)),
                selected: _isStopwatchMode,
                visualDensity: VisualDensity.compact,
                onSelected: (_) => _selectStopwatchMode(),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Completion Alert Banner with Dismiss & 5m Break
          if (_timerStatus == _FocusTimerStatus.completed)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF064E3B) : const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.check_circle_rounded, color: Color(0xFF10B981), size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _isBreakSession
                              ? 'Break complete! Ready for your next study block.'
                              : 'Focus complete (${_formatDurationBadge(_lastCompletedSec ?? _selectedDurationSec)})!',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      FilledButton.tonal(
                        onPressed: _dismissCompletion,
                        child: const Text('Dismiss'),
                      ),
                      if (!_isBreakSession) ...[
                        OutlinedButton.icon(
                          onPressed: () => ErgonomicMicroBreakSheet.show(context),
                          icon: const Icon(Icons.accessibility_new_rounded, size: 16),
                          label: const Text('30s Desk Stretch'),
                        ),
                        OutlinedButton.icon(
                          onPressed: _startShortBreak,
                          icon: const Icon(Icons.coffee_rounded, size: 16),
                          label: const Text('Start 5m Break'),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),

          // Timer Clock & Full Playback Controls (Start / Pause / Resume / Stop / Cancel)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _timerStatus == _FocusTimerStatus.running
                    ? theme.colorScheme.primary.withValues(alpha: 0.6)
                    : theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _formatClock(_isStopwatchMode ? _elapsedSec : _remainingSec),
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        fontFeatures: const [FontFeature.tabularFigures()],
                        color: _timerStatus == _FocusTimerStatus.running
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            _isBreakSession
                                ? 'Short Break'
                                : (_isStopwatchMode ? 'Count-Up Stopwatch' : 'Countdown Timer'),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          if (activeTopicTitle.isNotEmpty)
                            Text(
                              activeTopicTitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (_timerStatus == _FocusTimerStatus.running)
                      FilledButton.tonalIcon(
                        onPressed: _pauseTimer,
                        icon: const Icon(Icons.pause_rounded, size: 18),
                        label: const Text('Pause'),
                      )
                    else
                      FilledButton.icon(
                        onPressed: () => _startTimer(),
                        icon: const Icon(Icons.play_arrow_rounded, size: 18),
                        label: Text(_timerStatus == _FocusTimerStatus.paused ? 'Resume' : 'Start'),
                      ),
                    if (_timerStatus == _FocusTimerStatus.running ||
                        _timerStatus == _FocusTimerStatus.paused) ...[
                      OutlinedButton.icon(
                        onPressed: _stopAndSaveEarly,
                        icon: const Icon(Icons.stop_rounded, size: 18),
                        label: const Text('Stop'),
                      ),
                      TextButton.icon(
                        onPressed: _cancelTimer,
                        icon: const Icon(Icons.close_rounded, size: 18),
                        label: const Text('Cancel'),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // 3. Today's Dynamic Study Topics (resets daily)
          Row(
            children: [
              const Icon(Icons.checklist_rounded, size: 18),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  "Today's Study Topics",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                '$doneCount/${_goals.length} done',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 6),
              TextButton.icon(
                onPressed: _addNewTopic,
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                icon: const Icon(Icons.add_rounded, size: 16),
                label: const Text('Add', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          if (_goals.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'No topics added yet. Tap + Add to plan today\'s study topics.',
                style: TextStyle(fontSize: 12.5, color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          for (int i = 0; i < _goals.length; i++)
            Row(
              children: [
                Checkbox(
                  value: _goals[i]['done'] == true,
                  visualDensity: VisualDensity.compact,
                  onChanged: (v) async {
                    setState(() => _goals[i]['done'] = v ?? false);
                    await _saveGoals();
                  },
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => _editGoalTitle(i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _goals[i]['title']?.toString() ?? '',
                              style: TextStyle(
                                fontSize: 13,
                                decoration: _goals[i]['done'] == true ? TextDecoration.lineThrough : null,
                                color: _goals[i]['done'] == true
                                    ? theme.colorScheme.onSurfaceVariant
                                    : theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                          if (((_goals[i]['focusedSec'] as num?)?.toInt() ?? 0) >= 60)
                            Container(
                              margin: const EdgeInsets.only(left: 6),
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                _formatDurationBadge((_goals[i]['focusedSec'] as num).toInt()),
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _activeTopicIndex == i && _timerStatus == _FocusTimerStatus.running
                        ? Icons.timelapse_rounded
                        : Icons.play_circle_outline_rounded,
                    size: 18,
                    color: _activeTopicIndex == i
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outline,
                  ),
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Focus on this topic',
                  onPressed: () => _startTimer(topicIndex: i),
                ),
                IconButton(
                  icon: Icon(Icons.delete_outline_rounded, size: 17, color: theme.colorScheme.outline),
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Remove topic',
                  onPressed: () => _deleteTopic(i),
                ),
              ],
            ),
          const Divider(height: 16),

          // 4. Opt-in Daily Morning Briefing (Offline Local Notification)
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            dense: true,
            secondary: Icon(Icons.wb_sunny_outlined, color: theme.colorScheme.primary, size: 20),
            title: const Text(
              'Daily Study Briefing Reminder',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              kIsWeb
                  ? 'Available on the Android app for offline daily study reminders'
                  : 'Offline daily reminder with your exam countdown & desk',
              style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
            ),
            value: _morningBriefingEnabled,
            onChanged: (val) async {
              setState(() => _morningBriefingEnabled = val);
              final now = DateTime.now();
              final today = DateTime(now.year, now.month, now.day);
              final daysLeft = widget.student.targetExamDate != null
                  ? DateTime(
                      widget.student.targetExamDate!.year,
                      widget.student.targetExamDate!.month,
                      widget.student.targetExamDate!.day,
                    ).difference(today).inDays
                  : null;
              await NotificationService.setDailyMorningBriefing(
                enabled: val,
                examName: widget.student.targetExamName ?? '',
                daysLeft: daysLeft,
                seatLabel: widget.seatLabel,
              );
            },
          ),
        ],
      ),
    );
  }
}
