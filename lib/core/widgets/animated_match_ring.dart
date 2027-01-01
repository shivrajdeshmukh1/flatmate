import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Smoothly animated circular match percentage indicator (60 fps CustomPainter).
class AnimatedMatchRing extends StatelessWidget {
  const AnimatedMatchRing({
    super.key,
    required this.score,
    this.size = 54,
    this.strokeWidth = 4.5,
    this.showBackground = true,
    this.label,
  });

  final int score;
  final double size;
  final double strokeWidth;
  final bool showBackground;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final clamped = score.clamp(0, 100);
    final ringColor = AppColors.matchColor(clamped);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: clamped / 100),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        final shownPercent = (value * 100).round();
        return Container(
          width: size,
          height: size,
          decoration: showBackground
              ? BoxDecoration(
                  color: AppColors.background.withValues(alpha: 0.78),
                  shape: BoxShape.circle,
                )
              : null,
          child: CustomPaint(
            painter: _MatchRingPainter(
              progress: value,
              color: ringColor,
              trackColor: ringColor.withValues(alpha: 0.18),
              strokeWidth: strokeWidth,
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$shownPercent%',
                    style: TextStyle(
                      fontSize: size * 0.25,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      height: 1,
                    ),
                  ),
                  if (label != null) ...[
                    const SizedBox(height: 1),
                    Text(
                      label!,
                      style: TextStyle(
                        fontSize: size * 0.14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                        height: 1,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MatchRingPainter extends CustomPainter {
  _MatchRingPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color color;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2 - 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _MatchRingPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
