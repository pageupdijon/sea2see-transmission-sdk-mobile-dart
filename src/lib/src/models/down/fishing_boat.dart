class FishingBoat {
  final String rowId;
  final String name;

  FishingBoat({
    required this.rowId,
    required this.name,
  });

  factory FishingBoat.fromJson(Map<String, dynamic> json) {
    return FishingBoat(
      rowId: json['rowId'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'rowId': rowId,
    'name': name,
  };
}