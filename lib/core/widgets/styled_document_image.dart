import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:study_library/services/image_service.dart';

enum DocumentFilterMode { original, highContrast, grayscale }

class DocumentFilterUtils {
  static const List<double> grayscaleMatrix = [
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0,      0,      0,      1, 0,
  ];

  static const List<double> highContrastMatrix = [
    1.6, 1.6, 1.6, 0, -130,
    1.6, 1.6, 1.6, 0, -130,
    1.6, 1.6, 1.6, 0, -130,
    0,   0,   0,   1, 0,
  ];

  static DocumentFilterMode parseFilterMode(String? mode) {
    if (mode == null) return DocumentFilterMode.original;
    final lower = mode.toLowerCase();
    if (lower.contains('contrast') || lower == 'highcontrast') {
      return DocumentFilterMode.highContrast;
    }
    if (lower.contains('gray') || lower == 'grayscale') {
      return DocumentFilterMode.grayscale;
    }
    return DocumentFilterMode.original;
  }

  static ColorFilter? colorFilterFor(DocumentFilterMode mode) {
    switch (mode) {
      case DocumentFilterMode.highContrast:
        return const ColorFilter.matrix(highContrastMatrix);
      case DocumentFilterMode.grayscale:
        return const ColorFilter.matrix(grayscaleMatrix);
      case DocumentFilterMode.original:
        return null;
    }
  }
}

/// Reusable document image widget that consistently renders saved
/// rotation (`quarterTurns`), color filter (`filterMode`), and security watermark
/// across Request Details, Student Details, and Admin Document Studio.
class StyledDocumentImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;
  final double? width;
  final double? height;
  final String? filterMode;
  final int? quarterTurns;
  final bool showWatermark;
  final String? watermarkText;
  final bool compactWatermark;

  const StyledDocumentImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.filterMode,
    this.quarterTurns,
    this.showWatermark = false,
    this.watermarkText,
    this.compactWatermark = true,
  });

  @override
  Widget build(BuildContext context) {
    final parsedMode = DocumentFilterUtils.parseFilterMode(filterMode);
    final filter = DocumentFilterUtils.colorFilterFor(parsedMode);
    final turns = (quarterTurns ?? 0) % 4;

    Widget img = ImageService.buildImageWidget(
      imageUrl,
      fit: fit,
      width: width,
      height: height,
    );

    if (filter != null) {
      img = ColorFiltered(colorFilter: filter, child: img);
    }

    if (showWatermark && imageUrl.trim().isNotEmpty) {
      img = Stack(
        fit: StackFit.passthrough,
        alignment: Alignment.center,
        children: [
          img,
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: SecurityWatermarkPainter(
                  text: (watermarkText != null && watermarkText!.trim().isNotEmpty)
                      ? watermarkText!
                      : 'VERIFIED',
                  fontSize: compactWatermark ? 8.5 : 13,
                  stepSpacingX: compactWatermark ? 64 : 120,
                  stepSpacingY: compactWatermark ? 48 : 90,
                ),
              ),
            ),
          ),
        ],
      );
    }

    if (turns != 0) {
      img = RotatedBox(quarterTurns: turns, child: img);
    }

    return img;
  }
}

/// Custom Painter that renders repeated diagonal security watermarks.
class SecurityWatermarkPainter extends CustomPainter {
  final String text;
  final double fontSize;
  final double stepSpacingX;
  final double stepSpacingY;

  SecurityWatermarkPainter({
    required this.text,
    this.fontSize = 13,
    this.stepSpacingX = 120,
    this.stepSpacingY = 90,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final textStyle = TextStyle(
      color: Colors.black.withValues(alpha: 0.16),
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
      letterSpacing: 1.2,
    );
    final textSpan = TextSpan(text: text, style: textStyle);
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: ui.TextDirection.ltr,
    )..layout();

    canvas.save();
    canvas.rotate(-math.pi / 5.5);

    final stepX = textPainter.width + stepSpacingX;
    final stepY = textPainter.height + stepSpacingY;

    for (double y = -size.height; y < size.height * 2; y += stepY) {
      for (double x = -size.width; x < size.width * 2; x += stepX) {
        textPainter.paint(canvas, Offset(x, y));
      }
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant SecurityWatermarkPainter oldDelegate) {
    return oldDelegate.text != text ||
        oldDelegate.fontSize != fontSize ||
        oldDelegate.stepSpacingX != stepSpacingX ||
        oldDelegate.stepSpacingY != stepSpacingY;
  }
}
