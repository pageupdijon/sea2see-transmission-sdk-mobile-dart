class Consignee {
  final String rowId;
  final String name;

  Consignee({
    required this.rowId,
    required this.name,
  });

  factory Consignee.fromJson(Map<String, dynamic> json) {
    return Consignee(
      rowId: json['rowId'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'rowId': rowId,
    'name': name,
  };
}