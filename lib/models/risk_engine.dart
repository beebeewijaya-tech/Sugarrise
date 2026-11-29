import 'drink.dart';
import 'drink_log.dart';
import 'glucose_reading.dart';

enum Verdict { aman, batasi, tunda, hindari }

class RiskResult {
  final Verdict verdict;
  final String reason;
  final DateTime? canDrinkAt;

  RiskResult(this.verdict, this.reason, {this.canDrinkAt});
}

class RiskEngine {
  static const dailyBudgetG = 50.0; // Permenkes 30/2013
  static const window = Duration(hours: 24);

  // usedSugar is for sum sugar in the last 24 hours
  static double usedSugar(List<DrinkLog> logs, DateTime now) => logs
      .where((l) => now.difference(l.time) < window)
      .fold(0.0, (sum, l) => sum + l.sugarG);

  // remaining is for calculate sugar budget left
  static double remaining(List<DrinkLog> logs, DateTime now) =>
      (dailyBudgetG - usedSugar(logs, now)).clamp(0, dailyBudgetG);

  // freeAt is for find when enough budget refills for this sugar
  static DateTime? freeAt(double sugarG, List<DrinkLog> logs, DateTime now) {
    if (sugarG > dailyBudgetG) return null;
    var left = remaining(logs, now);
    if (sugarG <= left) return now;
    final active = logs.where((l) => now.difference(l.time) < window).toList()
      ..sort((a, b) => a.time.compareTo(b.time));
    for (final l in active) {
      left += l.sugarG;
      if (sugarG <= left) return l.time.add(window);
    }
    return null;
  }

  // check is for decide the verdict of a drink
  static RiskResult check(
    Drink drink,
    List<DrinkLog> logs,
    GlucoseReading? last,
    DateTime now,
  ) {
    final gl = drink.glycemicLoad;
    final recent = last != null && now.difference(last.time).inHours < 4;
    final high = recent && last.mgdl > 180;

    if (drink.sugarG > dailyBudgetG) {
      return RiskResult(Verdict.hindari,
          '${drink.sugarG}g sugar is over the 50g daily budget');
    }
    if (high && gl >= 20) {
      return RiskResult(Verdict.hindari,
          'glucose ${last.mgdl} mg/dL and GL ${gl.toStringAsFixed(0)} is too high');
    }
    final at = freeAt(drink.sugarG, logs, now)!;
    if (at.isAfter(now)) {
      return RiskResult(Verdict.tunda,
          'only ${remaining(logs, now).toStringAsFixed(0)}g budget left',
          canDrinkAt: at);
    }
    if (high) {
      return RiskResult(Verdict.tunda,
          'glucose ${last.mgdl} mg/dL, wait until it is below 180',
          canDrinkAt: last.time.add(const Duration(hours: 4)));
    }
    if (gl >= 11) {
      return RiskResult(Verdict.batasi,
          'GL ${gl.toStringAsFixed(0)} is medium/high, drink half');
    }
    return RiskResult(Verdict.aman, 'GL ${gl.toStringAsFixed(0)} is low');
  }
}
