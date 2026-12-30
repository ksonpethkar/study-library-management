import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/models/student_model.dart';
import 'package:url_launcher/url_launcher.dart';

/// Daily Student Engagement Hub — 100% Zero-Storage-Bloat,
/// Zero Streaks / Zero Gamification, Trilingual (EN / HI / MR).
///
/// Includes:
/// 1. Automatic Daily Morning Quote (EN/HI/MR based on app locale)
/// 2. 24-Hr Expiring Library Resources Feed (reads announcements with expiry; 0 KB Storage)
/// 3. Spaced Repetition Revision Queue (1 -> 3 -> 7 -> 21 days)
/// 4. Weekly Study Log (reads existing StudentDailyFocusCard timer keys)
/// 5. Mistake & Formula Pocket (offline searchable scratchpad/notes)
/// 6. Private Mock Test / PYQ Score Tracker (offline, zero leaderboards)
class StudentDailyEngagementHub extends StatefulWidget {
  final StudentModel student;
  final String libraryId;

  const StudentDailyEngagementHub({
    super.key,
    required this.student,
    this.libraryId = '',
  });

  @override
  State<StudentDailyEngagementHub> createState() =>
      _StudentDailyEngagementHubState();
}

class _StudentDailyEngagementHubState extends State<StudentDailyEngagementHub> {
  static const List<int> _revisionIntervalsDays = [1, 3, 7, 21];

  int _selectedTab = 0; // 0=Revision, 1=Weekly, 2=Notes, 3=Tests
  bool _loading = true;

  // Spaced repetition items: {id, title, subject, stage, nextReviewDate}
  List<Map<String, dynamic>> _revisions = [];

  // Weekly study log: last 7 days [{dateKey, label, seconds}]
  List<Map<String, dynamic>> _weeklyDays = [];
  int _weekTotalSec = 0;

  // Mistake & Formula pocket: {id, subject, note, updatedAt}
  List<Map<String, dynamic>> _notes = [];
  String _noteFilter = '';
  final TextEditingController _searchCtrl = TextEditingController();

  // Private Mock Test / PYQ scores: {id, name, score, total, date}
  List<Map<String, dynamic>> _mockTests = [];

  String get _revPrefKey => 'student_spaced_revisions_${widget.student.id}';
  String get _notesPrefKey => 'student_mistake_notes_${widget.student.id}';
  String get _testsPrefKey => 'student_mock_tests_${widget.student.id}';
  String get _todayKey => DateFormat('yyyy-MM-dd').format(DateTime.now());

  static const List<Map<String, String>> _dailyQuotes = [
    {
      'en': 'Small daily revisions beat last-minute marathons every single time.',
      'hi': 'रोज़ किया गया छोटा-सा रिवीज़न, आख़िरी दिन की भागदौड़ से कहीं बेहतर है।',
      'mr': 'दररोज केलेली छोटीशी उजळणी शेवटच्या क्षणाच्या धावपळीपेक्षा नेहमीच श्रेष्ठ ठरते.',
    },
    {
      'en': 'Protect your quiet desk hours today — your future self is counting on them.',
      'hi': 'आज अपने शांत अध्ययन के घंटों को सहेजें — आपका भविष्य इसी पर टिका है।',
      'mr': 'आजच्या शांत अभ्यासाच्या तासांचे रक्षण करा — तुमचे भविष्य त्यावर अवलंबून आहे.',
    },
    {
      'en': 'One solved mistake today is one mark saved in the real exam.',
      'hi': 'आज सुधारी गई एक गलती, असली परीक्षा में बचाया गया एक अंक है।',
      'mr': 'आज सुधारलेली एक चूक म्हणजे प्रत्यक्ष परीक्षेत वाचलेला एक गुण.',
    },
    {
      'en': 'Focus on understanding one concept deeply rather than skimming ten.',
      'hi': 'दस विषयों को ऊपर से पढ़ने से बेहतर है, एक विषय को गहराई से समझें।',
      'mr': 'दहा विषय वरवर वाचण्यापेक्षा एक संकल्पना खोलवर समजून घ्या.',
    },
    {
      'en': 'Calm consistency builds exam confidence faster than anxiety ever will.',
      'hi': 'शांत निरंतरता, चिंता से कहीं तेज़ गति से परीक्षा का आत्मविश्वास बनाती है।',
      'mr': 'शांत सातत्य चिंतेपेक्षा कितीतरी वेगाने परीक्षेचा आत्मविश्वास घडवते.',
    },
    {
      'en': 'Start with the topic you postponed yesterday. Momentum follows action.',
      'hi': 'आज उसी विषय से शुरुआत करें जिसे कल टाला था। गति प्रयास के बाद आती है।',
      'mr': 'काल टाळलेल्या विषयापासूनच आज सुरुवात करा — कृतीतूनच वेग येतो.',
    },
    {
      'en': 'Short breaks keep your mind sharp; endless scrolling drains it silently.',
      'hi': 'छोटे ब्रेक दिमाग को तेज़ रखते हैं; लगातार स्क्रॉलिंग उसे चुपचाप थका देती है।',
      'mr': 'छोटे विश्रांतीचे ब्रेक मन तल्लख ठेवतात; अनावश्यक स्क्रोलिंग ते हळूच थकवते.',
    },
    {
      'en': 'Write down formulas in your own words — recall becomes effortless.',
      'hi': 'सूत्रों को अपने शब्दों में लिखें — उन्हें याद करना आसान हो जाएगा।',
      'mr': 'सूत्रे स्वतःच्या शब्दांत लिहून ठेवा — आठवणे अगदी सोपे होते.',
    },
    {
      'en': 'Your pace is your own. Compare today only with yesterday.',
      'hi': 'आपकी गति आपकी अपनी है। आज की तुलना केवल कल से करें।',
      'mr': 'तुमचा वेग तुमचा स्वतःचा आहे — आजची तुलना फक्त कालच्या दिवसाशी करा.',
    },
    {
      'en': 'Good sleep is part of exam preparation, not time lost.',
      'hi': 'अच्छी नींद भी परीक्षा की तैयारी का हिस्सा है, समय की बर्बादी नहीं।',
      'mr': 'चांगली झोप हा देखील परीक्षेच्या तयारीचा भाग आहे, वेळेचा अपव्यय नाही.',
    },
    {
      'en': 'Review your mistake pocket before closing your desk today.',
      'hi': 'आज पढ़ाई खत्म करने से पहले अपनी मिस्टेक पॉकेट एक बार ज़रूर देखें।',
      'mr': 'आज अभ्यास संपवण्यापूर्वी तुमची मिस्टेक पॉकेट एकदा नक्की पाहून घ्या.',
    },
    {
      'en': 'Clarity comes from practice. Practice the hard questions first.',
      'hi': 'स्पष्टता अभ्यास से आती है। कठिन प्रश्नों का अभ्यास पहले करें।',
      'mr': 'स्पष्टता सरावातून येते — कठीण प्रश्नांचा सराव आधी करा.',
    },
    {
      'en': 'Every uninterrupted 25-minute block pushes your preparation forward.',
      'hi': 'हर बिना रुकावट के 25 मिनट का सत्र आपकी तैयारी को आगे बढ़ाता है।',
      'mr': 'प्रत्येक अखंड २५ मिनिटांचा अभ्यास सत्र तुमची तयारी एक पाऊल पुढे नेते.',
    },
    {
      'en': 'Turn doubts into questions today so they never surprise you on exam day.',
      'hi': 'आज अपनी शंकाओं को प्रश्नों में बदलें, ताकि परीक्षा में कोई झटका न लगे।',
      'mr': 'आजच तुमच्या शंकांचे प्रश्नांत रूपांतर करा, म्हणजे परीक्षेत गोंधळ होणार नाही.',
    },
    {
      'en': 'Finish today with a clear plan for tomorrow morning.',
      'hi': 'आज का दिन कल सुबह की स्पष्ट योजना के साथ समाप्त करें।',
      'mr': 'आजचा दिवस उद्या सकाळच्या स्पष्ट नियोजनासह संपवा.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  String _lang(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode.toLowerCase();
    if (code == 'hi' || code == 'mr') return code;
    return 'en';
  }

  String _t(String lang, String en, String hi, String mr) {
    if (lang == 'hi') return hi;
    if (lang == 'mr') return mr;
    return en;
  }

  Future<void> _loadAll() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // 1. Spaced repetition queue
      final rawRev = prefs.getString(_revPrefKey);
      List<Map<String, dynamic>> revList = [];
      if (rawRev != null && rawRev.isNotEmpty) {
        final decoded = jsonDecode(rawRev);
        if (decoded is List) {
          revList = decoded
              .whereType<Map>()
              .map((e) => Map<String, dynamic>.from(e))
              .toList();
        }
      }

      // 2. Weekly study log from existing StudentDailyFocusCard timer keys
      final now = DateTime.now();
      final days = <Map<String, dynamic>>[];
      int total = 0;
      for (int i = 6; i >= 0; i--) {
        final d = now.subtract(Duration(days: i));
        final key = DateFormat('yyyy-MM-dd').format(d);
        final sec =
            prefs.getInt('student_daily_studied_sec_${widget.student.id}_$key') ??
                0;
        total += sec;
        days.add({
          'dateKey': key,
          'label': DateFormat('E').format(d).substring(0, 2),
          'seconds': sec,
          'isToday': i == 0,
        });
      }

      // 3. Mistake & Formula pocket
      final rawNotes = prefs.getString(_notesPrefKey);
      List<Map<String, dynamic>> noteList = [];
      if (rawNotes != null && rawNotes.isNotEmpty) {
        final decoded = jsonDecode(rawNotes);
        if (decoded is List) {
          noteList = decoded
              .whereType<Map>()
              .map((e) => Map<String, dynamic>.from(e))
              .toList();
        }
      }

      // 4. Private Mock Test / PYQ scores
      final rawTests = prefs.getString(_testsPrefKey);
      List<Map<String, dynamic>> testList = [];
      if (rawTests != null && rawTests.isNotEmpty) {
        final decoded = jsonDecode(rawTests);
        if (decoded is List) {
          testList = decoded
              .whereType<Map>()
              .map((e) => Map<String, dynamic>.from(e))
              .toList();
        }
      }

      if (!mounted) return;
      setState(() {
        _revisions = revList;
        _weeklyDays = days;
        _weekTotalSec = total;
        _notes = noteList;
        _mockTests = testList;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _saveRevisions() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_revPrefKey, jsonEncode(_revisions));
  }

  Future<void> _saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_notesPrefKey, jsonEncode(_notes));
  }

  Future<void> _saveTests() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_testsPrefKey, jsonEncode(_mockTests));
  }

  Future<void> _showAddTestDialog(String lang) async {
    final nameCtrl = TextEditingController();
    final scoreCtrl = TextEditingController();
    final totalCtrl = TextEditingController(text: '100');
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(_t(lang, 'Log Mock Test Score', 'मॉक टेस्ट स्कोर जोड़ें',
            'मॉक टेस्ट गुण जोडा')),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: _t(lang, 'Test / PYQ name', 'टेस्ट / PYQ नाम',
                        'टेस्ट / PYQ नाव'),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: scoreCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          labelText: _t(lang, 'Score', 'अंक', 'गुण'),
                          border: const OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: totalCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          labelText: _t(lang, 'Out of', 'कुल अंक', 'एकूण गुण'),
                          border: const OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(_t(lang, 'Cancel', 'रद्द करें', 'रद्द करा')),
          ),
          FilledButton(
            onPressed: () {
              final s = double.tryParse(scoreCtrl.text.trim());
              final t = double.tryParse(totalCtrl.text.trim());
              if (nameCtrl.text.trim().isEmpty || s == null || t == null || t <= 0) {
                return;
              }
              Navigator.pop(ctx, true);
            },
            child: Text(_t(lang, 'Save', 'सेव करें', 'सेव्ह करा')),
          ),
        ],
      ),
    );
    if (saved == true) {
      final score = double.tryParse(scoreCtrl.text.trim()) ?? 0;
      final total = double.tryParse(totalCtrl.text.trim()) ?? 100;
      setState(() {
        _mockTests.insert(0, {
          'id': DateTime.now().microsecondsSinceEpoch.toString(),
          'name': nameCtrl.text.trim(),
          'score': score,
          'total': total > 0 ? total : 100,
          'date': _todayKey,
        });
      });
      await _saveTests();
    }
    nameCtrl.dispose();
    scoreCtrl.dispose();
    totalCtrl.dispose();
  }

  Future<void> _deleteTest(String id) async {
    setState(() => _mockTests.removeWhere((t) => t['id'] == id));
    await _saveTests();
  }

  Widget _build24hResourcesBanner(String lang, ThemeData theme, ColorScheme cs) {
    final libId = widget.libraryId.trim();
    if (libId.isEmpty) return const SizedBox.shrink();
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('libraries')
          .doc(libId)
          .collection('announcements')
          .limit(12)
          .snapshots(),
      builder: (context, snap) {
        if (!snap.hasData) return const SizedBox.shrink();
        final now = DateTime.now();
        final urlRegex = RegExp(r'https?://[^\s]+', caseSensitive: false);
        final items = snap.data!.docs.map((doc) {
          final data = doc.data();
          final expRaw = data['expiresAt'];
          DateTime? exp;
          if (expRaw is Timestamp) exp = expRaw.toDate();
          final body = (data['message'] ?? data['body'] ?? '').toString();
          final title = (data['title'] ?? '').toString();
          final linkMatch = urlRegex.firstMatch('$title $body');
          final link = (data['resourceUrl'] ?? linkMatch?.group(0) ?? '').toString().trim();
          return {
            'id': doc.id,
            'title': title,
            'body': body,
            'expiresAt': exp,
            'link': link,
          };
        }).where((it) {
          final exp = it['expiresAt'] as DateTime?;
          if (exp == null) return false;
          final diff = exp.difference(now);
          return diff.inMinutes > 0 && diff.inHours <= 48;
        }).toList();

        if (items.isEmpty) return const SizedBox.shrink();

        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFD97706).withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFD97706).withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(Icons.schedule_rounded,
                      size: 18, color: Color(0xFFB45309)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      _t(lang, 'Limited-Time Study Material',
                          'सीमित समय अध्ययन सामग्री', 'मर्यादित वेळेचे अभ्यास साहित्य'),
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFB45309),
                      ),
                    ),
                  ),
                ],
              ),
              ...items.take(3).map((it) {
                final exp = it['expiresAt'] as DateTime;
                final rem = exp.difference(now);
                final remText = rem.inHours >= 1
                    ? _t(lang, '${rem.inHours}h left', '${rem.inHours} घंटे बाकी',
                        '${rem.inHours} तास बाकी')
                    : _t(lang, '${rem.inMinutes}m left', '${rem.inMinutes} मिनट बाकी',
                        '${rem.inMinutes} मिनिटे बाकी');
                final link = it['link'] as String;
                return Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: cs.surface,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              it['title'] as String,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              remText,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFB45309),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (link.isNotEmpty)
                        TextButton.icon(
                          icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                          label: Text(_t(lang, 'Open', 'खोलें', 'उघडा')),
                          onPressed: () async {
                            final uri = Uri.tryParse(link);
                            if (uri != null) {
                              await launchUrl(uri,
                                  mode: LaunchMode.externalApplication);
                            }
                          },
                        ),
                    ],
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTestsTab(String lang, ThemeData theme, ColorScheme cs) {
    final pcts = _mockTests.map((t) {
      final s = (t['score'] as num?)?.toDouble() ?? 0;
      final tot = (t['total'] as num?)?.toDouble() ?? 100;
      return tot > 0 ? ((s / tot) * 100).clamp(0.0, 100.0) : 0.0;
    }).toList();
    final avg = pcts.isEmpty
        ? 0.0
        : pcts.reduce((a, b) => a + b) / pcts.length;
    final best = pcts.isEmpty
        ? 0.0
        : pcts.reduce((a, b) => a > b ? a : b);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: _miniStat(
                label: _t(lang, 'Average', 'औसत', 'सरासरी'),
                value: '${avg.toStringAsFixed(0)}%',
                color: cs.primary,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _miniStat(
                label: _t(lang, 'Best', 'सर्वश्रेष्ठ', 'सर्वोत्तम'),
                value: '${best.toStringAsFixed(0)}%',
                color: const Color(0xFF059669),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (pcts.length >= 2) ...[
          Container(
            height: 82,
            padding: const EdgeInsets.fromLTRB(10, 12, 10, 8),
            decoration: BoxDecoration(
              color: cs.primary.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: cs.primary.withValues(alpha: 0.16)),
            ),
            child: CustomPaint(
              painter: _MockTestTrendPainter(
                values: pcts.reversed.take(10).toList(),
                lineColor: cs.primary,
                gridColor: cs.outlineVariant.withValues(alpha: 0.4),
              ),
              child: const SizedBox.expand(),
            ),
          ),
          const SizedBox(height: 8),
        ],
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () => _showAddTestDialog(lang),
            icon: const Icon(Icons.add_rounded, size: 17),
            label: Text(_t(lang, 'Log Test', 'टेस्ट जोड़ें', 'टेस्ट जोडा')),
          ),
        ),
        if (_mockTests.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              _t(
                lang,
                'Track your own PYQ & mock test scores privately — zero rankings, just personal progress.',
                'अपने PYQ और मॉक टेस्ट स्कोर निजी रूप से ट्रैक करें — कोई रैंकिंग नहीं।',
                'तुमचे PYQ व मॉक टेस्ट गुण खाजगीपणे नोंदवा — कोणतेही रँकिंग नाही.',
              ),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
          )
        else
          ..._mockTests.take(8).map((t) {
            final s = (t['score'] as num?)?.toDouble() ?? 0;
            final tot = (t['total'] as num?)?.toDouble() ?? 100;
            final pct = tot > 0 ? ((s / tot) * 100).clamp(0.0, 100.0) : 0.0;
            return Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                t['name']?.toString() ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                            ),
                            Text(
                              '${s.toStringAsFixed(s % 1 == 0 ? 0 : 1)}/${tot.toStringAsFixed(tot % 1 == 0 ? 0 : 1)} (${pct.toStringAsFixed(0)}%)',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: cs.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: pct / 100.0,
                            minHeight: 6,
                            backgroundColor:
                                cs.outlineVariant.withValues(alpha: 0.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    visualDensity: VisualDensity.compact,
                    onPressed: () => _deleteTest(t['id']?.toString() ?? ''),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  int get _dueTodayCount {
    final today = _todayKey;
    return _revisions.where((r) {
      final due = (r['nextReviewDate'] ?? '').toString();
      final stage = (r['stage'] as num?)?.toInt() ?? 0;
      return stage < _revisionIntervalsDays.length && due.compareTo(today) <= 0;
    }).length;
  }

  String _formatDurationShort(int sec) {
    if (sec <= 0) return '0m';
    final h = sec ~/ 3600;
    final m = (sec % 3600) ~/ 60;
    if (h > 0 && m > 0) return '${h}h ${m}m';
    if (h > 0) return '${h}h';
    return '${m}m';
  }

  Future<void> _showAddRevisionDialog(String lang) async {
    final titleCtrl = TextEditingController();
    final subjectCtrl = TextEditingController();
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(_t(lang, 'Add Revision Topic', 'रिवीज़न टॉपिक जोड़ें',
            'रिव्हिजन टॉपिक जोडा')),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: _t(lang, 'Topic studied today',
                        'आज पढ़ा गया टॉपिक', 'आज वाचलेला टॉपिक'),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: subjectCtrl,
                  decoration: InputDecoration(
                    labelText: _t(lang, 'Subject (optional)', 'विषय (वैकल्पिक)',
                        'विषय (ऐच्छिक)'),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  _t(
                    lang,
                    'Auto-scheduled on Day 1 → 3 → 7 → 21.',
                    'दिन 1 → 3 → 7 → 21 को अपने-आप रिवीज़न सूची में आएगा।',
                    'दिवस 1 → 3 → 7 → 21 ला आपोआप रिव्हिजन यादीत येईल.',
                  ),
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(_t(lang, 'Cancel', 'रद्द करें', 'रद्द करा')),
          ),
          FilledButton(
            onPressed: () {
              if (titleCtrl.text.trim().isEmpty) return;
              Navigator.pop(ctx, true);
            },
            child: Text(_t(lang, 'Add', 'जोड़ें', 'जोडा')),
          ),
        ],
      ),
    );
    if (saved == true && titleCtrl.text.trim().isNotEmpty) {
      final nextDate = DateFormat('yyyy-MM-dd')
          .format(DateTime.now().add(Duration(days: _revisionIntervalsDays[0])));
      setState(() {
        _revisions.insert(0, {
          'id': DateTime.now().microsecondsSinceEpoch.toString(),
          'title': titleCtrl.text.trim(),
          'subject': subjectCtrl.text.trim(),
          'stage': 0,
          'nextReviewDate': nextDate,
        });
      });
      await _saveRevisions();
    }
    titleCtrl.dispose();
    subjectCtrl.dispose();
  }

  Future<void> _markRevised(Map<String, dynamic> item) async {
    final stage = ((item['stage'] as num?)?.toInt() ?? 0) + 1;
    setState(() {
      item['stage'] = stage;
      if (stage < _revisionIntervalsDays.length) {
        final days = _revisionIntervalsDays[stage];
        item['nextReviewDate'] = DateFormat('yyyy-MM-dd')
            .format(DateTime.now().add(Duration(days: days)));
      }
    });
    await _saveRevisions();
  }

  Future<void> _deleteRevision(String id) async {
    setState(() => _revisions.removeWhere((r) => r['id'] == id));
    await _saveRevisions();
  }

  Future<void> _showNoteDialog(String lang, {Map<String, dynamic>? existing}) async {
    final subjectCtrl =
        TextEditingController(text: existing?['subject']?.toString() ?? '');
    final noteCtrl =
        TextEditingController(text: existing?['note']?.toString() ?? '');
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existing == null
            ? _t(lang, 'Add Mistake / Formula', 'गलती / सूत्र जोड़ें',
                'चूक / सूत्र जोडा')
            : _t(lang, 'Edit Note', 'नोट बदलें', 'नोट बदला')),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: subjectCtrl,
                  decoration: InputDecoration(
                    labelText: _t(lang, 'Subject / Tag', 'विषय / टैग',
                        'विषय / टॅग'),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: noteCtrl,
                  autofocus: true,
                  maxLines: 4,
                  minLines: 2,
                  decoration: InputDecoration(
                    labelText: _t(lang, 'Mistake, formula or quick note',
                        'गलती, सूत्र या नोट', 'चूक, सूत्र किंवा नोट'),
                    border: const OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(_t(lang, 'Cancel', 'रद्द करें', 'रद्द करा')),
          ),
          FilledButton(
            onPressed: () {
              if (noteCtrl.text.trim().isEmpty) return;
              Navigator.pop(ctx, true);
            },
            child: Text(_t(lang, 'Save', 'सेव करें', 'सेव्ह करा')),
          ),
        ],
      ),
    );
    if (saved == true && noteCtrl.text.trim().isNotEmpty) {
      setState(() {
        if (existing != null) {
          existing['subject'] = subjectCtrl.text.trim();
          existing['note'] = noteCtrl.text.trim();
          existing['updatedAt'] = _todayKey;
        } else {
          _notes.insert(0, {
            'id': DateTime.now().microsecondsSinceEpoch.toString(),
            'subject': subjectCtrl.text.trim(),
            'note': noteCtrl.text.trim(),
            'updatedAt': _todayKey,
          });
        }
      });
      await _saveNotes();
    }
    subjectCtrl.dispose();
    noteCtrl.dispose();
  }

  Future<void> _deleteNote(String id) async {
    setState(() => _notes.removeWhere((n) => n['id'] == id));
    await _saveNotes();
  }

  @override
  Widget build(BuildContext context) {
    final lang = _lang(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final dayOfYear = int.tryParse(DateFormat('D').format(DateTime.now())) ?? 1;
    final quote = _dailyQuotes[dayOfYear % _dailyQuotes.length][lang] ??
        _dailyQuotes[0]['en']!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Daily Morning Quote Card (automatic EN/HI/MR, 100% offline)
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: cs.primaryContainer.withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: cs.primary.withValues(alpha: 0.2)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.wb_sunny_outlined, color: cs.primary, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _t(lang, 'Morning Thought', 'आज का सुविचार',
                          'आजचा सुविचार'),
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: cs.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      quote,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.35),
                    ),
                  ],
                ),
              ),
              Semantics(
                button: true,
                label: _t(lang, 'Copy daily quote', 'सुविचार कॉपी करें',
                    'सुविचार कॉपी करा'),
                child: IconButton(
                  tooltip: _t(lang, 'Copy', 'कॉपी', 'कॉपी'),
                  icon: const Icon(Icons.copy_rounded, size: 18),
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: quote));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(_t(lang, 'Quote copied', 'सुविचार कॉपी हुआ',
                            'सुविचार कॉपी झाला')),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // 1b. Limited-time (24-48h) Library Resources / Current Affairs Feed (0 KB Firebase Storage)
        _build24hResourcesBanner(lang, theme, cs),

        // 2. Offline Daily Study Tools Card (Revision | Weekly | Notes | Tests)
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.6)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(Icons.menu_book_rounded, size: 19, color: cs.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _t(lang, 'Study Companion', 'अध्ययन साथी', 'अभ्यास साथी'),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (_dueTodayCount > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD97706).withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _t(
                          lang,
                          '$_dueTodayCount due',
                          '$_dueTodayCount बाकी',
                          '$_dueTodayCount बाकी',
                        ),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFB45309),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              // Deterministic bounded tab strip (no intrinsic freeze)
              Row(
                children: [
                  Expanded(
                    child: _hubTabButton(
                      index: 0,
                      icon: Icons.history_rounded,
                      label: _t(lang, 'Revision', 'रिवीज़न', 'उजळणी'),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _hubTabButton(
                      index: 1,
                      icon: Icons.timelapse_rounded,
                      label: _t(lang, 'Weekly', 'सप्ताह', 'आठवडा'),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _hubTabButton(
                      index: 2,
                      icon: Icons.edit_outlined,
                      label: _t(lang, 'Notes', 'नोट्स', 'नोट्स'),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _hubTabButton(
                      index: 3,
                      icon: Icons.flag_rounded,
                      label: _t(lang, 'Tests', 'टेस्ट', 'टेस्ट'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (_loading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                )
              else
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: KeyedSubtree(
                    key: ValueKey<int>(_selectedTab),
                    child: _selectedTab == 0
                        ? _buildRevisionTab(lang, theme, cs)
                        : _selectedTab == 1
                            ? _buildWeeklyLogTab(lang, theme, cs)
                            : _selectedTab == 2
                                ? _buildNotesTab(lang, theme, cs)
                                : _buildTestsTab(lang, theme, cs),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _hubTabButton({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final cs = Theme.of(context).colorScheme;
    final active = _selectedTab == index;
    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => _selectedTab = index);
          if (index == 1) _loadAll(); // Refresh weekly log after focus timer sessions
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
          decoration: BoxDecoration(
            color: active
                ? cs.primary.withValues(alpha: 0.12)
                : cs.surfaceContainerHighest.withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: active ? cs.primary : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 15, color: active ? cs.primary : cs.onSurfaceVariant),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: active ? cs.primary : cs.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRevisionTab(String lang, ThemeData theme, ColorScheme cs) {
    final today = _todayKey;
    final sorted = [..._revisions]..sort((a, b) {
        final aDone = ((a['stage'] as num?)?.toInt() ?? 0) >=
            _revisionIntervalsDays.length;
        final bDone = ((b['stage'] as num?)?.toInt() ?? 0) >=
            _revisionIntervalsDays.length;
        if (aDone != bDone) return aDone ? 1 : -1;
        return (a['nextReviewDate'] ?? '')
            .toString()
            .compareTo((b['nextReviewDate'] ?? '').toString());
      });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                _t(
                  lang,
                  '1 → 3 → 7 → 21 day offline revision queue',
                  '1 → 3 → 7 → 21 दिन ऑफ़लाइन रिवीज़न सूची',
                  '1 → 3 → 7 → 21 दिवस ऑफलाइन उजळणी यादी',
                ),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
            ),
            TextButton.icon(
              onPressed: () => _showAddRevisionDialog(lang),
              icon: const Icon(Icons.add_rounded, size: 17),
              label: Text(_t(lang, 'Add', 'जोड़ें', 'जोडा')),
            ),
          ],
        ),
        if (sorted.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Text(
              _t(
                lang,
                'Add a topic you studied today — it will remind you automatically on days 1, 3, 7 & 21.',
                'आज पढ़ा हुआ टॉपिक जोड़ें — यह दिन 1, 3, 7 व 21 को अपने-आप याद दिलाएगा।',
                'आज वाचलेला टॉपिक जोडा — तो दिवस 1, 3, 7 व 21 ला आपोआप आठवण करून देईल.',
              ),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
          )
        else
          ...sorted.take(8).map((item) {
            final stage = (item['stage'] as num?)?.toInt() ?? 0;
            final completed = stage >= _revisionIntervalsDays.length;
            final due = (item['nextReviewDate'] ?? '').toString();
            final isDue = !completed && due.compareTo(today) <= 0;
            final subject = (item['subject'] ?? '').toString().trim();

            return Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: isDue
                    ? const Color(0xFFD97706).withValues(alpha: 0.08)
                    : cs.surfaceContainerHighest.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isDue
                      ? const Color(0xFFD97706).withValues(alpha: 0.4)
                      : Colors.transparent,
                ),
              ),
              child: Row(
                children: [
                  Semantics(
                    button: true,
                    label: completed
                        ? _t(lang, 'Completed', 'पूर्ण', 'पूर्ण')
                        : _t(lang, 'Mark revised', 'रिवीज़न पूर्ण', 'उजळणी पूर्ण'),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: completed ? null : () => _markRevised(item),
                      child: Icon(
                        completed
                            ? Icons.check_circle_rounded
                            : Icons.circle_outlined,
                        size: 20,
                        color: completed
                            ? const Color(0xFF059669)
                            : (isDue ? const Color(0xFFD97706) : cs.outline),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title']?.toString() ?? '',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            decoration:
                                completed ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          completed
                              ? _t(lang, 'All 4 revisions done ✓',
                                  'चारों रिवीज़न पूर्ण ✓', 'चारही उजळण्या पूर्ण ✓')
                              : '${subject.isNotEmpty ? '$subject • ' : ''}'
                                  '${isDue ? _t(lang, 'Due today', 'आज बाकी', 'आज बाकी') : due}'
                                  ' (${stage + 1}/4)',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: isDue
                                ? const Color(0xFFB45309)
                                : cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    visualDensity: VisualDensity.compact,
                    onPressed: () =>
                        _deleteRevision(item['id']?.toString() ?? ''),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildWeeklyLogTab(String lang, ThemeData theme, ColorScheme cs) {
    final maxSec = _weeklyDays.fold<int>(
        1800, (m, d) => (d['seconds'] as int) > m ? (d['seconds'] as int) : m);
    final todaySec =
        _weeklyDays.isNotEmpty ? (_weeklyDays.last['seconds'] as int) : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: _miniStat(
                label: _t(lang, 'Last 7 Days', 'पिछले 7 दिन', 'मागील 7 दिवस'),
                value: _formatDurationShort(_weekTotalSec),
                color: cs.primary,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _miniStat(
                label: _t(lang, 'Today', 'आज', 'आज'),
                value: _formatDurationShort(todaySec),
                color: const Color(0xFF059669),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 112,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: _weeklyDays.map((d) {
              final sec = d['seconds'] as int;
              final isToday = d['isToday'] == true;
              final ratio = (sec / maxSec).clamp(0.05, 1.0);
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        sec > 0 ? _formatDurationShort(sec) : '-',
                        style: const TextStyle(fontSize: 9.5),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 68 * ratio,
                        decoration: BoxDecoration(
                          color: isToday
                              ? cs.primary
                              : cs.primary.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        d['label']?.toString() ?? '',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight:
                              isToday ? FontWeight.w700 : FontWeight.w500,
                          color: isToday ? cs.primary : cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _t(
            lang,
            'Private summary from your Desk Focus Timer — no leaderboards, just your own progress.',
            'आपके फ़ोकस टाइमर से बना निजी सारांश — कोई रैंकिंग नहीं, केवल आपकी प्रगति।',
            'तुमच्या फोकस टायमरमधील खाजगी सारांश — कोणताही लीडरबोर्ड नाही, फक्त तुमची प्रगती.',
          ),
          style: theme.textTheme.labelSmall?.copyWith(
            color: cs.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _miniStat({
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: 11, color: color, fontWeight: FontWeight.w600)),
          const SizedBox(height: 2),
          Text(value,
              style: TextStyle(
                  fontSize: 18, color: color, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }

  Widget _buildNotesTab(String lang, ThemeData theme, ColorScheme cs) {
    final query = _noteFilter.trim().toLowerCase();
    final filtered = query.isEmpty
        ? _notes
        : _notes.where((n) {
            final s = (n['subject'] ?? '').toString().toLowerCase();
            final t = (n['note'] ?? '').toString().toLowerCase();
            return s.contains(query) || t.contains(query);
          }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchCtrl,
                onChanged: (v) => setState(() => _noteFilter = v),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: _t(lang, 'Filter notes / formulas...',
                      'नोट्स / सूत्र खोजें...', 'नोट्स / सूत्रे शोधा...'),
                  border: const OutlineInputBorder(),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  suffixIcon: _noteFilter.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close_rounded, size: 16),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() => _noteFilter = '');
                          },
                        )
                      : null,
                ),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton.icon(
              onPressed: () => _showNoteDialog(lang),
              icon: const Icon(Icons.add_rounded, size: 16),
              label: Text(_t(lang, 'Add', 'जोड़ें', 'जोडा')),
              style: FilledButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
            ),
          ],
        ),
        if (filtered.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Text(
              _t(
                lang,
                'Save tricky mistakes, formulas & quick points here — works 100% offline.',
                'महत्वपूर्ण गलतियाँ, सूत्र और नोट्स यहाँ सेव करें — 100% ऑफ़लाइन।',
                'महत्त्वाच्या चुका, सूत्रे आणि नोट्स इथे सेव्ह करा — 100% ऑफलाइन.',
              ),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
          )
        else
          ...filtered.take(10).map((n) {
            final subject = (n['subject'] ?? '').toString().trim();
            final note = (n['note'] ?? '').toString();
            return Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (subject.isNotEmpty)
                          Container(
                            margin: const EdgeInsets.only(bottom: 4),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: cs.primary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              subject,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: cs.primary,
                              ),
                            ),
                          ),
                        Text(note, style: theme.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, size: 16),
                    visualDensity: VisualDensity.compact,
                    onPressed: () => _showNoteDialog(lang, existing: n),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline_rounded, size: 16),
                    visualDensity: VisualDensity.compact,
                    onPressed: () => _deleteNote(n['id']?.toString() ?? ''),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }
}

class _MockTestTrendPainter extends CustomPainter {
  final List<double> values;
  final Color lineColor;
  final Color gridColor;

  _MockTestTrendPainter({
    required this.values,
    required this.lineColor,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 0.8;
    for (final frac in [0.0, 0.5, 1.0]) {
      final y = size.height * frac;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final pts = <Offset>[];
    final stepX = size.width / (values.length - 1);
    for (int i = 0; i < values.length; i++) {
      final pct = values[i].clamp(0.0, 100.0) / 100.0;
      pts.add(Offset(i * stepX, size.height - (pct * size.height)));
    }

    final linePath = Path()..moveTo(pts.first.dx, pts.first.dy);
    final fillPath = Path()
      ..moveTo(pts.first.dx, size.height)
      ..lineTo(pts.first.dx, pts.first.dy);
    for (int i = 1; i < pts.length; i++) {
      linePath.lineTo(pts[i].dx, pts[i].dy);
      fillPath.lineTo(pts[i].dx, pts[i].dy);
    }
    fillPath.lineTo(pts.last.dx, size.height);
    fillPath.close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            lineColor.withValues(alpha: 0.22),
            lineColor.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );
    canvas.drawPath(
      linePath,
      Paint()
        ..color = lineColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    final dotPaint = Paint()..color = lineColor;
    for (final p in pts) {
      canvas.drawCircle(p, 3.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _MockTestTrendPainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.lineColor != lineColor;
}
