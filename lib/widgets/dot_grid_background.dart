import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

/// Signature Flutter-engineered backdrop:
/// - Crisp architectural grid + interactive magnetic cursor web
/// - Subtle, gently floating geometric Flutter ribbon watermark
/// - Soft diffused teal corner washes (tuned for Light & Dark modes)
class DotGridBackground extends StatefulWidget {
  const DotGridBackground({
    super.key,
    required this.isDark,
    this.pointer,
  });

  final bool isDark;
  final Offset? pointer;

  @override
  State<DotGridBackground> createState() => _DotGridBackgroundState();
}

class _DotGridBackgroundState extends State<DotGridBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _FlutterBlueprintPainter(
            progress: _controller.value,
            isDark: widget.isDark,
            pointer: widget.pointer,
          ),
        );
      },
    );
  }
}

class _FlutterBlueprintPainter extends CustomPainter {
  _FlutterBlueprintPainter({
    required this.progress,
    required this.isDark,
    this.pointer,
  });

  final double progress;
  final bool isDark;
  final Offset? pointer;

  @override
  void paint(Canvas canvas, Size size) {
    final accent = isDark ? AppColors.primary : AppColors.primaryDeep;
    final angle = progress * 2 * math.pi;

    // 1. Clean base fill
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = isDark ? AppColors.darkBg : const Color(0xFFF9FCFB),
    );

    // 2. Soft diffused corner teal washes
    _drawSoftWash(
      canvas,
      Offset(
        size.width * (0.08 + 0.025 * math.sin(angle)),
        size.height * (0.12 + 0.02 * math.cos(angle)),
      ),
      math.max(size.width * 0.34, 260),
      accent.withValues(alpha: isDark ? 0.12 : 0.13),
    );
    _drawSoftWash(
      canvas,
      Offset(
        size.width * (0.92 + 0.025 * math.cos(angle)),
        size.height * (0.86 + 0.025 * math.sin(angle)),
      ),
      math.max(size.width * 0.38, 300),
      accent.withValues(alpha: isDark ? 0.11 : 0.14),
    );

    // 3. Crisp architectural grid lines + magnetic spider-web cursor effect
    const cell = 38.0;
    final linePaint = Paint()
      ..color = accent.withValues(alpha: isDark ? 0.055 : 0.065)
      ..strokeWidth = 0.8;

    for (double x = 0; x <= size.width; x += cell) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y <= size.height; y += cell) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    final baseDotPaint = Paint()
      ..color = accent.withValues(alpha: isDark ? 0.15 : 0.17)
      ..style = PaintingStyle.fill;

    const webRadius = 165.0;

    for (double x = 0; x <= size.width; x += cell) {
      for (double y = 0; y <= size.height; y += cell) {
        final pt = Offset(x, y);
        if (pointer != null) {
          final delta = pt - pointer!;
          final dist = delta.distance;
          if (dist < webRadius && dist > 1) {
            final t = 1.0 - (dist / webRadius);

            // Subtle magnetic deflection of nearby grid dots
            final shifted = pt + (delta / dist) * (t * 4.5);

            // Balanced delicate spider-web line (~5-6% clearer than before)
            final webPaint = Paint()
              ..color = accent.withValues(
                alpha: (t * t * (isDark ? 0.27 : 0.23)).clamp(0, 1),
              )
              ..strokeWidth = 0.7 + (t * 0.35);
            canvas.drawLine(pointer!, shifted, webPaint);

            // Brightened intersection node
            final glowPaint = Paint()
              ..color = accent.withValues(alpha: (0.24 + t * 0.50).clamp(0, 1))
              ..style = PaintingStyle.fill;
            canvas.drawCircle(shifted, 1.4 + t * 1.9, glowPaint);
            continue;
          }
        }
        canvas.drawCircle(pt, 1.15, baseDotPaint);
      }
    }

    if (pointer != null) {
      canvas.drawCircle(
        pointer!,
        1.9,
        Paint()..color = accent.withValues(alpha: isDark ? 0.48 : 0.42),
      );
      _drawSoftWash(
        canvas,
        pointer!,
        170,
        accent.withValues(alpha: isDark ? 0.08 : 0.06),
      );
    }

    // 4. Gracefully floating & breathing geometric Flutter ribbon watermark
    final floatY = math.sin(angle) * 22.0;
    final floatX = math.cos(angle) * 10.0;
    final floatRot = math.sin(angle) * 0.065;
    final breatheScale = 1.0 + math.sin(angle) * 0.035;
    final emblemSize =
        (math.min(size.width, size.height) * 0.34).clamp(180.0, 320.0) *
            breatheScale;

    _drawFlutterRibbonWatermark(
      canvas,
      center: Offset(size.width * 0.48 + floatX, size.height * 0.44 + floatY),
      size: emblemSize,
      rotation: floatRot,
      accent: accent,
      opacity: (isDark ? 0.06 : 0.075) + (math.sin(angle) * 0.015),
    );
  }

  /// Draws a clean geometric Flutter-inspired double-chevron ribbon watermark.
  void _drawFlutterRibbonWatermark(
    Canvas canvas, {
    required Offset center,
    required double size,
    required double rotation,
    required Color accent,
    required double opacity,
  }) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);
    canvas.translate(-size * 0.42, -size * 0.5);

    // Top diagonal beam of the Flutter logo
    final topBeam = Path()
      ..moveTo(size * 0.52, 0)
      ..lineTo(size * 0.84, 0)
      ..lineTo(size * 0.24, size * 0.60)
      ..lineTo(size * 0.08, size * 0.44)
      ..close();

    // Lower-right diagonal beam
    final midBeam = Path()
      ..moveTo(size * 0.52, size * 0.46)
      ..lineTo(size * 0.84, size * 0.46)
      ..lineTo(size * 0.56, size * 0.74)
      ..lineTo(size * 0.40, size * 0.58)
      ..close();

    // Lower-left leg completing the Flutter chevron
    final bottomLeg = Path()
      ..moveTo(size * 0.40, size * 0.58)
      ..lineTo(size * 0.56, size * 0.74)
      ..lineTo(size * 0.84, size * 1.00)
      ..lineTo(size * 0.52, size * 1.00)
      ..lineTo(size * 0.24, size * 0.74)
      ..close();

    final fillLight = Paint()
      ..color = accent.withValues(alpha: opacity)
      ..style = PaintingStyle.fill;
    final fillMid = Paint()
      ..color = accent.withValues(alpha: opacity * 1.35)
      ..style = PaintingStyle.fill;
    final outline = Paint()
      ..color = accent.withValues(alpha: opacity * 1.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    canvas.drawPath(topBeam, fillLight);
    canvas.drawPath(midBeam, fillLight);
    canvas.drawPath(bottomLeg, fillMid);

    canvas.drawPath(topBeam, outline);
    canvas.drawPath(midBeam, outline);
    canvas.drawPath(bottomLeg, outline);

    canvas.restore();
  }

  void _drawSoftWash(Canvas canvas, Offset center, double radius, Color color) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [color, Colors.transparent],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _FlutterBlueprintPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.isDark != isDark ||
        oldDelegate.pointer != pointer;
  }
}
