import 'package:sea2see_transmission/src/models/models.dart';

class FishAcquisition {
  final String batchNumber;
  final FishProduct fishProduct;
  final double fishWeight;
  final DateTime dateOfIssue;
  final FishingBoat fishingBoat;
  final DateTime dateOfLanding;
  final String countryOfFishing;
  final String faoCatchArea;
  final String conservationMode;
  final String catchCertificateNumber;
  final String certificateOfOriginNumber;
  final Factory? factory;
  final String annex;

  const FishAcquisition({
    required this.batchNumber,
    required this.fishProduct,
    required this.fishWeight,
    required this.dateOfIssue,
    required this.fishingBoat,
    required this.dateOfLanding,
    required this.countryOfFishing,
    required this.faoCatchArea,
    required this.conservationMode,
    required this.catchCertificateNumber,
    required this.certificateOfOriginNumber,
    required this.factory,
    required this.annex,
  });

  FishAcquisition.fromJson(Map<String, dynamic> json)
    : batchNumber = json['batchNumber'] as String,
      fishProduct = FishProduct.fromJson(
        json['fishProduct'] as Map<String, dynamic>,
      ),
      fishWeight = (json['fishWeight'] as num).toDouble(),
      dateOfIssue = DateTime.parse(json['dateOfIssue'] as String),
      fishingBoat = FishingBoat.fromJson(
        json['fishingBoat'] as Map<String, dynamic>,
      ),
      dateOfLanding = DateTime.parse(json['dateOfLanding'] as String),
      countryOfFishing = json['countryOfFishing'] as String,
      faoCatchArea = json['faoCatchArea'] as String,
      conservationMode = json['conservationMode'] as String,
      catchCertificateNumber = json['catchCertificateNumber'] as String,
      certificateOfOriginNumber = json['certificateOfOriginNumber'] as String,
      factory =
          json['factory'] != null
              ? Factory.fromJson(json['factory'] as Map<String, dynamic>)
              : null,
      annex = json['annex'] as String;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'batchNumber': batchNumber,
    'fishProduct': fishProduct.toJson(),
    'fishWeight': fishWeight,
    'dateOfIssue': dateOfIssue.toIso8601String(),
    'fishingBoat': fishingBoat.toJson(),
    'dateOfLanding': dateOfLanding.toIso8601String(),
    'countryOfFishing': countryOfFishing,
    'faoCatchArea': faoCatchArea,
    'conservationMode': conservationMode,
    'catchCertificateNumber': catchCertificateNumber,
    'certificateOfOriginNumber': certificateOfOriginNumber,
    'factory': factory?.toJson(),
    'annex': annex,
  };
}
