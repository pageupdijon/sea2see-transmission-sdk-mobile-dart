class Retail {
  final String batchNumber;
  final DateTime receptionDate;
  final double boxNetWeight;

  const Retail({
    required this.batchNumber,
    required this.receptionDate,
    required this.boxNetWeight,
  });

  Retail.fromJson(Map<String, dynamic> json)
      : batchNumber = json['batchNumber'] as String,
        receptionDate = DateTime.parse(json['receptionDate'] as String),
        boxNetWeight = (json['boxNetWeight'] as num).toDouble();

  Map<String, dynamic> toJson() => <String, dynamic>{
        'batchNumber': batchNumber,
        'receptionDate': receptionDate.toIso8601String(),
        'boxNetWeight': boxNetWeight,
      };
}
