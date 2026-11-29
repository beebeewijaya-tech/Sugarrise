import '../models/glucose_reading.dart';
import 'db.dart';

class GlucoseRepository {
  Future<List<GlucoseReading>> getAll() async {
    final db = await AppDb.open();
    final rows = await db.query('readings', orderBy: 'time DESC');
    return rows.map(GlucoseReading.fromMap).toList();
  }

  Future<int> add(GlucoseReading r) async {
    final db = await AppDb.open();
    return db.insert('readings', r.toMap()..remove('id'));
  }

  Future<void> update(GlucoseReading r) async {
    final db = await AppDb.open();
    await db.update('readings', r.toMap(), where: 'id = ?', whereArgs: [r.id]);
  }

  Future<void> delete(int id) async {
    final db = await AppDb.open();
    await db.delete('readings', where: 'id = ?', whereArgs: [id]);
  }
}
