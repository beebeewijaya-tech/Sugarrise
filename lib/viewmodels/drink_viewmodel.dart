import 'package:flutter/foundation.dart';

import '../models/drink.dart';
import '../repositories/drink_repository.dart';

class DrinkViewModel extends ChangeNotifier {
  final _repo = DrinkRepository();
  List<Drink> drinks = [];

  DrinkViewModel() {
    load();
  }

  Future<void> load() async {
    drinks = await _repo.getAll();
    notifyListeners();
  }

  Future<void> add(Drink d) async {
    await _repo.add(d);
    await load();
  }

  Future<void> update(Drink d) async {
    await _repo.update(d);
    await load();
  }

  Future<void> delete(int id) async {
    await _repo.delete(id);
    await load();
  }
}
