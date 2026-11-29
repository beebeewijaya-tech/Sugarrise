class Drink {
  final int? id;
  final String name;
  final int volumeMl;
  final double sugarG;
  final double carbsG;
  final int gi;

  Drink({
    this.id,
    required this.name,
    required this.volumeMl,
    required this.sugarG,
    required this.carbsG,
    required this.gi,
  });

  // glycemicLoad is for calculate GL = GI x carbs / 100
  double get glycemicLoad => gi * carbsG / 100;

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'volume_ml': volumeMl,
        'sugar_g': sugarG,
        'carbs_g': carbsG,
        'gi': gi,
      };

  factory Drink.fromMap(Map<String, dynamic> m) => Drink(
        id: m['id'],
        name: m['name'],
        volumeMl: m['volume_ml'],
        sugarG: (m['sugar_g'] as num).toDouble(),
        carbsG: (m['carbs_g'] as num).toDouble(),
        gi: m['gi'],
      );
}
