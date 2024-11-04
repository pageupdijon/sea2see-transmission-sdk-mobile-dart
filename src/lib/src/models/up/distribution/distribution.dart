class Distribution {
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
}
