class Retail {
  final String batchNumber;
  final DateTime receptionDate;
  final String locationId;

  const Retail({
    required this.batchNumber,
    required this.receptionDate,
    required this.locationId,
  });

  Retail.fromJson(Map<String, dynamic> json)
      : batchNumber = json['batchNumber'] as String,
        receptionDate = DateTime.parse(json['receptionDate'] as String),
        locationId = json['locationId'] as String;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'batchNumber': batchNumber,
        'receptionDate': receptionDate.toIso8601String(),
        'locationId': locationId,
      };
}
