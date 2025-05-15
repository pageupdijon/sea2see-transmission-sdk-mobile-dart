class PortOfDischarge {
  final String rowId;
  final String name;

  PortOfDischarge({
    required this.rowId,
    required this.name,
  });

  factory PortOfDischarge.fromJson(Map<String, dynamic> json) {
    return PortOfDischarge(
      rowId: json['rowId'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'rowId': rowId,
    'name': name,
  };
}