import '../models/drink.dart';
import 'db.dart';

class DrinkRepository {
  Future<List<Drink>> getAll() async {
    final db = await AppDb.open();
    final rows = await db.query('drinks', orderBy: 'name');
    return rows.map(Drink.fromMap).toList();
  }

  Future<int> add(Drink d) async {
    final db = await AppDb.open();
    return db.insert('drinks', d.toMap()..remove('id'));
  }

  Future<void> update(Drink d) async {
    final db = await AppDb.open();
    await db.update('drinks', d.toMap(), where: 'id = ?', whereArgs: [d.id]);
  }

  Future<void> delete(int id) async {
    final db = await AppDb.open();
    await db.delete('drinks', where: 'id = ?', whereArgs: [id]);
  }
}
