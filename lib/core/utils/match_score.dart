import '../../features/profile/domain/user_profile.dart';

class HabitComparison {
  const HabitComparison({
    required this.label,
    required this.myValue,
    required this.otherValue,
    required this.score,
    required this.isDealBreakerConflict,
  });

  final String label;
  final String myValue;
  final String otherValue;
  final double score; // 0.0 to 1.0
  final bool isDealBreakerConflict;
}

class MatchResult {
  const MatchResult({
    required this.score,
    required this.hasDealBreakerConflict,
    required this.conflictReasons,
    required this.comparisons,
  });

  final int score;
  final bool hasDealBreakerConflict;
  final List<String> conflictReasons;
  final List<HabitComparison> comparisons;

  int get sharedCount => comparisons.where((c) => c.score >= 0.75).length;
}

abstract final class MatchCalculator {
  static MatchResult compare(FlatmateProfile me, FlatmateProfile other) {
    final conflicts = <String>[];

    void checkConflict(
      bool active,
      bool violates,
      String reason,
    ) {
      if (active && violates && !conflicts.contains(reason)) {
        conflicts.add(reason);
      }
    }

    // Check mutual deal-breakers
    final myDb = me.dealBreakers;
    final otherDb = other.dealBreakers;

    checkConflict(
      myDb.contains('No smoking'),
      other.habits.smoking == 'Regularly' || other.habits.smoking == 'Outside only',
      'Smoking mismatch',
    );
    checkConflict(
      otherDb.contains('No smoking'),
      me.habits.smoking == 'Regularly' || me.habits.smoking == 'Outside only',
      'Smoking preference mismatch',
    );

    checkConflict(
      myDb.contains('No drinking'),
      other.habits.drinking != 'Never',
      'Drinking mismatch',
    );
    checkConflict(
      otherDb.contains('No drinking'),
      me.habits.drinking != 'Never',
      'Drinking preference mismatch',
    );

    checkConflict(
      myDb.contains('Strictly vegetarian'),
      other.habits.food == 'Non-veg' || other.habits.food == 'Eggetarian',
      'Food preference mismatch',
    );
    checkConflict(
      otherDb.contains('Strictly vegetarian'),
      me.habits.food == 'Non-veg' || me.habits.food == 'Eggetarian',
      'Food preference mismatch',
    );

    checkConflict(
      myDb.contains('No pets'),
      other.habits.pets == 'Loves pets',
      'Pets preference mismatch',
    );
    checkConflict(
      otherDb.contains('No pets'),
      me.habits.pets == 'Loves pets',
      'Pets preference mismatch',
    );

    checkConflict(
      myDb.contains('No overnight guests'),
      other.habits.guests == 'Frequently',
      'Guest policy mismatch',
    );
    checkConflict(
      otherDb.contains('No overnight guests'),
      me.habits.guests == 'Frequently',
      'Guest policy mismatch',
    );

    checkConflict(
      myDb.contains('Tidy common areas'),
      other.habits.cleanliness == 'Relaxed',
      'Cleanliness mismatch',
    );
    checkConflict(
      otherDb.contains('Tidy common areas'),
      me.habits.cleanliness == 'Relaxed',
      'Cleanliness mismatch',
    );

    final comparisons = <HabitComparison>[
      _cmp(
        'Sleep',
        me.habits.sleepTime,
        other.habits.sleepTime,
        HabitOptions.sleepTimes,
        false,
      ),
      _cmp(
        'Cleanliness',
        me.habits.cleanliness,
        other.habits.cleanliness,
        HabitOptions.cleanliness,
        conflicts.any((c) => c.contains('Cleanliness')),
      ),
      _cmp(
        'Food',
        me.habits.food,
        other.habits.food,
        HabitOptions.foods,
        conflicts.any((c) => c.contains('Food')),
      ),
      _cmp(
        'Smoking',
        me.habits.smoking,
        other.habits.smoking,
        HabitOptions.smoking,
        conflicts.any((c) => c.contains('Smoking')),
      ),
      _cmp(
        'Drinking',
        me.habits.drinking,
        other.habits.drinking,
        HabitOptions.drinking,
        conflicts.any((c) => c.contains('Drinking')),
      ),
      _cmp(
        'Pets',
        me.habits.pets,
        other.habits.pets,
        HabitOptions.pets,
        conflicts.any((c) => c.contains('Pets')),
      ),
      _cmp(
        'Guests',
        me.habits.guests,
        other.habits.guests,
        HabitOptions.guests,
        conflicts.any((c) => c.contains('Guest')),
      ),
      _cmp(
        'Work',
        me.habits.workTiming,
        other.habits.workTiming,
        HabitOptions.workTimings,
        false,
      ),
    ];

    const weights = [1.2, 1.4, 1.1, 1.4, 1.0, 0.9, 1.0, 1.0];
    double weightedSum = 0;
    double totalWeight = 0;

    for (var i = 0; i < comparisons.length; i++) {
      weightedSum += comparisons[i].score * weights[i];
      totalWeight += weights[i];
    }

    var rawScore = ((weightedSum / totalWeight) * 100).round();
    if (conflicts.isNotEmpty) {
      rawScore = (rawScore * 0.55).round().clamp(15, 58);
    }

    return MatchResult(
      score: rawScore.clamp(0, 100),
      hasDealBreakerConflict: conflicts.isNotEmpty,
      conflictReasons: conflicts,
      comparisons: comparisons,
    );
  }

  static HabitComparison _cmp(
    String label,
    String a,
    String b,
    List<String> scale,
    bool conflict,
  ) {
    double score;
    if (a == b) {
      score = 1.0;
    } else if (a == 'Flexible' || b == 'Flexible') {
      score = 0.8;
    } else if (label == 'Food') {
      if ((a == 'Veg' && b == 'Vegan') || (a == 'Vegan' && b == 'Veg')) {
        score = 0.85;
      } else if ((a == 'Eggetarian' && b == 'Veg') ||
          (a == 'Veg' && b == 'Eggetarian')) {
        score = 0.65;
      } else if ((a == 'Non-veg' && b == 'Eggetarian') ||
          (a == 'Eggetarian' && b == 'Non-veg')) {
        score = 0.7;
      } else {
        score = 0.3;
      }
    } else if (label == 'Work') {
      if ((a == 'Hybrid' && (b == '9-6 Office' || b == 'Remote / WFH')) ||
          (b == 'Hybrid' && (a == '9-6 Office' || a == 'Remote / WFH'))) {
        score = 0.8;
      } else if (a == 'Night shift' || b == 'Night shift') {
        score = 0.35;
      } else {
        score = 0.6;
      }
    } else {
      final idxA = scale.indexOf(a);
      final idxB = scale.indexOf(b);
      if (idxA == -1 || idxB == -1) {
        score = 0.5;
      } else {
        final dist = (idxA - idxB).abs();
        score = dist == 1 ? 0.6 : 0.2;
      }
    }

    if (conflict) score = 0.1;

    return HabitComparison(
      label: label,
      myValue: a,
      otherValue: b,
      score: score,
      isDealBreakerConflict: conflict,
    );
  }
}
