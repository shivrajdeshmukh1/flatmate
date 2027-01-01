import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';

/// Wishlist heart toggle with a crisp spring "pop" animation.
class HeartButton extends StatefulWidget {
  const HeartButton({
    super.key,
    required this.isSaved,
    required this.onTap,
    this.size = 40,
    this.iconSize = 20,
    this.showBackdrop = true,
  });

  final bool isSaved;
  final VoidCallback onTap;
  final double size;
  final double iconSize;
  final bool showBackdrop;

  @override
  State<HeartButton> createState() => _HeartButtonState();
}

class _HeartButtonState extends State<HeartButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 340),
  );

  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween<double>(begin: 1.0, end: 1.38)
          .chain(CurveTween(curve: Curves.easeOut)),
      weight: 45,
    ),
    TweenSequenceItem(
      tween: Tween<double>(begin: 1.38, end: 0.92)
          .chain(CurveTween(curve: Curves.easeInOut)),
      weight: 28,
    ),
    TweenSequenceItem(
      tween: Tween<double>(begin: 0.92, end: 1.0)
          .chain(CurveTween(curve: Curves.easeOut)),
      weight: 27,
    ),
  ]).animate(_controller);

  @override
  void didUpdateWidget(covariant HeartButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSaved != oldWidget.isSaved && widget.isSaved) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        _controller.forward(from: 0);
        widget.onTap();
      },
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: widget.showBackdrop
            ? BoxDecoration(
                color: AppColors.background.withValues(alpha: 0.65),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.12),
                ),
              )
            : null,
        child: Center(
          child: ScaleTransition(
            scale: _scale,
            child: Icon(
              widget.isSaved
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: widget.isSaved ? AppColors.heart : AppColors.textPrimary,
              size: widget.iconSize,
            ),
          ),
        ),
      ),
    );
  }
}
