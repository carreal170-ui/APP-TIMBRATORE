class Punch {
  int? id;
  DateTime timestamp;
  String kind; // "in" o "out"
  double? latitude;
  double? longitude;

  Punch({
    this.id,
    required this.timestamp,
    required this.kind,
    this.latitude,
    this.longitude,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'timestamp': timestamp.toIso8601String(),
      'kind': kind,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory Punch.fromMap(Map<String, dynamic> m) {
    return Punch(
      id: m['id'] as int?,
      timestamp: DateTime.parse(m['timestamp'] as String),
      kind: m['kind'] as String,
      latitude: m['latitude'] != null ? (m['latitude'] as num).toDouble() : null,
      longitude: m['longitude'] != null ? (m['longitude'] as num).toDouble() : null,
    );
  }
}
