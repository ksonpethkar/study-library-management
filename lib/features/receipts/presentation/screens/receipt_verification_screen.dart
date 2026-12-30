import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/models/receipt_model.dart';

/// Public / staff-assisted verification screen opened when scanning a PDF receipt QR code.
class ReceiptVerificationScreen extends ConsumerStatefulWidget {
  final String? receiptNumber;
  final String? receiptId;
  final String? libraryId;
  final String? amount;
  final String? date;
  final String? status;

  const ReceiptVerificationScreen({
    super.key,
    this.receiptNumber,
    this.receiptId,
    this.libraryId,
    this.amount,
    this.date,
    this.status,
  });

  @override
  ConsumerState<ReceiptVerificationScreen> createState() =>
      _ReceiptVerificationScreenState();
}

class _ReceiptVerificationScreenState
    extends ConsumerState<ReceiptVerificationScreen> {
  final TextEditingController _lookupController = TextEditingController();
  bool _isLoading = false;
  ReceiptModel? _verifiedReceipt;
  String? _lookupError;
  bool _permissionRestricted = false;

  @override
  void initState() {
    super.initState();
    _lookupController.text = widget.receiptNumber ?? '';
    WidgetsBinding.instance.addPostFrameCallback((_) => _verifyReceipt());
  }

  @override
  void dispose() {
    _lookupController.dispose();
    super.dispose();
  }

  Future<void> _verifyReceipt({String? overrideReceiptNumber}) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      setState(() {
        _isLoading = false;
        _permissionRestricted = true;
      });
      return;
    }

    final effectiveLibId =
        (widget.libraryId != null && widget.libraryId!.isNotEmpty && widget.libraryId != 'lib_default')
            ? widget.libraryId!
            : (ref.read(currentLibraryIdProvider) ?? '');
    final recNum = (overrideReceiptNumber ?? _lookupController.text).trim();
    final recId = widget.receiptId?.trim() ?? '';

    if (effectiveLibId.isEmpty || (recId.isEmpty && recNum.isEmpty)) {
      return;
    }

    setState(() {
      _isLoading = true;
      _lookupError = null;
      _permissionRestricted = false;
    });

    try {
      ReceiptModel? found;
      final receiptsCol = FirebaseFirestore.instance
          .collection('libraries')
          .doc(effectiveLibId)
          .collection('receipts');

      if (overrideReceiptNumber == null &&
          recId.isNotEmpty &&
          !recId.startsWith('rec_')) {
        final doc = await receiptsCol.doc(recId).get();
        if (doc.exists && doc.data() != null) {
          found = ReceiptModel.fromJson({...doc.data()!, 'id': doc.id});
        }
      }

      if (found == null && recNum.isNotEmpty) {
        final snap = await receiptsCol
            .where('receiptNumber', isEqualTo: recNum)
            .limit(1)
            .get();
        if (snap.docs.isNotEmpty) {
          final doc = snap.docs.first;
          found = ReceiptModel.fromJson({...doc.data(), 'id': doc.id});
        }
      }

      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _verifiedReceipt = found;
        _lookupError = found == null
            ? 'No matching receipt found on the Cloud Ledger for "$recNum".'
            : null;
      });
    } on FirebaseException catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        if (e.code == 'permission-denied') {
          _permissionRestricted = true;
        } else {
          _lookupError = e.message ?? 'Failed to verify receipt.';
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _lookupError = 'Unable to verify receipt: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSignedIn = FirebaseAuth.instance.currentUser != null;
    final qrStatus = (widget.status ?? '').toLowerCase();
    final isQrVoided = qrStatus == 'voided' || qrStatus == 'cancelled';

    return PopScope(
      canPop: context.canPop(),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          context.go(FirebaseAuth.instance.currentUser == null ? Routes.login : Routes.adminHome);
        }
      },
      child: Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)?.receiptVerificationTitle ?? 'Receipt Verification'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              final role = ref.read(userRoleProvider);
              if (!isSignedIn) {
                context.go(Routes.login);
              } else if (role == AppUserRole.student) {
                context.go(Routes.studentHome);
              } else {
                context.go(Routes.adminHome);
              }
            }
          },
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_isLoading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_verifiedReceipt != null)
                  _buildVerifiedCard(theme, _verifiedReceipt!)
                else ...[
                  if (_lookupError != null)
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.errorContainer,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline_rounded,
                              color: theme.colorScheme.onErrorContainer),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _lookupError!,
                              style: TextStyle(
                                color: theme.colorScheme.onErrorContainer,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if ((widget.receiptNumber ?? '').isNotEmpty)
                    _buildQrSummaryCard(theme, isQrVoided),
                ],
                const SizedBox(height: 16),
                if (isSignedIn) ...[
                  TextField(
                    controller: _lookupController,
                    decoration: InputDecoration(
                      labelText: 'Receipt Number',
                      hintText: 'e.g. REC-2026-0042',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.verified_outlined),
                        tooltip: 'Verify on Cloud Ledger',
                        onPressed: () => _verifyReceipt(
                          overrideReceiptNumber: _lookupController.text,
                        ),
                      ),
                    ),
                    onSubmitted: (v) => _verifyReceipt(overrideReceiptNumber: v),
                  ),
                  const SizedBox(height: 10),
                  FilledButton.icon(
                    onPressed: () => _verifyReceipt(
                      overrideReceiptNumber: _lookupController.text,
                    ),
                    icon: const Icon(Icons.search_rounded),
                    label: const Text('Verify on Cloud Ledger'),
                  ),
                ] else if (_permissionRestricted || !isSignedIn) ...[
                  OutlinedButton.icon(
                    onPressed: () => context.go(Routes.login),
                    icon: const Icon(Icons.login_rounded),
                    label: const Text('Sign In to Live-Verify on Cloud Ledger'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }

  Widget _buildVerifiedCard(ThemeData theme, ReceiptModel receipt) {
    final isVoided = receipt.status == ReceiptStatus.voided;
    final color = isVoided ? Colors.red : Colors.green;
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: color.withValues(alpha: 0.45), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isVoided ? Icons.cancel_rounded : Icons.verified_rounded,
                  color: color,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isVoided
                            ? 'VOID / CANCELLED RECEIPT'
                            : 'Official Verified Receipt',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isVoided
                              ? Colors.red.shade800
                              : Colors.green.shade800,
                        ),
                      ),
                      Text(
                        'Verified live against Cloud Ledger',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _infoRow('Receipt #', receipt.receiptNumber),
            _infoRow('Amount', '₹${receipt.amount.toStringAsFixed(0)}'),
            _infoRow('Payment Method', receipt.paymentMethod),
            _infoRow(
              'Issued On',
              DateFormat('dd MMM yyyy').format(receipt.createdAt ?? receipt.validFrom),
            ),
            _infoRow(
              'Validity',
              '${DateFormat('dd MMM yyyy').format(receipt.validFrom)} – ${DateFormat('dd MMM yyyy').format(receipt.validTo)}',
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () =>
                    context.push('/admin/receipts/${receipt.id}'),
                icon: const Icon(Icons.receipt_long_rounded),
                label: const Text('Open Full Receipt'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQrSummaryCard(ThemeData theme, bool isQrCancelled) {
    final badgeColor = isQrCancelled ? Colors.red : theme.colorScheme.primary;
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: badgeColor.withValues(alpha: 0.35)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isQrCancelled
                      ? Icons.warning_amber_rounded
                      : Icons.qr_code_2_rounded,
                  color: badgeColor,
                  size: 30,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    isQrCancelled
                        ? 'QR Status: Cancelled'
                        : 'QR Receipt Summary',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            if ((widget.receiptNumber ?? '').isNotEmpty)
              _infoRow('Receipt #', widget.receiptNumber!),
            if ((widget.amount ?? '').isNotEmpty)
              _infoRow('Amount', '₹${widget.amount!}'),
            if ((widget.date ?? '').isNotEmpty)
              _infoRow('Issued Date', widget.date!),
            if ((widget.status ?? '').isNotEmpty)
              _infoRow('Status', widget.status!.toUpperCase()),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5),
            ),
          ),
        ],
      ),
    );
  }
}
