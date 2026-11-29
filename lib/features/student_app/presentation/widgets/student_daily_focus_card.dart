import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/services/notification_service.dart';

/// Pure-utility daily study card for Student Home (Target & Focus tab):
/// - Today's 3 Study Goals (resets daily, zero streaks/gamification)
/// - Today's Target Subject 1-line note
/// - Built-in 25m / 50m Pomodoro Focus Timer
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
  static const int _preset25 = 25 * 60;
  static const int _preset50 = 50 * 60;

  List<Map<String, dynamic>> _goals = [];
  String _todaySubject = '';
  bool _morningBriefingEnabled = false;

  int _selectedDurationSec = _preset25;
  int _remainingSec = _preset25;
  bool _isRunning = false;
  Timer? _timer;

  String get _todayKey => DateFormat('yyyy-MM-dd').format(DateTime.now());
  String get _goalsPrefKey => 'student_daily_goals_${widget.student.id}_$_todayKey';
  String get _subjectPrefKey => 'student_daily_subject_${widget.student.id}';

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
        {'title': 'Complete morning revision block', 'done': false},
        {'title': 'Solve 1 practice / PYQ set', 'done': false},
        {'title': 'Review mistakes before leaving desk', 'done': false},
      ];
      if (rawGoals != null && rawGoals.isNotEmpty) {
        final decoded = jsonDecode(rawGoals);
        if (decoded is List) {
          parsed = decoded.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList();
        }
      }

      final subject = prefs.getString(_subjectPrefKey) ?? '';
      final briefing = prefs.getBool('student_daily_morning_briefing') ?? false;

      if (mounted) {
        setState(() {
          _goals = parsed;
          _todaySubject = subject;
          _morningBriefingEnabled = briefing;
        });
      }
    } catch (_) {}
  }

  Future<void> _saveGoals() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_goalsPrefKey, jsonEncode(_goals));
    } catch (_) {}
  }

  Future<void> _editSubjectNote() async {
    final ctrl = TextEditingController(text: _todaySubject);
    final saved = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Today's Target Subject", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'e.g. Polity Ch. 4–6 / Organic Chemistry',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, ctrl.text.trim()), child: const Text('Save')),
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

  Future<void> _editGoalTitle(int index) async {
    final ctrl = TextEditingController(text: _goals[index]['title']?.toString() ?? '');
    final updated = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Study Goal ${index + 1}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'What do you want to finish today?',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, ctrl.text.trim()), child: const Text('Update')),
        ],
      ),
    );
    ctrl.dispose();
    if (updated == null || updated.isEmpty) return;
    setState(() => _goals[index]['title'] = updated);
    await _saveGoals();
  }

  void _toggleTimer() {
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
      return;
    }
    setState(() => _isRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_remainingSec <= 1) {
        _timer?.cancel();
        setState(() {
          _isRunning = false;
          _remainingSec = _selectedDurationSec;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Focus session complete! Take a short 5-minute break.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        setState(() => _remainingSec--);
      }
    });
  }

  void _selectPreset(int seconds) {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _selectedDurationSec = seconds;
      _remainingSec = seconds;
    });
  }

  String _formatClock(int totalSec) {
    final m = (totalSec ~/ 60).toString().padLeft(2, '0');
    final s = (totalSec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final doneCount = _goals.where((g) => g['done'] == true).length;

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
                          _todaySubject.isEmpty ? 'Tap to set today\'s subject or chapter...' : _todaySubject,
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

          // 2. Built-In Focus Timer (25m / 50m)
          Row(
            children: [
              const Icon(Icons.timer_outlined, size: 18),
              const SizedBox(width: 6),
              const Text(
                'Desk Focus Timer',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              ChoiceChip(
                label: const Text('25m', style: TextStyle(fontSize: 11.5)),
                selected: _selectedDurationSec == _preset25,
                visualDensity: VisualDensity.compact,
                onSelected: (_) => _selectPreset(_preset25),
              ),
              const SizedBox(width: 6),
              ChoiceChip(
                label: const Text('50m', style: TextStyle(fontSize: 11.5)),
                selected: _selectedDurationSec == _preset50,
                visualDensity: VisualDensity.compact,
                onSelected: (_) => _selectPreset(_preset50),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4)),
            ),
            child: Row(
              children: [
                Text(
                  _formatClock(_remainingSec),
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: _isRunning ? theme.colorScheme.primary : theme.colorScheme.onSurface,
                  ),
                ),
                const Spacer(),
                FilledButton.tonalIcon(
                  onPressed: _toggleTimer,
                  icon: Icon(_isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded, size: 18),
                  label: Text(_isRunning ? 'Pause' : 'Start'),
                ),
                const SizedBox(width: 6),
                IconButton(
                  tooltip: 'Reset timer',
                  onPressed: () => _selectPreset(_selectedDurationSec),
                  icon: const Icon(Icons.refresh_rounded, size: 20),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // 3. Today's 3 Study Goals (resets daily)
          Row(
            children: [
              const Icon(Icons.checklist_rounded, size: 18),
              const SizedBox(width: 6),
              const Text(
                "Today's 3 Study Goals",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Text(
                '$doneCount/${_goals.length} done',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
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
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.edit_outlined, size: 15, color: theme.colorScheme.outline),
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Edit goal',
                  onPressed: () => _editGoalTitle(i),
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
