import 'package:flutter/material.dart';
import 'package:pixel_study/domain/models/study_profile.dart';
import 'package:pixel_study/ui/core/theme/pixel_theme.dart';
import 'package:pixel_study/ui/core/widgets/pixel_card.dart';
import 'package:pixel_study/ui/core/widgets/pixel_progress_bar.dart';

/// Displays the user's daily flashcard goal progress bar.
class TodaysGoalCard extends StatelessWidget {
  const TodaysGoalCard({
    super.key,
    required this.profile,
  });

  final StudyProfile profile;

  @override
  Widget build(BuildContext context) {
    return PixelCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Today's Goal",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: PixelColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: PixelProgressBar(
                  progress: profile.dailyProgress,
                  fillColor: PixelColors.mintBar,
                  highlightColor: PixelColors.mintHighlight,
                  trackColor: PixelColors.mintTrack,
                  borderColor: PixelColors.mintBorder,
                  height: 14,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${profile.dailyCompleted} / ${profile.dailyGoal}',
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: PixelColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
