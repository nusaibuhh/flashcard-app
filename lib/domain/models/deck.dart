/// Pixel icon categories shown on deck cards.
enum DeckIconType {
  book,
  cloud,
  calculator,
  shield,
  trophy,
}

/// Represents a study flashcard deck displayed on the dashboard.
class Deck {
  const Deck({
    required this.id,
    required this.title,
    required this.cardCount,
    required this.masteryPercent,
    required this.iconType,
  });

  final String id;
  final String title;
  final int cardCount;
  final int masteryPercent;
  final DeckIconType iconType;

  Deck copyWith({
    String? id,
    String? title,
    int? cardCount,
    int? masteryPercent,
    DeckIconType? iconType,
  }) {
    return Deck(
      id: id ?? this.id,
      title: title ?? this.title,
      cardCount: cardCount ?? this.cardCount,
      masteryPercent: masteryPercent ?? this.masteryPercent,
      iconType: iconType ?? this.iconType,
    );
  }
}
