import 'package:study_library/core/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:study_library/models/app_notification_model.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/features/requests/presentation/providers/request_providers.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/core/widgets/cozy_3d_icon_badge.dart';
import 'package:study_library/features/dashboard/presentation/widgets/in_app_alert_thread_sheet.dart';

class NotificationCenterSheet extends ConsumerStatefulWidget {
  final String libraryId;
  final String role; // 'admin' or 'student'
  final String? studentId;
  final int pendingRequestsCount;
  final int renewalsDueCount;

  const NotificationCenterSheet({
    super.key,
    required this.libraryId,
    required this.role,
    this.studentId,
    this.pendingRequestsCount = 0,
    this.renewalsDueCount = 0,
  });

  static void show(
    BuildContext context, {
    required String libraryId,
    required String role,
    String? studentId,
    int pendingRequestsCount = 0,
    int renewalsDueCount = 0,
  }) {
    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => NotificationCenterSheet(
        libraryId: libraryId,
        role: role,
        studentId: studentId,
        pendingRequestsCount: pendingRequestsCount,
        renewalsDueCount: renewalsDueCount,
      ),
    );
  }

  @override
  ConsumerState<NotificationCenterSheet> createState() => _NotificationCenterSheetState();
}

enum NotificationCategory { all, unread, receipts, passSeats, notices }

class _NotificationCenterSheetState extends ConsumerState<NotificationCenterSheet> {
  NotificationCategory _selectedCategory = NotificationCategory.all;
  final Set<String> _locallyReadIds = {};
  final Set<String> _locallyDismissedIds = {};

  bool _matchesCategory(AppNotificationModel notif, NotificationCategory category) {
    if (_locallyDismissedIds.contains(notif.id) || AppNotificationService.isLocallyDismissed(notif.id)) {
      return false;
    }
    final isRead = notif.read || _locallyReadIds.contains(notif.id) || AppNotificationService.isLocallyRead(notif.id);
    final type = notif.type.toLowerCase();
    switch (category) {
      case NotificationCategory.all:
        return true;
      case NotificationCategory.unread:
        return !isRead;
      case NotificationCategory.receipts:
        return type == 'payment' || type == 'receipt' || type == 'due_clearance';
      case NotificationCategory.passSeats:
        return type == 'admission' ||
            type == 'new_registration' ||
            type == 'seat' ||
            type == 'seat_change' ||
            type == 'expiry' ||
            type == 'expiry_check' ||
            type == 'due' ||
            type == 'renewal';
      case NotificationCategory.notices:
        return type == 'announcement' ||
            type == 'feedback' ||
            type == 'feedback_reply' ||
            type == 'profile_update_request' ||
            type == 'silent_alert' ||
            type == 'silent_alert_resolved' ||
            type == 'system_health' ||
            type == 'direct_message' ||
            type == 'digest' ||
            type == 'general';
    }
  }

  Widget _buildCategoryChip({
    required String label,
    required NotificationCategory category,
    required int count,
    bool isUnreadBadge = false,
  }) {
    final isSelected = _selectedCategory == category;
    final theme = Theme.of(context);

    return FilterChip(
      selected: isSelected,
      showCheckmark: false,
      avatar: isUnreadBadge && count > 0
          ? Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFF06B6D4),
                shape: BoxShape.circle,
              ),
            )
          : null,
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          if (count > 0) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected
                    ? theme.colorScheme.onPrimaryContainer.withValues(alpha: 0.15)
                    : theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isSelected
                      ? theme.colorScheme.onPrimaryContainer
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ],
      ),
      onSelected: (_) {
        HapticFeedback.selectionClick();
        setState(() => _selectedCategory = category);
      },
    );
  }

  @override
  void initState() {
    super.initState();
    if (widget.libraryId.isNotEmpty && widget.role == 'admin') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ref.read(systemAlertsProvider(widget.libraryId).notifier).syncCounts(
            currentPending: widget.pendingRequestsCount,
            currentRenewals: widget.renewalsDueCount,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final notifsAsync = widget.role == 'admin'
        ? ref.watch(adminNotificationsStreamProvider)
        : ref.watch(studentNotificationsStreamProvider(widget.studentId));

    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.82),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag Handle
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // Sheet Header (Overflow-safe 2-row layout for small screens)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 12, 4),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Cozy3DIconBadge(
                          icon: Icons.notifications_active_rounded,
                          color: theme.colorScheme.primary,
                          size: 40,
                          iconSize: 20,
                          floatIdle: true,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Notifications',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                widget.role == 'admin' ? 'Desk & Admission Alerts' : 'My Pass & Seat Alerts',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    tooltip: 'Close',
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
              child: SizedBox(
                width: double.infinity,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  alignment: WrapAlignment.end,
                  children: [
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      ),
                      onPressed: () async {
                        HapticFeedback.heavyImpact();
                        final allNotifs = notifsAsync.value ?? [];
                        final ids = allNotifs.map((n) => n.id).toList();
                        setState(() {
                          _locallyReadIds.addAll(ids);
                        });
                        await AppNotificationService.markAllAsRead(
                          libraryId: widget.libraryId,
                          targetRole: widget.role,
                          targetUserId: widget.studentId,
                          notificationIds: ids,
                        );
                        if (!mounted) return;
                        ref.invalidate(studentNotificationsStreamProvider(widget.studentId));
                        ref.invalidate(adminNotificationsStreamProvider);
                        if (widget.role == 'admin' && widget.libraryId.isNotEmpty) {
                          await ref.read(systemAlertsProvider(widget.libraryId).notifier).acknowledgeAll(
                            pendingCount: widget.pendingRequestsCount,
                            renewalsCount: widget.renewalsDueCount,
                          );
                        }
                        if (!mounted) return;
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('All notifications marked as read'),
                              duration: const Duration(seconds: 4),
                              behavior: SnackBarBehavior.floating,
                              action: SnackBarAction(
                                label: 'Clear All Read',
                                textColor: Colors.amberAccent,
                                onPressed: () async {
                                  if (mounted) {
                                    setState(() {
                                      _locallyDismissedIds.addAll(_locallyReadIds);
                                    });
                                  }
                                  await AppNotificationService.clearAllRead(
                                    libraryId: widget.libraryId,
                                    targetRole: widget.role,
                                    targetUserId: widget.studentId,
                                    readNotificationIds: _locallyReadIds.toList(),
                                  );
                                  if (!mounted) return;
                                  ref.invalidate(studentNotificationsStreamProvider(widget.studentId));
                                  ref.invalidate(adminNotificationsStreamProvider);
                                },
                              ),
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.done_all_rounded, size: 16),
                      label: const Text('Mark all read', style: TextStyle(fontSize: 12)),
                    ),
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      ),
                      onPressed: () async {
                        HapticFeedback.lightImpact();
                        final allNotifs = notifsAsync.value ?? [];
                        final readIds = allNotifs
                            .where((n) => n.read || _locallyReadIds.contains(n.id) || AppNotificationService.isLocallyRead(n.id))
                            .map((n) => n.id)
                            .toList();
                        setState(() {
                          _locallyDismissedIds.addAll(readIds);
                        });
                        await AppNotificationService.clearAllRead(
                          libraryId: widget.libraryId,
                          targetRole: widget.role,
                          targetUserId: widget.studentId,
                          readNotificationIds: readIds,
                        );
                        if (!mounted) return;
                        ref.invalidate(studentNotificationsStreamProvider(widget.studentId));
                        ref.invalidate(adminNotificationsStreamProvider);
                        if (widget.role == 'admin' && widget.libraryId.isNotEmpty) {
                          await ref.read(systemAlertsProvider(widget.libraryId).notifier).acknowledgeAll(
                            pendingCount: widget.pendingRequestsCount,
                            renewalsCount: widget.renewalsDueCount,
                          );
                        }
                        if (!mounted) return;
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Read notifications cleared!'),
                              duration: Duration(milliseconds: 1400),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.delete_sweep_rounded, size: 16),
                      label: const Text('Clear Read', style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),

            // Filter Tabs
            Builder(
              builder: (context) {
                final rawNotifs = AppNotificationService.deduplicate(notifsAsync.value ?? [], widget.libraryId);
                final allNotifs = rawNotifs
                    .where((n) => !_locallyDismissedIds.contains(n.id) && !AppNotificationService.isLocallyDismissed(n.id))
                    .map((n) => _locallyReadIds.contains(n.id) || AppNotificationService.isLocallyRead(n.id) ? n.copyWith(read: true) : n)
                    .toList();
                final alertsState = (widget.libraryId.isNotEmpty && widget.role == 'admin')
                    ? ref.watch(systemAlertsProvider(widget.libraryId))
                    : const SystemAlertsState();
                final unreadPending = (widget.pendingRequestsCount - alertsState.acknowledgedPendingCount).clamp(0, 999999);
                final unreadRenewals = (widget.renewalsDueCount - alertsState.acknowledgedRenewalsCount).clamp(0, 999999);

                final systemCardCount = widget.role == 'admin'
                    ? ((widget.pendingRequestsCount > 0 ? 1 : 0) + (widget.renewalsDueCount > 0 ? 1 : 0))
                    : 0;
                final unreadSystemCardCount = widget.role == 'admin'
                    ? ((unreadPending > 0 ? 1 : 0) + (unreadRenewals > 0 ? 1 : 0))
                    : 0;

                final unreadCount = allNotifs.where((n) => !n.read).length + unreadSystemCardCount;
                final receiptsCount = allNotifs.where((n) => _matchesCategory(n, NotificationCategory.receipts)).length;
                final passSeatsCount = allNotifs.where((n) => _matchesCategory(n, NotificationCategory.passSeats)).length +
                    systemCardCount;
                final noticesCount = allNotifs.where((n) => _matchesCategory(n, NotificationCategory.notices)).length;

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      _buildCategoryChip(
                        label: 'All Alerts',
                        category: NotificationCategory.all,
                        count: allNotifs.length + systemCardCount,
                      ),
                      const SizedBox(width: 8),
                      _buildCategoryChip(
                        label: 'Unread',
                        category: NotificationCategory.unread,
                        count: unreadCount,
                        isUnreadBadge: true,
                      ),
                      const SizedBox(width: 8),
                      _buildCategoryChip(
                        label: '🧾 Receipts',
                        category: NotificationCategory.receipts,
                        count: receiptsCount,
                      ),
                      const SizedBox(width: 8),
                      _buildCategoryChip(
                        label: '🪑 Pass & Desks',
                        category: NotificationCategory.passSeats,
                        count: passSeatsCount,
                      ),
                      const SizedBox(width: 8),
                      _buildCategoryChip(
                        label: '📢 Notices',
                        category: NotificationCategory.notices,
                        count: noticesCount,
                      ),
                    ],
                  ),
                );
              },
            ),

            // Notification Feed List
            Expanded(
              child: notifsAsync.when(
                data: (notifications) {
                  final alertsState = (widget.libraryId.isNotEmpty && widget.role == 'admin')
                      ? ref.watch(systemAlertsProvider(widget.libraryId))
                      : const SystemAlertsState();
                  final unreadPending = (widget.pendingRequestsCount - alertsState.acknowledgedPendingCount).clamp(0, 999999);
                  final unreadRenewals = (widget.renewalsDueCount - alertsState.acknowledgedRenewalsCount).clamp(0, 999999);

                  // Filter items based on selected category chip (deduplicated defensively)
                  final deduplicatedNotifs = AppNotificationService.deduplicate(notifications, widget.libraryId);
                  final items = deduplicatedNotifs.where((n) => _matchesCategory(n, _selectedCategory)).toList();

                  final showPending = widget.role == 'admin' &&
                      widget.pendingRequestsCount > 0 &&
                      (_selectedCategory == NotificationCategory.all ||
                          (_selectedCategory == NotificationCategory.unread && unreadPending > 0) ||
                          _selectedCategory == NotificationCategory.passSeats);

                  final showRenewals = widget.role == 'admin' &&
                      widget.renewalsDueCount > 0 &&
                      (_selectedCategory == NotificationCategory.all ||
                          (_selectedCategory == NotificationCategory.unread && unreadRenewals > 0) ||
                          _selectedCategory == NotificationCategory.passSeats);

                  if (items.isEmpty && !showPending && !showRenewals) {
                    final emptyTitle = switch (_selectedCategory) {
                      NotificationCategory.unread => 'No Unread Alerts',
                      NotificationCategory.receipts => 'No Receipts Yet',
                      NotificationCategory.passSeats => 'No Pass or Desk Alerts',
                      NotificationCategory.notices => 'No Notices or Feedback',
                      NotificationCategory.all => 'No Notifications Yet',
                    };
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.notifications_none_rounded, size: 56, color: theme.colorScheme.outline),
                            const SizedBox(height: 12),
                            Text(
                              emptyTitle,
                              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "You're all caught up with your study center updates.",
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    children: [
                      // Admin System Alerts (Pending Admissions & Expiries)
                      if (widget.role == 'admin') ...[
                        if (showPending)
                          _buildSystemAlertTile(
                            context: context,
                            theme: theme,
                            icon: Icons.pending_actions_rounded,
                            iconColor: Colors.red,
                            title: '${widget.pendingRequestsCount} Pending Action Request${widget.pendingRequestsCount == 1 ? "" : "s"}',
                            body: ref.watch(requestModuleCountsProvider).detailedSummary,
                            badgeText: unreadPending > 0
                                ? '${widget.pendingRequestsCount} New'
                                : '${widget.pendingRequestsCount} Pending • Read',
                            badgeColor: Colors.red,
                            isUnread: unreadPending > 0,
                            onMarkRead: unreadPending > 0
                                ? () {
                                    HapticFeedback.lightImpact();
                                    ref.read(systemAlertsProvider(widget.libraryId).notifier)
                                        .acknowledgePending(widget.pendingRequestsCount);
                                  }
                                : null,
                            onTap: () {
                              ref.read(systemAlertsProvider(widget.libraryId).notifier)
                                  .acknowledgePending(widget.pendingRequestsCount);
                              Navigator.pop(context);
                              context.push(Routes.adminRequests);
                            },
                          ),
                        if (showRenewals)
                          _buildSystemAlertTile(
                            context: context,
                            theme: theme,
                            icon: Icons.alarm_rounded,
                            iconColor: Colors.orange.shade800,
                            title: '${widget.renewalsDueCount} Membership${widget.renewalsDueCount > 1 ? "s" : ""} Expiring Soon',
                            body: 'Follow up with students to renew study plans and retain seats.',
                            badgeText: unreadRenewals > 0
                                ? '${widget.renewalsDueCount} Due'
                                : '${widget.renewalsDueCount} Due • Read',
                            badgeColor: Colors.orange.shade800,
                            isUnread: unreadRenewals > 0,
                            onMarkRead: unreadRenewals > 0
                                ? () {
                                    HapticFeedback.lightImpact();
                                    ref.read(systemAlertsProvider(widget.libraryId).notifier)
                                        .acknowledgeRenewals(widget.renewalsDueCount);
                                  }
                                : null,
                            onTap: () {
                              ref.read(systemAlertsProvider(widget.libraryId).notifier)
                                  .acknowledgeRenewals(widget.renewalsDueCount);
                              Navigator.pop(context);
                              context.go(Uri(path: Routes.adminStudents, queryParameters: {'filter': 'Due Soon'}).toString());
                            },
                          ),
                      ],

                      // Firestore Stream Items with Individual Unread Dots
                      ...items.map((notif) => _buildNotificationItem(context, theme, notif)),

                      if (items.any((n) => n.read || _locallyReadIds.contains(n.id) || AppNotificationService.isLocallyRead(n.id))) ...[
                        const SizedBox(height: 12),
                        Center(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              HapticFeedback.lightImpact();
                              final readIds = items
                                  .where((n) => n.read || _locallyReadIds.contains(n.id) || AppNotificationService.isLocallyRead(n.id))
                                  .map((n) => n.id)
                                  .toList();
                              setState(() {
                                _locallyDismissedIds.addAll(readIds);
                              });
                              await AppNotificationService.clearAllRead(
                                libraryId: widget.libraryId,
                                targetRole: widget.role,
                                targetUserId: widget.studentId,
                                readNotificationIds: readIds,
                              );
                              if (!mounted) return;
                              ref.invalidate(studentNotificationsStreamProvider(widget.studentId));
                              ref.invalidate(adminNotificationsStreamProvider);
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('All read notifications cleared! ✅'),
                                    duration: Duration(milliseconds: 1400),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            },
                            icon: const Icon(Icons.delete_sweep_rounded, size: 16),
                            label: const Text('Clear All Read Notifications', style: TextStyle(fontSize: 12)),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ],
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, _) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Text(
                      AppErrorFormatter.toUserFriendly(err, actionContext: 'announcement'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationItem(BuildContext context, ThemeData theme, AppNotificationModel notif) {
    final dateFormat = DateFormat('dd MMM • h:mm a');
    final (icon, iconColor) = _getTypeVisuals(notif.type);
    final isRead = notif.read || _locallyReadIds.contains(notif.id) || AppNotificationService.isLocallyRead(notif.id);

    return Dismissible(
      key: Key('notif_${notif.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: Colors.red.shade700,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_sweep_rounded, color: Colors.white, size: 20),
            SizedBox(width: 6),
            Text('Dismiss', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
      ),
      onDismissed: (_) async {
        HapticFeedback.mediumImpact();
        setState(() {
          _locallyDismissedIds.add(notif.id);
        });
        await AppNotificationService.deleteNotification(
          libraryId: widget.libraryId,
          notificationId: notif.id,
          targetUserId: widget.studentId,
        );
        if (!mounted) return;
        ref.invalidate(studentNotificationsStreamProvider(widget.studentId));
        ref.invalidate(adminNotificationsStreamProvider);
      },
      child: Opacity(
        opacity: isRead ? 0.72 : 1.0,
        child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: !isRead
              ? theme.colorScheme.primaryContainer.withValues(alpha: 0.22)
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: !isRead
                ? theme.colorScheme.primary.withValues(alpha: 0.35)
                : theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
            width: !isRead ? 1.5 : 1,
          ),
        ),
        child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          HapticFeedback.lightImpact();
          if (!isRead) {
            setState(() {
              _locallyReadIds.add(notif.id);
            });
            await AppNotificationService.markAsRead(
              libraryId: widget.libraryId,
              notificationId: notif.id,
              targetUserId: widget.studentId,
            );
            if (!mounted) return;
            ref.invalidate(studentNotificationsStreamProvider(widget.studentId));
            ref.invalidate(adminNotificationsStreamProvider);
          }
          if (notif.type == 'direct_message' ||
              (notif.type == 'direct_message_reply' && notif.metadata['alertId'] != null)) {
            if (context.mounted) {
              final alertId = notif.type == 'direct_message'
                  ? notif.id
                  : notif.metadata['alertId'].toString();
              await InAppAlertThreadSheet.show(
                context,
                libraryId: widget.libraryId,
                alertId: alertId,
                isAdmin: widget.role == 'admin',
                studentId: widget.studentId ?? notif.metadata['studentId']?.toString(),
                studentName: notif.metadata['studentName']?.toString(),
              );
            }
            return;
          }
          if (notif.actionRoute != null && notif.actionRoute!.isNotEmpty && context.mounted) {
            Navigator.pop(context);
            final targetRoute = notif.actionRoute == '/admin' ? '/admin/home' : notif.actionRoute!;
            context.push(targetRoute);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // INDIVIDUAL UNREAD INDICATOR DOT
              if (!isRead)
                Container(
                  margin: const EdgeInsets.only(top: 6, right: 8),
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF06B6D4), // Cyan unread dot
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x6606B6D4),
                        blurRadius: 6,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                )
              else
                const SizedBox(width: 4),

              // Category Icon
              Cozy3DIconBadge(
                icon: icon,
                color: iconColor,
                size: 38,
                iconSize: 19,
                borderRadius: BorderRadius.circular(11),
              ),
              const SizedBox(width: 12),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            notif.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: !isRead ? FontWeight.bold : FontWeight.w600,
                              color: !isRead ? theme.colorScheme.onSurface : theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Wrap(
                      spacing: 6,
                      runSpacing: 2,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (isRead)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              'READ',
                              style: TextStyle(
                                fontSize: 9,
                                color: theme.colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        Text(
                          dateFormat.format(notif.createdAt),
                          style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notif.body,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.35,
                      ),
                    ),
                    Builder(
                      builder: (ctx) {
                        final pill = _buildActionPill(context, theme, notif);
                        if (pill == null) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: pill,
                        );
                      },
                    ),
                  ],
                ),
              ),

              // Mark as read icon button
              if (!isRead)
                IconButton(
                  icon: const Icon(Icons.check_circle_outline_rounded, size: 18),
                  tooltip: 'Mark as read',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    setState(() {
                      _locallyReadIds.add(notif.id);
                    });
                    AppNotificationService.markAsRead(
                      libraryId: widget.libraryId,
                      notificationId: notif.id,
                      targetUserId: widget.studentId,
                    );
                    if (!mounted) return;
                    ref.invalidate(studentNotificationsStreamProvider(widget.studentId));
                    ref.invalidate(adminNotificationsStreamProvider);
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

  Widget? _buildActionPill(BuildContext context, ThemeData theme, AppNotificationModel notif) {
    String? label;
    IconData? icon;
    Color? color;
    String? defaultRoute;

    final type = notif.type.toLowerCase();
    final isAdmin = widget.role == 'admin';

    if (type == 'payment' || type == 'receipt') {
      label = isAdmin ? 'View Receipts' : 'View PDF Receipt';
      icon = Icons.receipt_long_rounded;
      color = const Color(0xFF10B981);
      defaultRoute = isAdmin ? Routes.adminReceipts : Routes.studentReceipts;
    } else if (type == 'due') {
      label = isAdmin ? 'Review Due Pass' : 'Clear Fee Due';
      icon = Icons.payments_outlined;
      color = const Color(0xFFF59E0B);
      defaultRoute = isAdmin ? Uri(path: Routes.adminStudents, queryParameters: {'filter': 'Due Soon'}).toString() : Routes.studentHome;
    } else if (type == 'expiry' || type == 'renewal') {
      label = isAdmin ? 'Review Due Pass' : '1-Tap Renew';
      icon = Icons.autorenew_rounded;
      color = const Color(0xFFF59E0B);
      defaultRoute = isAdmin ? Uri(path: Routes.adminStudents, queryParameters: {'filter': 'Due Soon'}).toString() : Routes.studentRenew;
    } else if (type == 'admission' || type == 'new_registration') {
      label = isAdmin ? 'Review Request' : 'View ID Pass';
      icon = isAdmin ? Icons.assignment_ind_rounded : Icons.badge_rounded;
      color = const Color(0xFF3B82F6);
      defaultRoute = isAdmin ? Routes.adminRequests : Routes.studentIdCard;
    } else if (type == 'seat' || type == 'seat_change') {
      label = isAdmin ? 'Inspect Seats' : 'View My Desk';
      icon = Icons.event_seat_rounded;
      color = const Color(0xFF8B5CF6);
      defaultRoute = isAdmin ? Routes.adminSeats : Routes.studentHome;
    } else if (type == 'announcement') {
      label = isAdmin ? 'Manage Notices' : 'Read Notice';
      icon = Icons.campaign_rounded;
      color = const Color(0xFF6366F1);
      defaultRoute = isAdmin ? Routes.adminAnnouncements : Routes.studentHome;
    } else if (type == 'feedback' || type == 'feedback_reply') {
      label = isAdmin ? 'Open Feedback' : 'View Replies';
      icon = Icons.question_answer_rounded;
      color = const Color(0xFF14B8A6);
      defaultRoute = isAdmin ? Routes.adminFeedback : Routes.studentFeedback;
    } else if (type == 'profile_update_request') {
      label = isAdmin ? 'Review Updates' : 'View My Profile';
      icon = Icons.manage_accounts_rounded;
      color = const Color(0xFF06B6D4);
      defaultRoute = isAdmin ? Routes.adminRequests : Routes.studentProfile;
    }

    if (label == null || color == null) return null;

    final metaReqId = (notif.metadata['requestId'] ?? '').toString().trim();
    final isRequestAlert = isAdmin &&
        metaReqId.isNotEmpty &&
        (type == 'admission' || type == 'new_registration' || type == 'profile_update_request');
    final rawRoute = notif.actionRoute?.trim() ?? '';
    final targetRoute = isRequestAlert && (rawRoute.isEmpty || rawRoute == Routes.adminRequests)
        ? '${Routes.adminRequests}/$metaReqId'
        : (rawRoute.isNotEmpty ? rawRoute : defaultRoute);

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () async {
        HapticFeedback.lightImpact();
        final isRead = notif.read || _locallyReadIds.contains(notif.id) || AppNotificationService.isLocallyRead(notif.id);
        if (!isRead) {
          setState(() {
            _locallyReadIds.add(notif.id);
          });
          await AppNotificationService.markAsRead(
            libraryId: widget.libraryId,
            notificationId: notif.id,
            targetUserId: widget.studentId,
          );
          if (!mounted) return;
          ref.invalidate(studentNotificationsStreamProvider(widget.studentId));
          ref.invalidate(adminNotificationsStreamProvider);
        }
        if (context.mounted) {
          Navigator.of(context).pop();
          if (targetRoute != null && targetRoute.isNotEmpty) {
            context.push(targetRoute);
          }
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.35), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(width: 3),
            Icon(Icons.arrow_forward_ios_rounded, size: 9, color: color),
          ],
        ),
      ),
    );
  }

  Widget _buildSystemAlertTile({
    required BuildContext context,
    required ThemeData theme,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String body,
    required String badgeText,
    required Color badgeColor,
    required VoidCallback onTap,
    bool isUnread = true,
    VoidCallback? onMarkRead,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isUnread
            ? badgeColor.withValues(alpha: 0.08)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isUnread
              ? badgeColor.withValues(alpha: 0.3)
              : theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // UNREAD DOT (Only if unread)
              if (isUnread)
                Container(
                  margin: const EdgeInsets.only(top: 14, right: 8),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: badgeColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: badgeColor.withValues(alpha: 0.4),
                        blurRadius: 4,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                )
              else
                const SizedBox(width: 4),
              CircleAvatar(
                radius: 18,
                backgroundColor: isUnread
                    ? iconColor.withValues(alpha: 0.15)
                    : theme.colorScheme.surfaceContainerHighest,
                child: Icon(
                  icon,
                  color: isUnread ? iconColor : theme.colorScheme.onSurfaceVariant,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: isUnread ? FontWeight.bold : FontWeight.w600,
                        fontSize: 13,
                        color: isUnread ? theme.colorScheme.onSurface : theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      body,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: isUnread ? badgeColor : theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            badgeText,
                            style: TextStyle(
                              color: isUnread ? Colors.white : theme.colorScheme.onSurfaceVariant,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (isUnread && onMarkRead != null) ...[
                const SizedBox(width: 4),
                IconButton(
                  icon: const Icon(Icons.check_circle_outline_rounded, size: 20),
                  tooltip: 'Mark as read',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: onMarkRead,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  (IconData, Color) _getTypeVisuals(String type) {
    return switch (type.toLowerCase()) {
      'payment' || 'receipt' => (Icons.receipt_long_rounded, const Color(0xFF10B981)),
      'admission' || 'new_registration' => (Icons.school_rounded, const Color(0xFF3B82F6)),
      'seat' || 'seat_change' => (Icons.event_seat_rounded, const Color(0xFF8B5CF6)),
      'expiry' || 'due' || 'renewal' => (Icons.alarm_rounded, const Color(0xFFF59E0B)),
      'announcement' => (Icons.campaign_rounded, const Color(0xFF6366F1)),
      'feedback' || 'feedback_reply' => (Icons.feedback_rounded, const Color(0xFF14B8A6)),
      'profile_update_request' => (Icons.manage_accounts_rounded, const Color(0xFF06B6D4)),
      _ => (Icons.notifications_rounded, const Color(0xFF64748B)),
    };
  }
}
