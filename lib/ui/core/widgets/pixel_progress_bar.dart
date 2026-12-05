import 'package:flutter/material.dart';
import 'package:pixel_study/ui/core/theme/pixel_theme.dart';

/// Pixel-styled progress bar with soft inner highlight and smooth animation.
class PixelProgressBar extends StatelessWidget {
  const PixelProgressBar({
    super.key,
    required this.progress,
    this.fillColor = PixelColors.mintBar,
    this.highlightColor = PixelColors.mintHighlight,
    this.trackColor = PixelColors.mintTrack,
    this.borderColor = PixelColors.cardBorder,
    this.height = 14,
  });

  final double progress;
  final Color fillColor;
  final Color highlightColor;
  final Color trackColor;
  final Color borderColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: trackColor,
        borderRadius: BorderRadius.circular(height / 2),
        border: Border.all(color: borderColor, width: 1.4),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final fillWidth = constraints.maxWidth * clamped;
          return Align(
            alignment: Alignment.centerLeft,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              width: fillWidth,
              height: height,
              decoration: BoxDecoration(
                color: fillColor,
                borderRadius: BorderRadius.circular(height / 2),
              ),
              child: clamped > 0.04
                  ? Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        margin: const EdgeInsets.fromLTRB(3, 2, 3, 0),
                        height: (height * 0.25).clamp(2.0, 4.0),
                        decoration: BoxDecoration(
                          color: highlightColor.withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }
}
