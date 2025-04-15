import 'package:sea2see_transmission/src/enums/enums.dart';

final marketableList = [
  ...HeavyMarketableSizeRange.values as List<BaseMarketableSizeRange>,
  ...LightMarketableSizeRange.values as List<BaseMarketableSizeRange>,
];
final fishPartList = [
  ...WholeFishPart.values as List<BaseFishPart>,
  ...CutFishPart.values as List<BaseFishPart>,
];

class Packaging {
  final String defaultBatchNumber;
  final String batchNumber;
  final BaseFishPart freshFishWhole;
  final BaseMarketableSizeRange marketableSizeRange;
  final List<MaterialOfPackaging> materialOfPackaging;
  final bool isTemperatureDuringTransportBetween0and2;
  final FreshnessGrade freshnessGrade;
  final double boxNetWeight;
  final int pieces;
  final DateTime packagingDate;
  final DateTime arrivalDate;
  final DateTime bestBeforeDate;
  final String certifiedBy;
  final String locationId;

  const Packaging({
    required this.locationId,
    required this.defaultBatchNumber,
    required this.batchNumber,
    required this.freshFishWhole,
    required this.marketableSizeRange,
    required this.materialOfPackaging,
    required this.isTemperatureDuringTransportBetween0and2,
    required this.freshnessGrade,
    required this.boxNetWeight,
    required this.pieces,
    required this.packagingDate,
    required this.arrivalDate,
    required this.bestBeforeDate,
    required this.certifiedBy,
  });

  Packaging.fromJson(Map<String, dynamic> json)
      : defaultBatchNumber = json['defaultBatchNumber'] as String,
        batchNumber = json['batchNumber'] as String,
        freshFishWhole = fishPartList
            .firstWhere((e) => e.label == json['freshFishWhole'] as String),
        marketableSizeRange = marketableList.firstWhere(
            (e) => e.label == json['marketableSizeRange'] as String),
        materialOfPackaging = MaterialOfPackaging.values
            .where((material) => (json['materialOfPackaging'] as List<dynamic>)
                .any((e) => e.toString() == material.label))
            .toList(),
        isTemperatureDuringTransportBetween0and2 =
            json['isTemperatureDuringTransportBetween0and2'] as bool,
        freshnessGrade = FreshnessGrade.values
            .firstWhere((e) => e.label == json['freshnessGrade'] as String),
        boxNetWeight = (json['boxNetWeight'] as num).toDouble(),
        pieces = (json['pieces'] as num).toInt(),
        packagingDate = DateTime.parse(json['packagingDate'] as String),
        arrivalDate = DateTime.parse(json['arrivalDate'] as String),
        bestBeforeDate = DateTime.parse(json['bestBeforeDate'] as String),
        certifiedBy = json['certifiedBy'] as String,
        locationId = json['locationId'] as String;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'defaultBatchNumber': defaultBatchNumber,
        'batchNumber': batchNumber,
        'freshFishWhole': freshFishWhole.label,
        'marketableSizeRange': marketableSizeRange.label,
        'materialOfPackaging': materialOfPackaging.map((e) => e.label).toList(),
        'isTemperatureDuringTransportBetween0and2':
            isTemperatureDuringTransportBetween0and2,
        'freshnessGrade': freshnessGrade.label,
        'boxNetWeight': boxNetWeight,
        'pieces': pieces,
        'packagingDate': packagingDate.toIso8601String(),
        'arrivalDate': arrivalDate.toIso8601String(),
        'bestBeforeDate': bestBeforeDate.toIso8601String(),
        'certifiedBy': certifiedBy,
        'locationId': locationId,
      };
}
