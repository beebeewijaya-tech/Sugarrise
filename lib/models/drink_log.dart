class DrinkLog {
  final int? id;
  final String drinkName;
  final double sugarG;
  final DateTime time;

  DrinkLog({
    this.id,
    required this.drinkName,
    required this.sugarG,
    required this.time,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'drink_name': drinkName,
        'sugar_g': sugarG,
        'time': time.millisecondsSinceEpoch,
      };

  factory DrinkLog.fromMap(Map<String, dynamic> m) => DrinkLog(
        id: m['id'],
        drinkName: m['drink_name'],
        sugarG: (m['sugar_g'] as num).toDouble(),
        time: DateTime.fromMillisecondsSinceEpoch(m['time']),
      );
}
