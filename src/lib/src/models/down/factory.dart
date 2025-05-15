class Factory {
  final String rowId;
  final String name;

  Factory({
    required this.rowId,
    required this.name,
  });

  factory Factory.fromJson(Map<String, dynamic> json) {
    return Factory(
      rowId: json['rowId'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'rowId': rowId,
    'name': name,
  };
}