import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/settings/presentation/widgets/owner_feedback_dialog.dart';

/// Compact account intelligence card inside Settings showing Plan, Lifecycle
/// Status, Live Since date, Valid Till date, and 1-tap Rating / Feedback.
class PlanAccountCard extends ConsumerWidget {
  const PlanAccountCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lib = ref.watch(currentLibraryProvider).value;
    if (lib == null) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final isFounder = lib.saasPlan.toLowerCase() == 'founder';
    final status = lib.subscriptionStatus.toLowerCase();
    final Color statusColor;
    final String statusLabel;

    if (TenantConfig.isDemoMode) {
      statusColor = const Color(0xFF0284C7);
      statusLabel = 'DEMO';
    } else if (status == 'suspended') {
      statusColor = const Color(0xFFDC2626);
      statusLabel = 'SUSPENDED';
    } else if (status == 'grace') {
      statusColor = const Color(0xFFD97706);
      statusLabel = 'GRACE';
    } else if (status == 'trialing') {
      statusColor = const Color(0xFF7C3AED);
      statusLabel = 'TRIAL';
    } else {
      statusColor = const Color(0xFF059669);
      statusLabel = 'LIVE';
    }

    final liveSinceStr = DateFormat('dd MMM yyyy').format(lib.createdAt);
    final validDate = lib.nextDueDate ?? lib.trialEndsAt;
    final validStr = isFounder
        ? 'Lifetime (Founder)'
        : validDate != null
            ? DateFormat('dd MMM yyyy').format(validDate)
            : 'Active';

    final tenureDays = DateTime.now().difference(lib.createdAt).inDays;
    final tenureStr = tenureDays < 30
        ? '${tenureDays < 0 ? 0 : tenureDays}d'
        : tenureDays < 365
            ? '${(tenureDays / 30).floor()}mo'
            : '${(tenureDays / 365).floor()}y ${((tenureDays % 365) / 30).floor()}mo';

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.verified_outlined, size: 18, color: statusColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Plan & Account • ${lib.saasPlan.toUpperCase()}',
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _infoItem(context, 'Live Since', '$liveSinceStr ($tenureStr)'),
              _infoItem(context, 'Valid Till', validStr),
            ],
          ),
          if (!TenantConfig.isDemoMode) ...[
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                ),
                onPressed: () => OwnerFeedbackDialog.show(context),
                icon: const Icon(Icons.star_rounded, size: 16, color: Color(0xFFF59E0B)),
                label: const Text('Rate & Support', style: TextStyle(fontSize: 12)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _infoItem(BuildContext context, String label, String value) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontSize: 11,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 12.5,
          ),
        ),
      ],
    );
  }
}
