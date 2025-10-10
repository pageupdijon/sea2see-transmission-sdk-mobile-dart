class Retail {
  final String batchNumber;
  final DateTime receptionDate;
  final String locationId;
  final String? idDistributor;
  final String? idTradingPartner;
  final String? vehicleId;
  final double? quantity;

  const Retail({
    required this.batchNumber,
    required this.receptionDate,
    required this.locationId,
    this.idDistributor,
    this.idTradingPartner,
    this.vehicleId,
    this.quantity,
  });

  Retail.fromJson(Map<String, dynamic> json)
      : batchNumber = json['batchNumber'] as String,
        receptionDate = DateTime.parse(json['receptionDate'] as String),
        locationId = json['locationId'] as String,
        idDistributor = json['idDistributor'] as String?,
        idTradingPartner = json['idTradingPartner'] as String?,
        vehicleId = json['vehicleId'] as String?,
        quantity = (json['quantity'] as num?)?.toDouble();

  Map<String, dynamic> toJson() => <String, dynamic>{
        'batchNumber': batchNumber,
        'receptionDate': receptionDate.toIso8601String(),
        'locationId': locationId,
        if (idDistributor != null) 'idDistributor': idDistributor,
        if (idTradingPartner != null) 'idTradingPartner': idTradingPartner,
        if (vehicleId != null) 'vehicleId': vehicleId,
        if (quantity != null) 'quantity': quantity,
      };
}
