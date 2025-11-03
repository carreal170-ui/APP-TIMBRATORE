class Transfer {
  int? id;
  String type; // Cliente, Corso, Cantiere, Altro...
  DateTime start;
  DateTime end;
  String location;
  String? notes;

  // nuovi campi per condizioni
  bool over200km;
  bool under200km;
  bool before7;
  bool after20;
  bool overnight;

  Transfer({
    this.id,
    required this.type,
    required this.start,
    required this.end,
    required this.location,
    this.notes,
    this.over200km = false,
    this.under200km = false,
    this.before7 = false,
    this.after20 = false,
    this.overnight = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'start': start.toIso8601String(),
      'end': end.toIso8601String(),
      'location': location,
      'notes': notes,
      'over200km': over200km ? 1 : 0,
      'under200km': under200km ? 1 : 0,
      'before7': before7 ? 1 : 0,
      'after20': after20 ? 1 : 0,
      'overnight': overnight ? 1 : 0,
    };
  }

  factory Transfer.fromMap(Map<String, dynamic> m) {
    return Transfer(
      id: m['id'] as int?,
      type: m['type'] as String,
      start: DateTime.parse(m['start'] as String),
      end: DateTime.parse(m['end'] as String),
      location: m['location'] as String,
      notes: m['notes'] as String?,
      over200km: (m['over200km'] ?? 0) == 1,
      under200km: (m['under200km'] ?? 0) == 1,
      before7: (m['before7'] ?? 0) == 1,
      after20: (m['after20'] ?? 0) == 1,
      overnight: (m['overnight'] ?? 0) == 1,
    );
  }
}
