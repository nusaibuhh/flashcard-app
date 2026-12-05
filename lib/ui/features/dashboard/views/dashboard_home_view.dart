import 'package:flutter/material.dart';
import 'package:pixel_study/domain/models/deck.dart';
import 'package:pixel_study/ui/core/theme/pixel_theme.dart';
import 'package:pixel_study/ui/core/widgets/pixel_art_painters.dart';
import 'package:pixel_study/ui/core/widgets/pixel_button.dart';
import 'package:pixel_study/ui/core/widgets/pixel_card.dart';
import 'package:pixel_study/ui/features/dashboard/view_models/dashboard_view_model.dart';
import 'package:pixel_study/ui/features/dashboard/views/widgets/deck_card.dart';
import 'package:pixel_study/ui/features/dashboard/views/widgets/due_review_card.dart';
import 'package:pixel_study/ui/features/dashboard/views/widgets/new_deck_dialog.dart';
import 'package:pixel_study/ui/features/dashboard/views/widgets/todays_goal_card.dart';

/// Main Dashboard Home screen matching the PixelStudy design.
class DashboardHomeView extends StatelessWidget {
  const DashboardHomeView({
    super.key,
    required this.viewModel,
    required this.onReturnToLanding,
  });

  final DashboardViewModel viewModel;
  final VoidCallback onReturnToLanding;

  Future<void> _openNewDeckDialog(BuildContext context) async {
    final result = await showDialog<NewDeckResult>(
      context: context,
      builder: (_) => const NewDeckDialog(),
    );
    if (result != null) {
      viewModel.addDeck(
        title: result.title,
        cardCount: result.cardCount,
        iconType: result.iconType,
      );
    }
  }

  Future<void> _openSettingsDialog(BuildContext context) async {
    final nameCtrl = TextEditingController(text: viewModel.profile.displayName);
    var goalValue = viewModel.profile.dailyGoal;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setLocalState) {
            return AlertDialog(
              title: const Text(
                'Study Preferences',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: PixelColors.textPrimary,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: InputDecoration(
                      labelText: 'Display Name',
                      filled: true,
                      fillColor: PixelColors.background,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Daily Goal: $goalValue cards',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: PixelColors.textPrimary,
                    ),
                  ),
                  Slider(
                    value: goalValue.toDouble(),
                    min: 5,
                    max: 50,
                    divisions: 9,
                    activeColor: PixelColors.coralPrimary,
                    onChanged: (v) => setLocalState(() => goalValue = v.round()),
                  ),
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                      onReturnToLanding();
                    },
                    icon: const Icon(Icons.logout_rounded, size: 18),
                    label: const Text('Back to Landing Page'),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                PixelButton(
                  label: 'Save',
                  height: 40,
                  horizontalPadding: 18,
                  fontSize: 14,
                  onPressed: () {
                    viewModel.updateDisplayName(nameCtrl.text);
                    viewModel.updateDailyGoal(goalValue);
                    Navigator.of(dialogContext).pop();
                  },
                ),
              ],
            );
          },
        );
      },
    );
    nameCtrl.dispose();
  }

  Future<void> _openQuickPreviewDialog(BuildContext context) async {
    var revealed = false;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setLocalState) {
            return AlertDialog(
              title: const Row(
                children: [
                  PixelCatMascot(pose: PixelCatPose.reading, size: 34),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Quick Review Preview',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: PixelColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PixelCard(
                    backgroundColor: PixelColors.background,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Text(
                          'What is Project Scope?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: PixelColors.textPrimary,
                          ),
                        ),
                        if (revealed) ...[
                          const Divider(height: 20),
                          const Text(
                            'The work that must be completed to deliver a product, service, or result with the specified features and functions.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13.5,
                              height: 1.4,
                              color: PixelColors.textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Close'),
                ),
                if (!revealed)
                  PixelButton(
                    label: 'Reveal Answer',
                    height: 40,
                    horizontalPadding: 16,
                    fontSize: 13.5,
                    variant: PixelButtonVariant.softLavender,
                    onPressed: () => setLocalState(() => revealed = true),
                  )
                else
                  PixelButton(
                    label: 'Mark Reviewed',
                    height: 40,
                    horizontalPadding: 16,
                    fontSize: 13.5,
                    onPressed: () {
                      viewModel.completeSampleReviewCard();
                      Navigator.of(dialogContext).pop();
                    },
                  ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final profile = viewModel.profile;
        final decks = viewModel.decks;

        return LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 680;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 28 : 18,
                vertical: 16,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 920),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top Header Row: Avatar + Streak + Settings
                      Row(
                        children: [
                          const PixelLearnerAvatar(size: 46),
                          const Spacer(),
                          _StreakBadge(streakDays: profile.streakDays),
                          const SizedBox(width: 10),
                          _SettingsButton(
                            onPressed: () => _openSettingsDialog(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      // Greeting
                      Text(
                        'Hi, ${profile.displayName}! 👋',
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          color: PixelColors.textPrimary,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "Let's build your knowledge!",
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w500,
                          color: PixelColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Summary Cards: Stacked on mobile, side-by-side on wide screens
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 5,
                              child: TodaysGoalCard(profile: profile),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 6,
                              child: DueReviewCard(
                                dueCount: profile.dueCardsCount,
                                onStartReview: () =>
                                    _openQuickPreviewDialog(context),
                              ),
                            ),
                          ],
                        )
                      else ...[
                        TodaysGoalCard(profile: profile),
                        const SizedBox(height: 14),
                        DueReviewCard(
                          dueCount: profile.dueCardsCount,
                          onStartReview: () => _openQuickPreviewDialog(context),
                        ),
                      ],
                      const SizedBox(height: 22),

                      // Your Decks Header
                      Row(
                        children: [
                          const Text(
                            'Your Decks',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: PixelColors.textPrimary,
                            ),
                          ),
                          const Spacer(),
                          _NewDeckPillButton(
                            onPressed: () => _openNewDeckDialog(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Deck Cards
                      if (decks.isEmpty)
                        PixelCard(
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              child: Text(
                                'No decks yet. Tap "+ New Deck" to add one!',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ),
                        )
                      else if (isWide)
                        _DeckGrid(
                          decks: decks,
                          onDeckTap: (deck) => _showDeckInfo(context, deck),
                          onBoost: viewModel.incrementDeckProgress,
                          onDelete: viewModel.deleteDeck,
                        )
                      else
                        Column(
                          children: [
                            for (var i = 0; i < decks.length; i++) ...[
                              DeckCard(
                                deck: decks[i],
                                onTap: () => _showDeckInfo(context, decks[i]),
                                onBoostProgress: () =>
                                    viewModel.incrementDeckProgress(decks[i].id),
                                onDelete: () =>
                                    viewModel.deleteDeck(decks[i].id),
                              ),
                              if (i < decks.length - 1)
                                const SizedBox(height: 12),
                            ],
                          ],
                        ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showDeckInfo(BuildContext context, Deck deck) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: PixelColors.textPrimary,
          content: Text(
            '${deck.title} • ${deck.cardCount} cards (${deck.masteryPercent}% mastered)',
          ),
        ),
      );
  }
}

class _DeckGrid extends StatelessWidget {
  const _DeckGrid({
    required this.decks,
    required this.onDeckTap,
    required this.onBoost,
    required this.onDelete,
  });

  final List<Deck> decks;
  final ValueChanged<Deck> onDeckTap;
  final ValueChanged<String> onBoost;
  final ValueChanged<String> onDelete;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < decks.length; i += 2) {
      final first = decks[i];
      final second = i + 1 < decks.length ? decks[i + 1] : null;
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: DeckCard(
                deck: first,
                onTap: () => onDeckTap(first),
                onBoostProgress: () => onBoost(first.id),
                onDelete: () => onDelete(first.id),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: second == null
                  ? const SizedBox.shrink()
                  : DeckCard(
                      deck: second,
                      onTap: () => onDeckTap(second),
                      onBoostProgress: () => onBoost(second.id),
                      onDelete: () => onDelete(second.id),
                    ),
            ),
          ],
        ),
      );
      if (i + 2 < decks.length) {
        rows.add(const SizedBox(height: 12));
      }
    }
    return Column(children: rows);
  }
}

class _StreakBadge extends StatelessWidget {
  const _StreakBadge({required this.streakDays});

  final int streakDays;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: PixelColors.streakBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: PixelColors.streakBorder, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: PixelColors.cardShadow,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PixelFlameIcon(size: 16),
          const SizedBox(width: 5),
          Text(
            '$streakDays',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: PixelColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsButton extends StatelessWidget {
  const _SettingsButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: PixelColors.surface,
      shape: const CircleBorder(
        side: BorderSide(color: PixelColors.cardBorder, width: 1.5),
      ),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: const Padding(
          padding: EdgeInsets.all(8),
          child: Icon(
            Icons.settings_outlined,
            color: PixelColors.textSecondary,
            size: 22,
          ),
        ),
      ),
    );
  }
}

class _NewDeckPillButton extends StatelessWidget {
  const _NewDeckPillButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: PixelColors.surfaceLavender,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: PixelColors.lavenderBorder, width: 1.3),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.add_rounded,
                size: 16,
                color: PixelColors.textPrimary,
              ),
              SizedBox(width: 4),
              Text(
                'New Deck',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: PixelColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
