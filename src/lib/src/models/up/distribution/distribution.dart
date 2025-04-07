class Distribution {
  final String locationId;
  final String batchNumber;
  final String idDistributor;
  final String idTradingPartner;
  final DateTime? receptionDate;
  final DateTime? transactionDate;
  final double weightPackage;
  final bool transportTemperature;
  final String certifiedBy;
  final String vehicleId;

  const Distribution({
    required this.locationId,
    required this.batchNumber,
    this.idDistributor = "",
    this.idTradingPartner = "",
    this.receptionDate,
    this.transactionDate,
    this.weightPackage = 0,
    this.transportTemperature = false,
    this.certifiedBy = "",
    this.vehicleId = "",
  });

  Distribution.fromJson(Map<String, dynamic> json)
      : batchNumber = json['batchNumber'] as String,
        idDistributor = json['idDistributor'] as String? ?? "",
        idTradingPartner = json['idTradingPartner'] as String? ?? "",
        receptionDate = json['receptionDate'] == null
            ? null
            : DateTime.parse(json['receptionDate'] as String),
        transactionDate = json['transactionDate'] == null
            ? null
            : DateTime.parse(json['transactionDate'] as String),
        weightPackage = (json['weightPackage'] as num?)?.toDouble() ?? 0,
        transportTemperature = json['transportTemperature'] as bool? ?? false,
        certifiedBy = json['certifiedBy'] as String? ?? "",
        vehicleId = json['vehicleId'] as String? ?? "",
        locationId = json['locationId'] as String;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'batchNumber': batchNumber,
        'idDistributor': idDistributor,
        'idTradingPartner': idTradingPartner,
        'receptionDate': receptionDate?.toIso8601String(),
        'transactionDate': transactionDate?.toIso8601String(),
        'weightPackage': weightPackage,
        'transportTemperature': transportTemperature,
        'certifiedBy': certifiedBy,
        'vehicleId': vehicleId,
        'locationId': locationId,
      };
}
