import 'package:flutter/material.dart';
import 'package:study_library/core/services/saas_license_service.dart';

/// Displays a non-intrusive SaaS subscription status banner for Admins
/// during `expiringSoon`, `grace`, or `suspended` (Read-Only/Export) states.
class SubscriptionGateBanner extends StatelessWidget {
  final SaasLicenseState license;
  final VoidCallback? onRenewTap;
  final VoidCallback? onSubmitUtrTap;

  const SubscriptionGateBanner({
    super.key,
    required this.license,
    this.onRenewTap,
    this.onSubmitUtrTap,
  });

  @override
  Widget build(BuildContext context) {
    if (license.level == SaasAccessLevel.active) {
      return const SizedBox.shrink();
    }

    final isSuspended = license.level == SaasAccessLevel.suspended;
    final isGrace = license.level == SaasAccessLevel.grace;
    final bg = isSuspended
        ? const Color(0xFFFEF2F2)
        : (isGrace ? const Color(0xFFFFFBEB) : const Color(0xFFEFF6FF));
    final border = isSuspended
        ? const Color(0xFFFCA5A5)
        : (isGrace ? const Color(0xFFFCD34D) : const Color(0xFFBFDBFE));
    final fg = isSuspended
        ? const Color(0xFF991B1B)
        : (isGrace ? const Color(0xFF92400E) : const Color(0xFF1E40AF));

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Icon(
            isSuspended ? Icons.lock_outline_rounded : Icons.info_outline_rounded,
            color: fg,
            size: 18,
          ),
          Text(
            license.message,
            style: TextStyle(color: fg, fontSize: 12.5, fontWeight: FontWeight.w600),
          ),
          if (onSubmitUtrTap != null && (isSuspended || isGrace))
            OutlinedButton(
              onPressed: onSubmitUtrTap,
              style: OutlinedButton.styleFrom(
                foregroundColor: fg,
                side: BorderSide(color: border),
                visualDensity: VisualDensity.compact,
              ),
              child: const Text('Submit UTR (48h Unlock)'),
            ),
          if (onRenewTap != null)
            FilledButton(
              onPressed: onRenewTap,
              style: FilledButton.styleFrom(
                backgroundColor: fg,
                visualDensity: VisualDensity.compact,
              ),
              child: const Text('Renew Now'),
            ),
        ],
      ),
    );
  }
}
