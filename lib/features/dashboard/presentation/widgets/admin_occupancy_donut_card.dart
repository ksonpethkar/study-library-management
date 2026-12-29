import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Pure-Flutter CustomPainter Seat Occupancy Donut Chart for Admin Dashboard.
/// Zero new native plugins — deploys cleanly via Shorebird OTA patch!
/// Strictly NO attendance, NO shifts, NO gamification.
class AdminOccupancyDonutCard extends StatelessWidget {
  final int occupied;
  final int available;
  final int reserved;
  final int overdue;
  final VoidCallback? onTapSeats;

  const AdminOccupancyDonutCard({
    super.key,
    required this.occupied,
    required this.available,
    required this.reserved,
    this.overdue = 0,
    this.onTapSeats,
  });

  @override
  Widget build(BuildContext context) {
    final total = occupied + available + reserved;
    final occupancyPct = total > 0 ? ((occupied / total) * 100).round() : 0;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final lang = Localizations.localeOf(context).languageCode.toLowerCase();
    String t(String en, String hi, String mr) =>
        lang == 'hi' ? hi : (lang == 'mr' ? mr : en);

    final segments = <_OccSegment>[
      _OccSegment(
        t('Occupied', 'भरी सीटें', 'भरलेल्या सीट्स'),
        occupied,
        const Color(0xFF059669),
      ),
      _OccSegment(
        t('Available', 'खाली सीटें', 'रिकाम्या सीट्स'),
        available,
        const Color(0xFF2563EB),
      ),
      _OccSegment(
        t('On Hold', 'होल्ड', 'होल्डवर'),
        reserved,
        const Color(0xFFD97706),
      ),
      if (overdue > 0)
        _OccSegment(
          t('Overdue', 'बकाया', 'थकीत'),
          overdue,
          const Color(0xFFDC2626),
        ),
    ];

    return Semantics(
      button: onTapSeats != null,
      label: t('Seat occupancy chart', 'सीट ऑक्युपेंसी चार्ट', 'सीट ऑक्युपन्सी चार्ट'),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTapSeats,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: cs.outlineVariant.withValues(alpha: 0.55),
            ),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 96,
                height: 96,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 550),
                  curve: Curves.easeOutCubic,
                  builder: (context, progress, _) => CustomPaint(
                    painter: _OccDonutPainter(
                      occupied: occupied,
                      available: available,
                      reserved: reserved,
                      progress: progress,
                      trackColor: cs.surfaceContainerHighest.withValues(alpha: 0.55),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$occupancyPct%',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              fontFeatures: const [FontFeature.tabularFigures()],
                            ),
                          ),
                          Text(
                            '$occupied/$total',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: cs.onSurfaceVariant,
                              fontFeatures: const [FontFeature.tabularFigures()],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t('Live Seat Occupancy', 'लाइव सीट स्थिति',
                          'लाईव्ह सीट ऑक्युपन्सी'),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...segments.map(
                      (s) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          children: [
                            Container(
                              width: 9,
                              height: 9,
                              decoration: BoxDecoration(
                                color: s.color,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                s.label,
                                style: theme.textTheme.bodySmall,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              '${s.value}',
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontFeatures: const [
                                  FontFeature.tabularFigures()
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OccSegment {
  final String label;
  final int value;
  final Color color;
  const _OccSegment(this.label, this.value, this.color);
}

class _OccDonutPainter extends CustomPainter {
  final int occupied;
  final int available;
  final int reserved;
  final double progress;
  final Color trackColor;

  _OccDonutPainter({
    required this.occupied,
    required this.available,
    required this.reserved,
    required this.progress,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final total = occupied + available + reserved;
    final center = size.center(Offset.zero);
    final radius = (math.min(size.width, size.height) - 12) / 2;
    const strokeWidth = 11.0;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    if (total <= 0) return;

    final rect = Rect.fromCircle(center: center, radius: radius);
    final entries = [
      (occupied, const Color(0xFF059669)),
      (available, const Color(0xFF2563EB)),
      (reserved, const Color(0xFFD97706)),
    ];

    double startAngle = -math.pi / 2;
    final sweepBudget = 2 * math.pi * progress;
    double used = 0;

    for (final (val, color) in entries) {
      if (val <= 0) continue;
      final fullSweep = (val / total) * 2 * math.pi;
      final drawSweep = math.min(fullSweep, math.max(0.0, sweepBudget - used));
      if (drawSweep <= 0) break;

      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(
        rect,
        startAngle,
        math.max(0.02, drawSweep - 0.04),
        false,
        paint,
      );
      startAngle += fullSweep;
      used += fullSweep;
    }
  }

  @override
  bool shouldRepaint(covariant _OccDonutPainter oldDelegate) =>
      oldDelegate.occupied != occupied ||
      oldDelegate.available != available ||
      oldDelegate.reserved != reserved ||
      oldDelegate.progress != progress;
}
