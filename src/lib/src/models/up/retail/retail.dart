class Retail {
  final String batchNumber;
  final DateTime receptionDate;
  final String locationId;
  final String idDistributor;
  final String idTradingPartner;
  final String vehicleId;

  const Retail({
    required this.batchNumber,
    required this.receptionDate,
    required this.locationId,
    required this.idDistributor,
    required this.idTradingPartner,
    required this.vehicleId,
  });

  Retail.fromJson(Map<String, dynamic> json)
      : batchNumber = json['batchNumber'] as String,
        receptionDate = DateTime.parse(json['receptionDate'] as String),
        locationId = json['locationId'] as String,
        idDistributor = json['idDistributor'] as String,
        idTradingPartner = json['idTradingPartner'] as String,
        vehicleId = json['vehicleId'] as String;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'batchNumber': batchNumber,
        'receptionDate': receptionDate.toIso8601String(),
        'locationId': locationId,
        'idDistributor': idDistributor,
        'idTradingPartner': idTradingPartner,
        'vehicleId': vehicleId,
      };
}
