import 'package:flutter/foundation.dart';
import 'package:pixel_study/domain/models/deck.dart';
import 'package:pixel_study/domain/models/study_profile.dart';

/// Pure frontend state holder for the PixelStudy Dashboard.
class DashboardViewModel extends ChangeNotifier {
  DashboardViewModel()
      : _profile = const StudyProfile(
          displayName: 'Pixel Learner',
          streakDays: 7,
          dailyCompleted: 12,
          dailyGoal: 20,
          dueCardsCount: 23,
        ),
        _decks = const [
          Deck(
            id: 'pmp',
            title: 'PMP Fundamentals',
            cardCount: 120,
            masteryPercent: 65,
            iconType: DeckIconType.book,
          ),
          Deck(
            id: 'aws',
            title: 'AWS Cloud Practitioner',
            cardCount: 80,
            masteryPercent: 40,
            iconType: DeckIconType.cloud,
          ),
          Deck(
            id: 'cpa',
            title: 'CPA – Audit',
            cardCount: 95,
            masteryPercent: 20,
            iconType: DeckIconType.calculator,
          ),
        ];

  StudyProfile _profile;
  List<Deck> _decks;
  int _selectedNavIndex = 0;

  StudyProfile get profile => _profile;
  List<Deck> get decks => List.unmodifiable(_decks);
  int get selectedNavIndex => _selectedNavIndex;

  void selectNavIndex(int index) {
    if (_selectedNavIndex == index) return;
    _selectedNavIndex = index;
    notifyListeners();
  }

  void updateDisplayName(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    _profile = _profile.copyWith(displayName: trimmed);
    notifyListeners();
  }

  void updateDailyGoal(int newGoal) {
    if (newGoal < 1) return;
    _profile = _profile.copyWith(dailyGoal: newGoal);
    notifyListeners();
  }

  void completeSampleReviewCard() {
    final nextDue =
        _profile.dueCardsCount > 0 ? _profile.dueCardsCount - 1 : 0;
    final nextCompleted = _profile.dailyCompleted + 1;
    _profile = _profile.copyWith(
      dueCardsCount: nextDue,
      dailyCompleted: nextCompleted,
    );
    notifyListeners();
  }

  void addDeck({
    required String title,
    required int cardCount,
    required DeckIconType iconType,
  }) {
    final newDeck = Deck(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      cardCount: cardCount,
      masteryPercent: 0,
      iconType: iconType,
    );
    _decks = [..._decks, newDeck];
    notifyListeners();
  }

  void incrementDeckProgress(String deckId) {
    _decks = _decks
        .map((deck) {
          if (deck.id != deckId) return deck;
          final nextPercent = (deck.masteryPercent + 10).clamp(0, 100);
          return deck.copyWith(masteryPercent: nextPercent);
        })
        .toList();
    notifyListeners();
  }

  void deleteDeck(String deckId) {
    _decks = _decks.where((deck) => deck.id != deckId).toList();
    notifyListeners();
  }
}
