import 'package:flutter/material.dart';
import 'package:pixel_study/domain/models/deck.dart';
import 'package:pixel_study/ui/core/theme/pixel_theme.dart';
import 'package:pixel_study/ui/core/widgets/pixel_art_painters.dart';
import 'package:pixel_study/ui/core/widgets/pixel_card.dart';
import 'package:pixel_study/ui/core/widgets/pixel_progress_bar.dart';

enum _DeckMenuAction {
  boostProgress,
  delete,
}

/// Renders a single deck summary card with pixel icon and mastery progress bar.
class DeckCard extends StatelessWidget {
  const DeckCard({
    super.key,
    required this.deck,
    required this.onTap,
    required this.onBoostProgress,
    required this.onDelete,
  });

  final Deck deck;
  final VoidCallback onTap;
  final VoidCallback onBoostProgress;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return PixelCard(
      padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
      borderRadius: 16,
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          PixelDeckIcon(iconType: deck.iconType, size: 48),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            deck.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: PixelColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${deck.cardCount} cards',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                              color: PixelColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuButton<_DeckMenuAction>(
                      padding: EdgeInsets.zero,
                      icon: const Icon(
                        Icons.more_vert_rounded,
                        color: PixelColors.textSecondary,
                        size: 20,
                      ),
                      onSelected: (action) {
                        switch (action) {
                          case _DeckMenuAction.boostProgress:
                            onBoostProgress();
                          case _DeckMenuAction.delete:
                            onDelete();
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(
                          value: _DeckMenuAction.boostProgress,
                          child: Text('Practice (+10% mastery)'),
                        ),
                        PopupMenuItem(
                          value: _DeckMenuAction.delete,
                          child: Text('Remove deck'),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: PixelProgressBar(
                        progress: deck.masteryPercent / 100.0,
                        fillColor: PixelColors.blueBar,
                        highlightColor: PixelColors.blueHighlight,
                        trackColor: PixelColors.blueTrack,
                        borderColor: PixelColors.cardBorder,
                        height: 10,
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 38,
                      child: Text(
                        '${deck.masteryPercent}%',
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: PixelColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
