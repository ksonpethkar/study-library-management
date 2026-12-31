import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:study_library/core/utils/error_formatter.dart';

/// Lightweight item model for [BulkRenewalBatchSheet].
class BulkRenewalItem {
  final String id;
  final String studentName;
  final double amount;
  final String referenceNumber;
  final String utrSource;
  final String status;

  const BulkRenewalItem({
    required this.id,
    required this.studentName,
    required this.amount,
    this.referenceNumber = '',
    this.utrSource = '',
    this.status = 'pending',
  });
}

/// Lightweight Bulk Renewal Batch Mode sheet for busy 1st-of-the-month days.
/// Operates strictly on already-loaded renewal requests (0 extra read cost to open).
class BulkRenewalBatchSheet extends StatefulWidget {
  final String libraryId;
  final List<BulkRenewalItem> items;
  final VoidCallback? onCompleted;

  const BulkRenewalBatchSheet({
    super.key,
    required this.libraryId,
    required this.items,
    this.onCompleted,
  });

  static Future<void> show(
    BuildContext context, {
    required String libraryId,
    required List<BulkRenewalItem> items,
    VoidCallback? onCompleted,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 540,
          maxHeight: MediaQuery.of(context).size.height * 0.82,
        ),
        child: BulkRenewalBatchSheet(
          libraryId: libraryId,
          items: items,
          onCompleted: onCompleted,
        ),
      ),
    );
  }

  @override
  State<BulkRenewalBatchSheet> createState() => _BulkRenewalBatchSheetState();
}

class _BulkRenewalBatchSheetState extends State<BulkRenewalBatchSheet> {
  final Set<String> _selectedIds = {};
  bool _isProcessing = false;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    for (final item in widget.items) {
      final st = item.status.toLowerCase();
      if (st == 'pending' || st == 'payment_pending') {
        _selectedIds.add(item.id);
      }
    }
  }

  Future<void> _moveSelectedToPaymentPending() async {
    if (_selectedIds.isEmpty || _isProcessing) return;
    setState(() {
      _isProcessing = true;
      _statusMessage = null;
    });
    try {
      final batch = FirebaseFirestore.instance.batch();
      final col = FirebaseFirestore.instance
          .collection('libraries')
          .doc(widget.libraryId)
          .collection('requests');
      int count = 0;
      for (final id in _selectedIds) {
        batch.update(col.doc(id), {
          'status': 'payment_pending',
          'updatedAt': FieldValue.serverTimestamp(),
        });
        count++;
      }
      await batch.commit();
      if (mounted) {
        Navigator.pop(context);
        widget.onCompleted?.call();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Marked $count renewal request(s) as payment_pending for verification.'),
            backgroundColor: const Color(0xFF059669),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = AppErrorFormatter.toUserFriendly(e, actionContext: 'request');
        });
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 16 + bottomPad),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: theme.colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Row(
            children: [
              Icon(Icons.playlist_add_check_rounded, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Bulk Renewal Batch Mode',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              TextButton(
                onPressed: _isProcessing
                    ? null
                    : () {
                        setState(() {
                          if (_selectedIds.length == widget.items.length) {
                            _selectedIds.clear();
                          } else {
                            _selectedIds
                              ..clear()
                              ..addAll(widget.items.map((d) => d.id));
                          }
                        });
                      },
                child: Text(
                  _selectedIds.length == widget.items.length ? 'Clear All' : 'Select All',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
          Text(
            'Batch-stage multiple renewal requests into payment_pending so you can verify UTRs and record receipts safely without prematurely activating unpaid plans.',
            style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 10),
          Flexible(
            child: widget.items.isEmpty
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: Text('No pending renewal requests right now.')),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    itemCount: widget.items.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (ctx, idx) {
                      final item = widget.items[idx];
                      final isSelected = _selectedIds.contains(item.id);
                      final srcTag = item.utrSource == 'upi_intent'
                          ? ' (Auto UPI)'
                          : (item.utrSource == 'clipboard' ? ' (Clipboard)' : '');

                      return CheckboxListTile(
                        value: isSelected,
                        dense: true,
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          '${item.studentName} • ₹${item.amount.toStringAsFixed(0)}',
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          item.referenceNumber.isNotEmpty
                              ? 'Ref: ${item.referenceNumber}$srcTag'
                              : 'Pay at Desk',
                          style: TextStyle(fontSize: 11.5, color: theme.colorScheme.onSurfaceVariant),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onChanged: _isProcessing
                            ? null
                            : (checked) {
                                setState(() {
                                  if (checked == true) {
                                    _selectedIds.add(item.id);
                                  } else {
                                    _selectedIds.remove(item.id);
                                  }
                                });
                              },
                      );
                    },
                  ),
          ),
          if (_statusMessage != null) ...[
            const SizedBox(height: 8),
            Text(
              _statusMessage!,
              style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: (_selectedIds.isEmpty || _isProcessing)
                ? null
                : _moveSelectedToPaymentPending,
            icon: _isProcessing
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.task_alt_rounded, size: 18),
            label: Text('Stage ${_selectedIds.length} Renewal(s) for Payment'),
          ),
        ],
      ),
    );
  }
}
