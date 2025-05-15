class Vessel {
  final String rowId;
  final String name;

  Vessel({
    required this.rowId,
    required this.name,
  });

  factory Vessel.fromJson(Map<String, dynamic> json) {
    return Vessel(
      rowId: json['rowId'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'rowId': rowId,
    'name': name,
  };
}