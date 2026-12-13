// Unit tests for RiskEngine, the logic that decides if a diabetic user
// can drink an instant drink right now. Each test uses Arrange - Act - Assert.

import 'package:flutter_test/flutter_test.dart';
import 'package:sugarise/models/drink.dart';
import 'package:sugarise/models/drink_log.dart';
import 'package:sugarise/models/risk_engine.dart';

void main() {
  // Fixed time so the result does not depend on when the test runs
  final now = DateTime(2026, 1, 1, 12);

  test('remaining budget only counts drinks from the last 24 hours', () {
    // Arrange: 40g drunk 25h ago (expired) and 15g drunk 2h ago
    final logs = [
      DrinkLog(drinkName: 'a', sugarG: 40, time: now.subtract(const Duration(hours: 25))),
      DrinkLog(drinkName: 'b', sugarG: 15, time: now.subtract(const Duration(hours: 2))),
    ];

    // Act
    final left = RiskEngine.remaining(logs, now);

    // Assert: 50g budget - 15g = 35g
    expect(left, 35);
  });

  test('verdict is AMAN for a low sugar drink', () {
    // Arrange
    final drink = Drink(name: 'tea', volumeMl: 250, sugarG: 5, carbsG: 10, gi: 50);

    // Act
    final result = RiskEngine.check(drink, [], null, now);

    // Assert
    expect(result.verdict, Verdict.aman);
  });

  test('verdict is BATASI when glycemic load is 11 or more', () {
    // Arrange: GL = 50 x 30 / 100 = 15
    final drink = Drink(name: 'coffee', volumeMl: 250, sugarG: 15, carbsG: 30, gi: 50);

    // Act
    final result = RiskEngine.check(drink, [], null, now);

    // Assert
    expect(result.verdict, Verdict.batasi);
  });

  test('verdict is TUNDA when the budget left is not enough', () {
    // Arrange: 45g drunk 2h ago, only 5g left, drink has 20g sugar
    final logs = [
      DrinkLog(drinkName: 'a', sugarG: 45, time: now.subtract(const Duration(hours: 2))),
    ];
    final drink = Drink(name: 'juice', volumeMl: 250, sugarG: 20, carbsG: 20, gi: 50);

    // Act
    final result = RiskEngine.check(drink, logs, null, now);

    // Assert: wait until the 45g log leaves the 24h window (22h from now)
    expect(result.verdict, Verdict.tunda);
    expect(result.canDrinkAt, now.add(const Duration(hours: 22)));
  });

  test('verdict is HINDARI when the drink is over the 50g budget', () {
    // Arrange
    final drink = Drink(name: 'boba', volumeMl: 500, sugarG: 60, carbsG: 60, gi: 50);

    // Act
    final result = RiskEngine.check(drink, [], null, now);

    // Assert
    expect(result.verdict, Verdict.hindari);
  });
}
