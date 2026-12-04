import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/widgets/empty_state_widget.dart';
import 'package:study_library/models/announcement_model.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/features/recycle_bin/data/repositories/recycle_bin_repository.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/l10n/app_localizations.dart';

export 'package:study_library/features/announcements/presentation/providers/announcements_provider.dart';
import 'package:study_library/features/announcements/presentation/providers/announcements_provider.dart';

class AnnouncementListScreen extends ConsumerStatefulWidget {
  const AnnouncementListScreen({super.key});

  @override
  ConsumerState<AnnouncementListScreen> createState() => _AnnouncementListScreenState();
}

class _AnnouncementListScreenState extends ConsumerState<AnnouncementListScreen> {
  String _selectedFilter = 'Active';

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return DateFormat('MMM d, yyyy • h:mm a').format(date);
  }

  Widget _buildPriorityBadge(BuildContext context, AnnouncementPriority priority) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: priority.containerColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            priority.icon,
            size: 13,
            color: priority.onContainerColor,
          ),
          const SizedBox(width: 4),
          Text(
            priority.label,
            style: TextStyle(
              color: priority.onContainerColor,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeBadge(BuildContext context, AnnouncementType type) {
    final theme = Theme.of(context);
    final isBroadcast = type == AnnouncementType.broadcast;
    final bgColor = isBroadcast
        ? theme.colorScheme.primaryContainer
        : theme.colorScheme.tertiaryContainer;
    final textColor = isBroadcast
        ? theme.colorScheme.onPrimaryContainer
        : theme.colorScheme.onTertiaryContainer;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isBroadcast ? Icons.campaign : Icons.view_carousel,
            size: 14,
            color: textColor,
          ),
          const SizedBox(width: 4),
          Text(
            isBroadcast ? 'Broadcast' : 'Banner',
            style: theme.textTheme.labelSmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final libraryId = ref.watch(currentLibraryIdProvider);
    final theme = Theme.of(context);

    void handleBack() {
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(Routes.adminHome);
      }
    }

    if (libraryId == null || libraryId.isEmpty) {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          handleBack();
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Back',
              onPressed: handleBack,
            ),
            title: Text(AppLocalizations.of(context)?.announcementsTitle ?? 'Announcements'),
          ),
          body: const Center(child: CircularProgressIndicator()),
        ),
      );
    }

    final announcementsAsync = ref.watch(announcementsStreamProvider);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        handleBack();
      },
      child: Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () => context.canPop() ? context.pop() : context.go(Routes.adminHome),
        ),
        title: Text(AppLocalizations.of(context)?.announcementsTitle ?? 'Announcements'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final f in ['Active', 'Urgent', 'All', 'Expired']) ...[
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(f),
                        selected: _selectedFilter == f,
                        onSelected: (val) {
                          if (val) setState(() => _selectedFilter = f);
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Expanded(
            child: announcementsAsync.when(
              data: (announcements) {
                if (announcements.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.campaign_outlined,
                    title: AppLocalizations.of(context)?.noAnnouncementsYet ?? 'No announcements yet',
                    message:
                        'Keep your students informed by posting library announcements and banners.',
                    actionLabel: 'Add Announcement',
                    onAction: () => _showAnnouncementDialog(
                      context,
                      libraryId: libraryId,
                    ),
                  );
                }

                final filtered = announcements.where((a) {
                  if (_selectedFilter == 'Active') return a.isActive && !a.isExpired;
                  if (_selectedFilter == 'Urgent') return a.priority == AnnouncementPriority.urgent;
                  if (_selectedFilter == 'Expired') return a.isExpired || !a.isActive;
                  return true; // 'All'
                }).toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.filter_list_off_rounded, size: 48, color: theme.colorScheme.outline),
                          const SizedBox(height: 12),
                          Text(
                            'No $_selectedFilter announcements found',
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () => setState(() => _selectedFilter = 'All'),
                            child: const Text('Show all announcements'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(announcementsStreamProvider);
                    await Future.delayed(const Duration(milliseconds: 500));
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final announcement = filtered[index];

              return Dismissible(
                key: ValueKey(announcement.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.delete_outline,
                        color: theme.colorScheme.onErrorContainer,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Delete',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.onErrorContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                confirmDismiss: (direction) async {
                  final confirmed = await showDialog<bool>(
                    context: context,
                    builder: (dialogCtx) => AlertDialog(
                      title: const Text('Delete Announcement'),
                      content: Text(
                        'Are you sure you want to delete "${announcement.title}"? This action cannot be undone.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(dialogCtx).pop(false),
                          child: const Text('Cancel'),
                        ),
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: theme.colorScheme.error,
                            foregroundColor: theme.colorScheme.onError,
                          ),
                          onPressed: () => Navigator.of(dialogCtx).pop(true),
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  );

                  if (confirmed == true) {
                    try {
                      // Move to Recycle Bin for 30-day recovery
                      await RecycleBinRepository().moveToRecycleBin(
                        libraryId,
                        'announcement',
                        {
                          ...announcement.toJson(),
                          'id': announcement.id,
                          'name': announcement.title,
                          'displayName': announcement.title,
                        },
                      );

                      await FirebaseFirestore.instance
                          .collection('libraries')
                          .doc(libraryId)
                          .collection('announcements')
                          .doc(announcement.id)
                          .delete();

                      AuditLogger().log(
                        action: AuditAction.deleted,
                        entityType: AuditEntity.announcement,
                        libraryId: libraryId,
                        entityId: announcement.id,
                        details: {'title': announcement.title, 'movedToRecycleBin': true},
                      ).ignore();

                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('Announcement moved to Recycle Bin (30-day recovery)'),
                            action: SnackBarAction(
                              label: 'Undo',
                              onPressed: () async {
                                await RecycleBinRepository().restoreFromRecycleBin(libraryId, announcement.id);
                              },
                            ),
                          ),
                        );
                      }
                      return true;
                    } catch (e) {
                      if (context.mounted) {
                        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'announcement');
                      }
                      return false;
                    }
                  }
                  return false;
                },
                child: Card(
                  elevation: 0,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: theme.colorScheme.outlineVariant.withValues(alpha: 0.7),
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _showAnnouncementDialog(
                      context,
                      libraryId: libraryId,
                      announcement: announcement,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              _buildPriorityBadge(context, announcement.priority),
                              const SizedBox(width: 6),
                              _buildTypeBadge(context, announcement.type),
                              if (announcement.isExpired) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.red.shade100,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text('EXPIRED', style: TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold)),
                                ),
                              ],
                              const Spacer(),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    announcement.isActive
                                        ? 'Active'
                                        : 'Inactive',
                                    style: theme.textTheme.labelMedium?.copyWith(
                                      color: announcement.isActive
                                          ? theme.colorScheme.primary
                                          : theme.colorScheme.outline,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Switch.adaptive(
                                    value: announcement.isActive,
                                    onChanged: (val) async {
                                      try {
                                        await FirebaseFirestore.instance
                                            .collection('libraries')
                                            .doc(libraryId)
                                            .collection('announcements')
                                            .doc(announcement.id)
                                            .update({'isActive': val});
                                      } catch (e) {
                                        if (context.mounted) {
                                          AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'announcement');
                                        }
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            announcement.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            announcement.message,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          if (announcement.createdAt != null) ...[
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Icon(
                                  Icons.access_time_outlined,
                                  size: 14,
                                  color: theme.colorScheme.outline,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _formatDate(announcement.createdAt),
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.outline,
                                  ),
                                ),
                              ],
                            ),
                            // L7: Show read receipt count for admin
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(
                                  Icons.done_all_rounded,
                                  size: 14,
                                  color: announcement.readBy.isNotEmpty
                                      ? theme.colorScheme.primary
                                      : theme.colorScheme.outline,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  announcement.readBy.isEmpty
                                      ? 'Not read by anyone yet'
                                      : '${announcement.readBy.length} student${announcement.readBy.length == 1 ? '' : 's'} read this',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: announcement.readBy.isNotEmpty
                                        ? theme.colorScheme.primary
                                        : theme.colorScheme.outline,
                                    fontWeight: announcement.readBy.isNotEmpty
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                  ),
                                ),
                                if (announcement.isPinned) ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                                    decoration: BoxDecoration(
                                      color: Colors.amber.withValues(alpha: 0.16),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      'Pinned • ${announcement.acknowledgedBy.length} ack',
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.amber.shade900,
                                      ),
                                    ),
                                  ),
                                ],
                                if (announcement.expiresAt != null) ...[
                                  const Spacer(),
                                  Icon(
                                    Icons.timer_outlined,
                                    size: 14,
                                    color: announcement.isExpired ? Colors.red : theme.colorScheme.outline,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    announcement.isExpired
                                        ? 'Expired'
                                        : 'Expires: ${DateFormat("MMM d, yyyy").format(announcement.expiresAt!)}',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: announcement.isExpired ? Colors.red : theme.colorScheme.outline,
                                      fontWeight: announcement.isExpired ? FontWeight.bold : FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 48,
                  color: theme.colorScheme.error,
                ),
                const SizedBox(height: 16),
                Text(
                  'Failed to load announcements: $error',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAnnouncementDialog(
          context,
          libraryId: libraryId,
        ),
        child: const Icon(Icons.add),
      ),
    ),
  );
}
}

/// Function to show add/edit announcement dialog.
Future<void> _showAnnouncementDialog(
  BuildContext context, {
  required String libraryId,
  AnnouncementModel? announcement,
}) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => _AnnouncementFormDialog(
      libraryId: libraryId,
      announcement: announcement,
    ),
  );
}

/// Public alias for external callers if needed.
Future<void> showAnnouncementDialog(
  BuildContext context, {
  required String libraryId,
  AnnouncementModel? announcement,
}) =>
    _showAnnouncementDialog(
      context,
      libraryId: libraryId,
      announcement: announcement,
    );

class _AnnouncementFormDialog extends StatefulWidget {
  final String libraryId;
  final AnnouncementModel? announcement;

  const _AnnouncementFormDialog({
    required this.libraryId,
    this.announcement,
  });

  @override
  State<_AnnouncementFormDialog> createState() =>
      _AnnouncementFormDialogState();
}

class _AnnouncementFormDialogState extends State<_AnnouncementFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _messageController;
  late AnnouncementType _selectedType;
  late AnnouncementPriority _selectedPriority;
  DateTime? _expiresAt;
  late bool _isActive;
  late bool _isPinned;
  bool _isSaving = false;

  bool get _isEditing => widget.announcement != null;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.announcement?.title ?? '');
    _messageController =
        TextEditingController(text: widget.announcement?.message ?? '');
    _selectedType = widget.announcement?.type ?? AnnouncementType.broadcast;
    _selectedPriority = widget.announcement?.priority ?? AnnouncementPriority.general;
    _expiresAt = widget.announcement?.expiresAt;
    _isActive = widget.announcement?.isActive ?? true;
    _isPinned = widget.announcement?.isPinned ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final ref = FirebaseFirestore.instance
          .collection('libraries')
          .doc(widget.libraryId)
          .collection('announcements');

      if (_isEditing) {
        final data = {
          'title': _titleController.text.trim(),
          'message': _messageController.text.trim(),
          'type': _selectedType.name,
          'priority': _selectedPriority.name,
          'isActive': _isActive,
          'isPinned': _isPinned,
          'expiresAt': _expiresAt?.toIso8601String(),
        };
        await ref.doc(widget.announcement!.id).update(data);
      } else {
        final docRef = ref.doc();
        final newAnnouncement = AnnouncementModel(
          id: docRef.id,
          libraryId: widget.libraryId,
          title: _titleController.text.trim(),
          message: _messageController.text.trim(),
          type: _selectedType,
          priority: _selectedPriority,
          isActive: _isActive,
          isPinned: _isPinned,
          createdAt: DateTime.now(),
          expiresAt: _expiresAt,
        );
        await docRef.set(newAnnouncement.toJson());

        AuditLogger().log(
          action: AuditAction.created,
          entityType: AuditEntity.announcement,
          libraryId: widget.libraryId,
          entityId: docRef.id,
          details: {
            'title': _titleController.text.trim(),
            'type': _selectedType.name,
            'priority': _selectedPriority.name,
          },
        ).ignore();

        // Broadcast in-app notification to all members with student route
        if (_isActive) {
          try {
            final prefix = _selectedPriority == AnnouncementPriority.urgent
                ? '🚨 [URGENT] '
                : (_selectedPriority == AnnouncementPriority.holiday
                    ? '🎉 [HOLIDAY] '
                    : (_selectedPriority == AnnouncementPriority.maintenance ? '🛠️ ' : '📢 '));

            final initiatorUid = FirebaseAuth.instance.currentUser?.uid;
            await AppNotificationService.sendNotification(
              libraryId: widget.libraryId,
              title: '$prefix${_titleController.text.trim()}',
              body: _messageController.text.trim(),
              type: 'announcement',
              targetRole: 'student',
              actionRoute: '/student/announcements',
              metadata: {
                'announcementId': docRef.id,
                'priority': _selectedPriority.name,
                'initiatedBy': ?initiatorUid,
              },
            );

            await FirebaseFirestore.instance
                .collection('libraries')
                .doc(widget.libraryId)
                .collection('push_queue')
                .add({
              'title': '$prefix${_titleController.text.trim()}',
              'body': _messageController.text.trim(),
              'type': 'announcement',
              'priority': _selectedPriority.name,
              'topic': 'student-${widget.libraryId}', // Student-only FCM topic (never notifies Admin)
              'libraryId': widget.libraryId,
              'createdAt': FieldValue.serverTimestamp(),
              'processed': false,
            });
          } catch (_) { /* intentionally silent */ }
        }
      }

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isEditing ? 'Announcement updated' : 'Announcement created',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'announcement');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: Text(_isEditing ? 'Edit Announcement' : 'New Announcement'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _titleController,
                  enabled: !_isSaving,
                  decoration: const InputDecoration(
                    labelText: 'Title *',
                    hintText: 'e.g., Extended Library Hours',
                    border: OutlineInputBorder(),
                  ),
                  textCapitalization: TextCapitalization.sentences,
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _messageController,
                  enabled: !_isSaving,
                  decoration: const InputDecoration(
                    labelText: 'Message *',
                    hintText: 'Enter announcement details...',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                  minLines: 3,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'Please enter a message';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<AnnouncementPriority>(
                  initialValue: _selectedPriority,
                  decoration: const InputDecoration(
                    labelText: 'Priority / Category *',
                    border: OutlineInputBorder(),
                  ),
                  items: AnnouncementPriority.values.map((p) {
                    return DropdownMenuItem(
                      value: p,
                      child: Row(
                        children: [
                          Icon(p.icon, size: 18, color: p.color),
                          const SizedBox(width: 8),
                          Text(p.label, style: TextStyle(fontWeight: FontWeight.w600, color: p.color)),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: _isSaving
                      ? null
                      : (val) {
                          if (val != null) {
                            setState(() => _selectedPriority = val);
                          }
                        },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<AnnouncementType>(
                  initialValue: _selectedType,
                  decoration: const InputDecoration(
                    labelText: 'Format',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: AnnouncementType.broadcast,
                      child: Text('Broadcast Notice'),
                    ),
                    DropdownMenuItem(
                      value: AnnouncementType.banner,
                      child: Text('Dashboard Banner'),
                    ),
                  ],
                  onChanged: _isSaving
                      ? null
                      : (val) {
                          if (val != null) {
                            setState(() => _selectedType = val);
                          }
                        },
                ),
                const SizedBox(height: 16),
                // Expiration Date Picker
                InkWell(
                  onTap: _isSaving
                      ? null
                      : () async {
                          final pickedDate = await showDatePicker(
                            context: context,
                            initialDate: _expiresAt ?? DateTime.now().add(const Duration(days: 7)),
                            firstDate: DateTime.now().subtract(const Duration(days: 1)),
                            lastDate: DateTime.now().add(const Duration(days: 365)),
                          );
                          if (!context.mounted || pickedDate == null) return;
                          final pickedTime = await showTimePicker(
                            context: context,
                            initialTime: _expiresAt != null
                                ? TimeOfDay.fromDateTime(_expiresAt!)
                                : const TimeOfDay(hour: 23, minute: 59),
                          );
                          if (!context.mounted) return;
                          final time = pickedTime ?? const TimeOfDay(hour: 23, minute: 59);
                          setState(() {
                            _expiresAt = DateTime(
                              pickedDate.year,
                              pickedDate.month,
                              pickedDate.day,
                              time.hour,
                              time.minute,
                            );
                          });
                        },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.5)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.event_busy_rounded, color: theme.colorScheme.primary, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Expiry Date (Optional)',
                                style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                              ),
                              Text(
                                _expiresAt == null
                                    ? 'Never expires (Permanent)'
                                    : DateFormat('EEE, MMM d, yyyy • h:mm a').format(_expiresAt!),
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: _expiresAt != null ? FontWeight.w600 : FontWeight.normal,
                                  color: _expiresAt != null ? theme.colorScheme.primary : theme.colorScheme.outline,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (_expiresAt != null)
                          IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18),
                            tooltip: 'Clear expiry',
                            onPressed: () => setState(() => _expiresAt = null),
                          )
                        else
                          Icon(Icons.edit_calendar_rounded, size: 18, color: theme.colorScheme.outline),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Active'),
                  subtitle: Text(
                    _isActive
                        ? 'Visible to students'
                        : 'Hidden from students',
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  value: _isActive,
                  onChanged: _isSaving
                      ? null
                      : (val) => setState(() => _isActive = val),
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Pin to Student Home'),
                  subtitle: Text(
                    _isPinned
                        ? 'Stays pinned on Student Home until student taps "Got it ✓"'
                        : 'Shown only in Notice Board & toast',
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  value: _isPinned,
                  onChanged: _isSaving
                      ? null
                      : (val) => setState(() => _isPinned = val),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _save,
          child: _isSaving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Save'),
        ),
      ],
    );
  }
}
