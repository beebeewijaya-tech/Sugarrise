import 'package:flutter_test/flutter_test.dart';
import 'package:sugarise/models/drink.dart';
import 'package:sugarise/models/drink_log.dart';
import 'package:sugarise/models/risk_engine.dart';

void main() {
  final now = DateTime(2026, 1, 1, 12);

  test('verdict', () {
    final low = Drink(name: 'a', volumeMl: 250, sugarG: 5, carbsG: 10, gi: 50);
    final big = Drink(name: 'b', volumeMl: 250, sugarG: 60, carbsG: 60, gi: 50);
    expect(RiskEngine.check(low, [], null, now).verdict, Verdict.aman);
    expect(RiskEngine.check(big, [], null, now).verdict, Verdict.hindari);
  });

  test('budget', () {
    final old = DrinkLog(drinkName: 'a', sugarG: 40, time: now.subtract(const Duration(hours: 25)));
    final fresh = DrinkLog(drinkName: 'a', sugarG: 40, time: now.subtract(const Duration(hours: 2)));
    expect(RiskEngine.remaining([old], now), 50);
    expect(RiskEngine.remaining([fresh], now), 10);
    expect(RiskEngine.remaining([fresh, fresh], now), -30);
    expect(RiskEngine.advise([fresh, fresh], null, now).first.title, 'Over limit by 30g');
  });
}
