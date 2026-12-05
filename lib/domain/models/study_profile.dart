/// Frontend-only learner profile and daily study progress snapshot.
class StudyProfile {
  const StudyProfile({
    required this.displayName,
    required this.streakDays,
    required this.dailyCompleted,
    required this.dailyGoal,
    required this.dueCardsCount,
  });

  final String displayName;
  final int streakDays;
  final int dailyCompleted;
  final int dailyGoal;
  final int dueCardsCount;

  double get dailyProgress =>
      dailyGoal <= 0 ? 0.0 : (dailyCompleted / dailyGoal).clamp(0.0, 1.0);

  StudyProfile copyWith({
    String? displayName,
    int? streakDays,
    int? dailyCompleted,
    int? dailyGoal,
    int? dueCardsCount,
  }) {
    return StudyProfile(
      displayName: displayName ?? this.displayName,
      streakDays: streakDays ?? this.streakDays,
      dailyCompleted: dailyCompleted ?? this.dailyCompleted,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      dueCardsCount: dueCardsCount ?? this.dueCardsCount,
    );
  }
}
