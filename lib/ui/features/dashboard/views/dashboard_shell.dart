import 'package:flutter/material.dart';
import 'package:pixel_study/ui/core/theme/pixel_theme.dart';
import 'package:pixel_study/ui/core/widgets/pixel_art_painters.dart';
import 'package:pixel_study/ui/core/widgets/pixel_button.dart';
import 'package:pixel_study/ui/core/widgets/pixel_card.dart';
import 'package:pixel_study/ui/features/dashboard/view_models/dashboard_view_model.dart';
import 'package:pixel_study/ui/features/dashboard/views/dashboard_home_view.dart';
import 'package:pixel_study/ui/features/dashboard/views/widgets/deck_card.dart';
import 'package:pixel_study/ui/features/dashboard/views/widgets/new_deck_dialog.dart';

class _NavDestination {
  const _NavDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

const List<_NavDestination> _destinations = [
  _NavDestination(
    label: 'Home',
    icon: Icons.home_outlined,
    selectedIcon: Icons.home_rounded,
  ),
  _NavDestination(
    label: 'Decks',
    icon: Icons.style_outlined,
    selectedIcon: Icons.style_rounded,
  ),
  _NavDestination(
    label: 'Stats',
    icon: Icons.bar_chart_outlined,
    selectedIcon: Icons.bar_chart_rounded,
  ),
  _NavDestination(
    label: 'Profile',
    icon: Icons.person_outline_rounded,
    selectedIcon: Icons.person_rounded,
  ),
];

/// Responsive Dashboard Shell with mobile bottom bar and desktop sidebar rail.
class DashboardShell extends StatelessWidget {
  const DashboardShell({
    super.key,
    required this.viewModel,
    required this.onReturnToLanding,
  });

  final DashboardViewModel viewModel;
  final VoidCallback onReturnToLanding;

  Widget _buildTabContent(BuildContext context, int index) {
    switch (index) {
      case 0:
        return DashboardHomeView(
          viewModel: viewModel,
          onReturnToLanding: onReturnToLanding,
        );
      case 1:
        return _DecksTabView(viewModel: viewModel);
      case 2:
        return _StatsTabView(viewModel: viewModel);
      case 3:
      default:
        return _ProfileTabView(
          viewModel: viewModel,
          onReturnToLanding: onReturnToLanding,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final selectedIndex = viewModel.selectedNavIndex;

        return LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth > 680;

            if (isDesktop) {
              return Scaffold(
                backgroundColor: PixelColors.background,
                body: SafeArea(
                  child: Row(
                    children: [
                      _DesktopNavRail(
                        selectedIndex: selectedIndex,
                        onSelect: viewModel.selectNavIndex,
                        onReturnToLanding: onReturnToLanding,
                      ),
                      const VerticalDivider(
                        width: 1,
                        thickness: 1.2,
                        color: PixelColors.cardBorder,
                      ),
                      Expanded(
                        child: _buildTabContent(context, selectedIndex),
                      ),
                    ],
                  ),
                ),
              );
            }

            return Scaffold(
              backgroundColor: PixelColors.background,
              body: SafeArea(
                child: _buildTabContent(context, selectedIndex),
              ),
              bottomNavigationBar: _PixelBottomNavBar(
                selectedIndex: selectedIndex,
                onSelect: viewModel.selectNavIndex,
              ),
            );
          },
        );
      },
    );
  }
}

class _PixelBottomNavBar extends StatelessWidget {
  const _PixelBottomNavBar({
    required this.selectedIndex,
    required this.onSelect,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: PixelColors.surface,
        border: Border(
          top: BorderSide(color: PixelColors.cardBorder, width: 1.5),
        ),
        boxShadow: [
          BoxShadow(
            color: PixelColors.cardShadow,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(_destinations.length, (i) {
              final item = _destinations[i];
              final selected = i == selectedIndex;
              final color = selected
                  ? PixelColors.coralPrimary
                  : PixelColors.textSecondary;

              return Expanded(
                child: InkWell(
                  onTap: () => onSelect(i),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        selected ? item.selectedIcon : item.icon,
                        color: color,
                        size: 24,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight:
                              selected ? FontWeight.w800 : FontWeight.w600,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _DesktopNavRail extends StatelessWidget {
  const _DesktopNavRail({
    required this.selectedIndex,
    required this.onSelect,
    required this.onReturnToLanding,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onReturnToLanding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 224,
      color: PixelColors.surface,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                const PixelCatMascot(pose: PixelCatPose.reading, size: 36),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'PixelStudy',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: PixelColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          for (var i = 0; i < _destinations.length; i++) ...[
            _RailItem(
              destination: _destinations[i],
              selected: i == selectedIndex,
              onTap: () => onSelect(i),
            ),
            const SizedBox(height: 6),
          ],
          const Spacer(),
          TextButton.icon(
            onPressed: onReturnToLanding,
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: const Text('Landing Page'),
            style: TextButton.styleFrom(
              foregroundColor: PixelColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _RailItem extends StatelessWidget {
  const _RailItem({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final _NavDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? PixelColors.surfaceLavender : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected
                  ? PixelColors.lavenderBorder
                  : Colors.transparent,
              width: 1.3,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected ? destination.selectedIcon : destination.icon,
                color: selected
                    ? PixelColors.coralPrimary
                    : PixelColors.textSecondary,
                size: 22,
              ),
              const SizedBox(width: 12),
              Text(
                destination.label,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  color: selected
                      ? PixelColors.textPrimary
                      : PixelColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DecksTabView extends StatelessWidget {
  const _DecksTabView({required this.viewModel});

  final DashboardViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'My Decks',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: PixelColors.textPrimary,
                    ),
                  ),
                  const Spacer(),
                  PixelButton(
                    label: '+ New Deck',
                    height: 38,
                    horizontalPadding: 14,
                    fontSize: 13,
                    variant: PixelButtonVariant.softLavender,
                    onPressed: () async {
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
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              for (final deck in viewModel.decks) ...[
                DeckCard(
                  deck: deck,
                  onTap: () {},
                  onBoostProgress: () =>
                      viewModel.incrementDeckProgress(deck.id),
                  onDelete: () => viewModel.deleteDeck(deck.id),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _StatsTabView extends StatelessWidget {
  const _StatsTabView({required this.viewModel});

  final DashboardViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final totalCards = viewModel.decks.fold<int>(
      0,
      (sum, deck) => sum + deck.cardCount,
    );
    final masteredApprox = viewModel.decks.fold<int>(
      0,
      (sum, deck) => sum + ((deck.cardCount * deck.masteryPercent) ~/ 100),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Progress',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: PixelColors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _StatTile(
                      label: 'Total Cards',
                      value: '$totalCards',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatTile(
                      label: 'Mastered',
                      value: '$masteredApprox',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatTile(
                      label: 'Study Streak',
                      value: '${viewModel.profile.streakDays}d',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const PixelCard(
                child: Row(
                  children: [
                    PixelCatMascot(pose: PixelCatPose.reading, size: 68),
                    SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'Keep studying a few cards every day to grow your pixel mastery!',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.4,
                          color: PixelColors.textSecondary,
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

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return PixelCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Column(
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: PixelColors.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: PixelColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileTabView extends StatelessWidget {
  const _ProfileTabView({
    required this.viewModel,
    required this.onReturnToLanding,
  });

  final DashboardViewModel viewModel;
  final VoidCallback onReturnToLanding;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: PixelCard(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const PixelLearnerAvatar(size: 76),
                const SizedBox(height: 12),
                Text(
                  viewModel.profile.displayName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: PixelColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${viewModel.profile.streakDays}-day study streak',
                  style: const TextStyle(
                    fontSize: 14,
                    color: PixelColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                PixelButton(
                  label: 'Back to Landing Page',
                  fullWidth: true,
                  variant: PixelButtonVariant.secondary,
                  onPressed: onReturnToLanding,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
