class PortOfLoading {
  final String rowId;
  final String name;

  PortOfLoading({
    required this.rowId,
    required this.name,
  });

  factory PortOfLoading.fromJson(Map<String, dynamic> json) {
    return PortOfLoading(
      rowId: json['rowId'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'rowId': rowId,
    'name': name,
  };
}