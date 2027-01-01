import 'package:flutter_test/flutter_test.dart';

import 'package:flatmate/core/data/indian_cities.dart';
import 'package:flatmate/core/data/sample_data.dart';
import 'package:flatmate/core/utils/match_score.dart';

void main() {
  test('Match score hides deal-breaker conflicts and rewards aligned habits', () {
    final me = SampleData.currentUser;
    final ananya = SampleData.flatmates.firstWhere((p) => p.id == 'u1');
    final kabir = SampleData.flatmates.firstWhere((p) => p.id == 'u4');

    final goodMatch = MatchCalculator.compare(me, ananya);
    final conflictMatch = MatchCalculator.compare(me, kabir);

    expect(goodMatch.hasDealBreakerConflict, isFalse);
    expect(goodMatch.score, greaterThanOrEqualTo(80));
    expect(conflictMatch.hasDealBreakerConflict, isTrue);
    expect(conflictMatch.score, lessThan(goodMatch.score));
  });

  test('IndianCities covers all 28 states and 8 union territories', () {
    final states = IndianCities.all.map((c) => c.state).toSet();
    expect(states.length, 36);
    expect(IndianCities.all.length, greaterThanOrEqualTo(250));
    expect(IndianCities.search('jaipur').first.name, 'Jaipur');
    expect(IndianCities.search('kerala').length, greaterThanOrEqualTo(10));
    expect(IndianCities.coordsFor('Guwahati').$1, closeTo(26.14, 0.1));
  });
}
