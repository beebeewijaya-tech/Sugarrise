import 'package:flutter/foundation.dart';

import '../models/drink.dart';
import '../models/drink_log.dart';
import '../models/glucose_reading.dart';
import '../models/risk_engine.dart';
import '../repositories/drink_log_repository.dart';

class LogViewModel extends ChangeNotifier {
  final _repo = DrinkLogRepository();
  List<DrinkLog> logs = [];

  LogViewModel() {
    load();
  }

  // recent is for logs in the last 24 hours
  List<DrinkLog> get recent => logs
      .where((l) => DateTime.now().difference(l.time) < RiskEngine.window)
      .toList();

  double get remaining => RiskEngine.remaining(logs, DateTime.now());

  // advise is for get banner message
  List<Advice> advise(GlucoseReading? last) =>
      RiskEngine.advise(logs, last, DateTime.now());

  // check is for get verdict of the drink
  RiskResult check(Drink d, GlucoseReading? last) =>
      RiskEngine.check(d, logs, last, DateTime.now());

  Future<void> load() async {
    logs = await _repo.getAll();
    notifyListeners();
  }

  Future<void> add(Drink d) async {
    await _repo.add(DrinkLog(drinkName: d.name, sugarG: d.sugarG, time: DateTime.now()));
    await load();
  }

  Future<void> update(DrinkLog l, Drink d) async {
    await _repo.update(DrinkLog(id: l.id, drinkName: d.name, sugarG: d.sugarG, time: l.time));
    await load();
  }

  Future<void> delete(int id) async {
    await _repo.delete(id);
    await load();
  }
}
