import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDb {
  static Database? _db;

  // open is for get the database, create it on first run
  static Future<Database> open() async {
    return _db ??= await openDatabase(
      join(await getDatabasesPath(), 'sugarise.db'),
      version: 1,
      onCreate: (db, _) async {
        await db.execute('CREATE TABLE drinks(id INTEGER PRIMARY KEY, name TEXT, volume_ml INTEGER, sugar_g REAL, carbs_g REAL, gi INTEGER)');
        await db.execute('CREATE TABLE drink_logs(id INTEGER PRIMARY KEY, drink_name TEXT, sugar_g REAL, time INTEGER)');
        await db.execute('CREATE TABLE readings(id INTEGER PRIMARY KEY, mgdl INTEGER, time INTEGER)');
        for (final d in _seed) {
          await db.insert('drinks', d);
        }
      },
    );
  }

  // ponytail: rough sample values, replace with real label data
  static const _seed = [
    {'name': 'Pocari Sweat 500ml', 'volume_ml': 500, 'sugar_g': 32.0, 'carbs_g': 33.0, 'gi': 85},
    {'name': 'Teh Pucuk 350ml', 'volume_ml': 350, 'sugar_g': 18.0, 'carbs_g': 18.0, 'gi': 70},
    {'name': 'Good Day Cappuccino 250ml', 'volume_ml': 250, 'sugar_g': 20.0, 'carbs_g': 24.0, 'gi': 50},
    {'name': 'Nescafe Original 220ml', 'volume_ml': 220, 'sugar_g': 16.0, 'carbs_g': 19.0, 'gi': 45},
  ];
}
