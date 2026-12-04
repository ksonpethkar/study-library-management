import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:study_library/models/wallet_transaction_model.dart';
import 'package:study_library/services/wallet_ledger_service.dart';

class WalletPassbookCard extends StatelessWidget {
  final String libraryId;
  final String studentId;
  final double currentBalance;
  final VoidCallback? onAdjustTap;

  const WalletPassbookCard({
    super.key,
    required this.libraryId,
    required this.studentId,
    required this.currentBalance,
    this.onAdjustTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return StreamBuilder<List<WalletTransactionModel>>(
      stream: WalletLedgerService.streamTransactions(libraryId, studentId),
      builder: (context, snapshot) {
        final txs = snapshot.data ?? const <WalletTransactionModel>[];
        if (currentBalance <= 0 && txs.isEmpty) {
          return const SizedBox.shrink();
        }

        return Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: const Color(0xFF10B981).withValues(alpha: 0.35),
            ),
          ),
          color: isDark
              ? const Color(0xFF064E3B).withValues(alpha: 0.22)
              : const Color(0xFFECFDF5),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.account_balance_wallet_rounded,
                      size: 18,
                      color: Color(0xFF059669),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Wallet Credit Passbook • ₹${currentBalance.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13.5,
                              color: Color(0xFF047857),
                            ),
                          ),
                          const Text(
                            'Auto-applied on next renewal or plan upgrade',
                            style: TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    if (onAdjustTap != null)
                      TextButton.icon(
                        onPressed: onAdjustTap,
                        icon: const Icon(Icons.edit_rounded, size: 14),
                        label: const Text('Adjust', style: TextStyle(fontSize: 12)),
                      ),
                  ],
                ),
                if (txs.isNotEmpty) ...[
                  const Divider(height: 16),
                  ...txs.take(10).map((tx) {
                    final isCredit = tx.isCredit;
                    final color = isCredit
                        ? const Color(0xFF059669)
                        : const Color(0xFFDC2626);
                    final sign = isCredit ? '+' : '−';
                    final dateStr = tx.createdAt != null
                        ? DateFormat('dd MMM yyyy, hh:mm a').format(tx.createdAt!)
                        : '';
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '$sign₹${tx.amountDelta.abs().toStringAsFixed(0)}',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 2,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      tx.title,
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    if (tx.isAdminAdjusted)
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                                        decoration: BoxDecoration(
                                          color: Colors.amber.withValues(alpha: 0.2),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: const Text(
                                          'ADMIN ADJUSTED',
                                          style: TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFFB45309),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                if (tx.reason != null && tx.reason!.trim().isNotEmpty)
                                  Text(
                                    tx.reason!,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                Text(
                                  '${dateStr.isNotEmpty ? "$dateStr • " : ""}Bal: ₹${tx.balanceAfter.toStringAsFixed(0)}'
                                  '${tx.actorName != null && tx.actorName!.isNotEmpty ? " • by ${tx.actorName}" : ""}',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
