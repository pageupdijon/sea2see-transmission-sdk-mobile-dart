class TransportCompany {
  final String rowId;
  final String name;

  TransportCompany({
    required this.rowId,
    required this.name,
  });

  factory TransportCompany.fromJson(Map<String, dynamic> json) {
    return TransportCompany(
      rowId: json['rowId'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'rowId': rowId,
    'name': name,
  };
}