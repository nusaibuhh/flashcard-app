import 'package:flutter/material.dart';
import 'package:pixel_study/ui/core/theme/pixel_theme.dart';
import 'package:pixel_study/ui/core/widgets/pixel_art_painters.dart';
import 'package:pixel_study/ui/core/widgets/pixel_button.dart';
import 'package:pixel_study/ui/core/widgets/pixel_card.dart';

/// Hero card showing due cards count, Start Review CTA, and backpack cat mascot.
class DueReviewCard extends StatelessWidget {
  const DueReviewCard({
    super.key,
    required this.dueCount,
    required this.onStartReview,
  });

  final int dueCount;
  final VoidCallback onStartReview;

  @override
  Widget build(BuildContext context) {
    return PixelCard(
      padding: const EdgeInsets.fromLTRB(18, 16, 14, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Due for Review',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: PixelColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '$dueCount',
                      style: const TextStyle(
                        fontSize: 38,
                        height: 1.05,
                        fontWeight: FontWeight.w800,
                        color: PixelColors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'cards',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: PixelColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                PixelButton(
                  label: 'Start Review',
                  height: 40,
                  horizontalPadding: 20,
                  fontSize: 14,
                  borderRadius: 12,
                  onPressed: onStartReview,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          const PixelCatMascot(
            pose: PixelCatPose.backpack,
            size: 100,
          ),
        ],
      ),
    );
  }
}
