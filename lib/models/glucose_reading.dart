class GlucoseReading {
  final int? id;
  final int mgdl;
  final DateTime time;

  GlucoseReading({this.id, required this.mgdl, required this.time});

  // isValid is for check the value is in 20-600 mg/dL
  static bool isValid(int mgdl) => mgdl >= 20 && mgdl <= 600;

  Map<String, dynamic> toMap() => {
        'id': id,
        'mgdl': mgdl,
        'time': time.millisecondsSinceEpoch,
      };

  factory GlucoseReading.fromMap(Map<String, dynamic> m) => GlucoseReading(
        id: m['id'],
        mgdl: m['mgdl'],
        time: DateTime.fromMillisecondsSinceEpoch(m['time']),
      );
}
