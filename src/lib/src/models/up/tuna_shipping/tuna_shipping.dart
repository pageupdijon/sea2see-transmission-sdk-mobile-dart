class TunaShipping {
  final String packingListNumber;
  final String billOfLadingNumber;
  final String transporterName;
  final String transporterVesselName;
  final String portOfLoading;
  final DateTime dateOfLoading;
  final String portOfDischarge;
  final DateTime dateOfDischarge;
  final String consigneeName;
  final List<String> containerNumbers;
  final String processedProductRowId;

  const TunaShipping({
    required this.packingListNumber,
    required this.billOfLadingNumber,
    required this.transporterName,
    required this.transporterVesselName,
    required this.portOfLoading,
    required this.dateOfLoading,
    required this.portOfDischarge,
    required this.dateOfDischarge,
    required this.consigneeName,
    required this.containerNumbers,
    required this.processedProductRowId,
  });

  TunaShipping.fromJson(Map<String, dynamic> json)
      : packingListNumber = json['packingListNumber'] as String,
        billOfLadingNumber = json['billOfLadingNumber'] as String,
        transporterName = json['transporterName'] as String,
        transporterVesselName = json['transporterVesselName'] as String,
        portOfLoading = json['portOfLoading'] as String,
        dateOfLoading = DateTime.parse(json['dateOfLoading'] as String),
        portOfDischarge = json['portOfDischarge'] as String,
        dateOfDischarge = DateTime.parse(json['dateOfDischarge'] as String),
        consigneeName = json['consigneeName'] as String,
        containerNumbers = List<String>.from(json['containerNumbers'] as List<dynamic>),
        processedProductRowId = json['processedProductRowId'] as String;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'packingListNumber': packingListNumber,
    'billOfLadingNumber': billOfLadingNumber,
    'transporterName': transporterName,
    'transporterVesselName': transporterVesselName,
    'portOfLoading': portOfLoading,
    'dateOfLoading': dateOfLoading.toIso8601String(),
    'portOfDischarge': portOfDischarge,
    'dateOfDischarge': dateOfDischarge.toIso8601String(),
    'consigneeName': consigneeName,
    'containerNumbers': containerNumbers,
    'processedProductRowId': processedProductRowId,
  };
}