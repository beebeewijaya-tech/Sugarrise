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

class Advice {
  final bool danger;
  final String title;
  final String text;

  Advice(this.danger, this.title, this.text);
}

class RiskEngine {
  static const dailyBudgetG = 50.0; // Permenkes 30/2013
  static const window = Duration(hours: 24);

  // usedSugar is for sum sugar in the last 24 hours
  static double usedSugar(List<DrinkLog> logs, DateTime now) => logs
      .where((l) => now.difference(l.time) < window)
      .fold(0.0, (sum, l) => sum + l.sugarG);

  // remaining is for calculate sugar budget left, minus means over limit
  static double remaining(List<DrinkLog> logs, DateTime now) =>
      dailyBudgetG - usedSugar(logs, now);

  // advise is for get banner message from budget and glucose
  static List<Advice> advise(List<DrinkLog> logs, GlucoseReading? last, DateTime now) {
    final left = remaining(logs, now);
    final list = <Advice>[];
    if (left < 0) {
      list.add(Advice(true, 'Over limit by ${(-left).toStringAsFixed(0)}g',
          'Stop sweet drinks, drink water. Budget back to 0 at ${_hm(freeAt(0, logs, now)!)}'));
    } else if (left < 10) {
      list.add(Advice(false, 'Almost out, ${left.toStringAsFixed(0)}g left',
          'Choose water or sugar free drink for now'));
    }
    if (last != null && now.difference(last.time).inHours < 4) {
      if (last.mgdl > 180) {
        list.add(Advice(true, 'Blood sugar high (${last.mgdl} mg/dL)',
            'Avoid sugar, drink water, check again in 2 hours'));
      } else if (last.mgdl < 70) {
        list.add(Advice(true, 'Blood sugar low (${last.mgdl} mg/dL)',
            'Take 15g fast sugar now, check again in 15 minutes'));
      }
    }
    return list;
  }

  static String _hm(DateTime t) =>
      '${t.day}/${t.month} ${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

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
      final left = remaining(logs, now);
      return RiskResult(Verdict.tunda,
          left < 0
              ? 'already over limit by ${(-left).toStringAsFixed(0)}g'
              : 'only ${left.toStringAsFixed(0)}g budget left',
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
