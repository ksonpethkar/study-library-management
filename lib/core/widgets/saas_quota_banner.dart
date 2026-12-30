import 'package:flutter/material.dart';
import 'package:study_library/core/services/saas_license_service.dart';

/// Displays a clear, high-visibility warning/limit banner when a library reaches
/// its Super Admin warning threshold, approaches full capacity, or exceeds its
/// plan quota. Never hides or deletes existing records.
class SaasQuotaBanner extends StatelessWidget {
  final QuotaStatus status;
  final String resourceLabel;
  final EdgeInsetsGeometry margin;

  const SaasQuotaBanner({
    super.key,
    required this.status,
    required this.resourceLabel,
    this.margin = const EdgeInsets.fromLTRB(16, 8, 16, 8),
  });

  @override
  Widget build(BuildContext context) {
    if (status.limit <= 0 || status.level == QuotaLevel.ok) {
      return const SizedBox.shrink();
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isBlocked = status.level == QuotaLevel.blocked || status.used > status.limit;
    final isCritical = status.level == QuotaLevel.critical;

    final Color accent = isBlocked
        ? const Color(0xFFDC2626)
        : isCritical
            ? const Color(0xFFEA580C)
            : const Color(0xFFD97706);

    final Color bg = isDark
        ? accent.withValues(alpha: 0.16)
        : isBlocked
            ? const Color(0xFFFEF2F2)
            : isCritical
                ? const Color(0xFFFFF7ED)
                : const Color(0xFFFFFBEB);

    final IconData icon = isBlocked
        ? Icons.block_rounded
        : isCritical
            ? Icons.warning_amber_rounded
            : Icons.info_outline_rounded;

    final String title = status.used > status.limit
        ? 'Plan Limit Exceeded: ${status.used} / ${status.limit} $resourceLabel'
        : isBlocked
            ? 'Limit Reached: ${status.used} / ${status.limit} $resourceLabel'
            : '${status.percent}% Used: ${status.used} / ${status.limit} $resourceLabel';

    final ratio = (status.used / status.limit).clamp(0.0, 1.0);

    return Container(
      margin: margin,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(icon, color: accent, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                    color: accent,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isBlocked ? 'LOCKED' : isCritical ? 'CRITICAL' : 'WARNING',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 5,
              backgroundColor: accent.withValues(alpha: 0.18),
              valueColor: AlwaysStoppedAnimation<Color>(accent),
            ),
          ),
          if (status.message.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              status.message,
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.white.withValues(alpha: 0.85) : const Color(0xFF334155),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
