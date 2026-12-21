import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/services/app_notification_service.dart';

/// Shared 2-way In-App Alert & Reply Thread sheet for both Admin and Student.
/// Streams the single source-of-truth `notifications/{alertId}` doc and its
/// `replies` subcollection so Admin edits/deletes reflect live to the Student.
class InAppAlertThreadSheet extends StatefulWidget {
  final String libraryId;
  final String alertId;
  final bool isAdmin;
  final String? studentId;
  final String? studentName;
  final String? adminName;

  const InAppAlertThreadSheet({
    super.key,
    required this.libraryId,
    required this.alertId,
    required this.isAdmin,
    this.studentId,
    this.studentName,
    this.adminName,
  });

  static Future<void> show(
    BuildContext context, {
    required String libraryId,
    required String alertId,
    required bool isAdmin,
    String? studentId,
    String? studentName,
    String? adminName,
  }) {
    return showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => InAppAlertThreadSheet(
        libraryId: libraryId,
        alertId: alertId,
        isAdmin: isAdmin,
        studentId: studentId,
        studentName: studentName,
        adminName: adminName,
      ),
    );
  }

  @override
  State<InAppAlertThreadSheet> createState() => _InAppAlertThreadSheetState();
}

class _InAppAlertThreadSheetState extends State<InAppAlertThreadSheet> {
  final _replyCtrl = TextEditingController();
  bool _sending = false;
  String? _inlineError;

  DocumentReference<Map<String, dynamic>> get _alertRef => FirebaseFirestore.instance
      .collection('libraries')
      .doc(widget.libraryId)
      .collection('notifications')
      .doc(widget.alertId);

  @override
  void dispose() {
    _replyCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendReply(String alertTitle) async {
    final msg = _replyCtrl.text.trim();
    if (msg.isEmpty || _sending) return;
    setState(() {
      _sending = true;
      _inlineError = null;
    });

    try {
      final senderRole = widget.isAdmin ? 'admin' : 'student';
      final senderName = widget.isAdmin
          ? (widget.adminName?.isNotEmpty == true ? widget.adminName! : 'Library Admin')
          : (widget.studentName?.isNotEmpty == true ? widget.studentName! : 'Student');

      await _alertRef.collection('replies').add({
        'senderRole': senderRole,
        'senderName': senderName,
        'message': msg,
        'createdAt': FieldValue.serverTimestamp(),
      });

      await _alertRef.update({
        'lastReplyText': msg,
        'lastReplyBy': senderRole,
        'lastReplyAt': FieldValue.serverTimestamp(),
        if (widget.isAdmin) 'read': false,
      });

      if (!widget.isAdmin && widget.studentId != null && widget.studentId!.isNotEmpty) {
        await AppNotificationService.sendNotification(
          libraryId: widget.libraryId,
          title: 'Reply from ${widget.studentName?.isNotEmpty == true ? widget.studentName! : "Student"}',
          body: '$alertTitle: $msg',
          type: 'direct_message_reply',
          targetRole: 'admin',
          actionRoute: '/admin/students/${widget.studentId}',
          metadata: {
            'alertId': widget.alertId,
            'studentId': widget.studentId,
            'studentName': widget.studentName,
          },
        );
      } else if (widget.isAdmin && widget.studentId != null && widget.studentId!.isNotEmpty) {
        await AppNotificationService.sendNotification(
          libraryId: widget.libraryId,
          title: 'Message from Library Management 💬',
          body: '$alertTitle: $msg',
          type: 'direct_message_reply',
          targetRole: 'student',
          targetUserId: widget.studentId,
          actionRoute: '/student/home',
          metadata: {
            'alertId': widget.alertId,
            'studentId': widget.studentId,
          },
        );
      }

      if (mounted) {
        _replyCtrl.clear();
        setState(() => _sending = false);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _sending = false;
          _inlineError = AppErrorFormatter.toUserFriendly(e, actionContext: 'notification');
        });
      }
    }
  }

  Future<void> _editAlert(String currentTitle, String currentBody) async {
    final tCtrl = TextEditingController(text: currentTitle);
    final bCtrl = TextEditingController(text: currentBody);
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit In-App Alert'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: tCtrl,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: bCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Message *',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              if (bCtrl.text.trim().isEmpty) return;
              Navigator.pop(ctx, true);
            },
            child: const Text('Save Changes'),
          ),
        ],
      ),
    );
    if (saved == true) {
      await _alertRef.update({
        'title': tCtrl.text.trim().isEmpty ? 'Message from Library Admin' : tCtrl.text.trim(),
        'body': bCtrl.text.trim(),
        'isEdited': true,
        'editedAt': FieldValue.serverTimestamp(),
      });
    }
    tCtrl.dispose();
    bCtrl.dispose();
  }

  Future<void> _deleteAlert() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete In-App Alert?'),
        content: const Text('This removes the alert for both Admin and Student.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      try {
        await _alertRef.delete();
        if (mounted) Navigator.pop(context);
        messenger.showSnackBar(
          const SnackBar(
            content: Text('Alert deleted.'),
            backgroundColor: Color(0xFF059669),
          ),
        );
      } catch (e) {
        messenger.showSnackBar(
          const SnackBar(
            content: Text('Could not delete alert. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String _formatTs(dynamic raw) {
    DateTime? dt;
    if (raw is Timestamp) dt = raw.toDate();
    if (raw is String) dt = DateTime.tryParse(raw);
    if (dt == null) return 'Just now';
    return DateFormat('dd MMM, hh:mm a').format(dt);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.82),
        child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          stream: _alertRef.snapshots().handleError((_) {}),
          builder: (context, alertSnap) {
            if (alertSnap.connectionState == ConnectionState.waiting && !alertSnap.hasData) {
              return const SizedBox(
                height: 220,
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (!alertSnap.hasData || !alertSnap.data!.exists || alertSnap.data!.data() == null) {
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.notifications_off_outlined, size: 42, color: theme.colorScheme.outline),
                    const SizedBox(height: 10),
                    const Text('Alert no longer available', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
                  ],
                ),
              );
            }

            final data = alertSnap.data!.data()!;
            final title = (data['title'] ?? 'Message from Library Admin').toString();
            final body = (data['body'] ?? '').toString();
            final isEdited = data['isEdited'] == true;
            final isRead = data['read'] == true;
            final createdAt = _formatTs(data['createdAt']);

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 8, 6),
                  child: Row(
                    children: [
                      const Icon(Icons.notifications_active_rounded, color: Colors.amber, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          title,
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (widget.isAdmin) ...[
                        IconButton(
                          tooltip: 'Edit Alert',
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          onPressed: () => _editAlert(title, body),
                        ),
                        IconButton(
                          tooltip: 'Delete Alert',
                          icon: const Icon(Icons.delete_outline_rounded, size: 20, color: Colors.red),
                          onPressed: _deleteAlert,
                        ),
                      ],
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.3)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Library Admin',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                                Row(
                                  children: [
                                    if (isEdited)
                                      Container(
                                        margin: const EdgeInsets.only(right: 6),
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                        decoration: BoxDecoration(
                                          color: Colors.amber.withValues(alpha: 0.2),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: const Text('Edited', style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: Color(0xFFB45309))),
                                      ),
                                    Text(
                                      createdAt,
                                      style: TextStyle(fontSize: 10.5, color: theme.colorScheme.outline),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(body, style: const TextStyle(fontSize: 13.5, height: 1.35)),
                            if (widget.isAdmin) ...[
                              const SizedBox(height: 6),
                              Text(
                                isRead ? 'Seen by student ✓' : 'Unread by student',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: isRead ? const Color(0xFF059669) : theme.colorScheme.outline,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                        stream: _alertRef
                            .collection('replies')
                            .orderBy('createdAt', descending: false)
                            .snapshots()
                            .handleError((_) {}),
                        builder: (context, replySnap) {
                          final docs = replySnap.data?.docs ?? [];
                          if (docs.isEmpty) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                'No replies yet. Send a reply below.',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 12, color: theme.colorScheme.outline),
                              ),
                            );
                          }
                          return Column(
                            children: docs.map((d) {
                              final r = d.data();
                              final fromAdmin = (r['senderRole'] ?? '') == 'admin';
                              final isMine = fromAdmin == widget.isAdmin;
                              return Align(
                                alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  constraints: const BoxConstraints(maxWidth: 310),
                                  decoration: BoxDecoration(
                                    color: isMine
                                        ? theme.colorScheme.primary.withValues(alpha: 0.14)
                                        : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${r['senderName'] ?? (fromAdmin ? "Admin" : "Student")} • ${_formatTs(r['createdAt'])}',
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          color: theme.colorScheme.outline,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text('${r['message'] ?? ''}', style: const TextStyle(fontSize: 13)),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                if (_inlineError != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: Text(_inlineError!, style: const TextStyle(color: Colors.red, fontSize: 11.5)),
                  ),
                const Divider(height: 1),
                Padding(
                  padding: EdgeInsets.fromLTRB(12, 8, 12, 10 + MediaQuery.of(context).padding.bottom),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _replyCtrl,
                          enabled: !_sending,
                          minLines: 1,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            hintText: 'Write a reply...',
                            border: OutlineInputBorder(),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: _sending
                            ? null
                            : () {
                                HapticFeedback.lightImpact();
                                _sendReply(title);
                              },
                        icon: _sending
                            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                            : const Icon(Icons.send_rounded, size: 18),
                        label: const Text('Reply'),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
