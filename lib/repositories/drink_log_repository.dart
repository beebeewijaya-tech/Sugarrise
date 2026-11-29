import '../models/drink_log.dart';
import 'db.dart';

class DrinkLogRepository {
  Future<List<DrinkLog>> getAll() async {
    final db = await AppDb.open();
    final rows = await db.query('drink_logs', orderBy: 'time DESC');
    return rows.map(DrinkLog.fromMap).toList();
  }

  Future<int> add(DrinkLog l) async {
    final db = await AppDb.open();
    return db.insert('drink_logs', l.toMap()..remove('id'));
  }

  Future<void> update(DrinkLog l) async {
    final db = await AppDb.open();
    await db.update('drink_logs', l.toMap(), where: 'id = ?', whereArgs: [l.id]);
  }

  Future<void> delete(int id) async {
    final db = await AppDb.open();
    await db.delete('drink_logs', where: 'id = ?', whereArgs: [id]);
  }
}
