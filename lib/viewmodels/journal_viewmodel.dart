import 'package:flutter/foundation.dart';

import '../models/glucose_reading.dart';
import '../repositories/glucose_repository.dart';

class JournalViewModel extends ChangeNotifier {
  final _repo = GlucoseRepository();
  List<GlucoseReading> readings = [];

  JournalViewModel() {
    load();
  }

  GlucoseReading? get latest => readings.isEmpty ? null : readings.first;

  Future<void> load() async {
    readings = await _repo.getAll();
    notifyListeners();
  }

  Future<void> add(int mgdl) async {
    await _repo.add(GlucoseReading(mgdl: mgdl, time: DateTime.now()));
    await load();
  }

  Future<void> update(GlucoseReading r, int mgdl) async {
    await _repo.update(GlucoseReading(id: r.id, mgdl: mgdl, time: r.time));
    await load();
  }

  Future<void> delete(int id) async {
    await _repo.delete(id);
    await load();
  }
}
