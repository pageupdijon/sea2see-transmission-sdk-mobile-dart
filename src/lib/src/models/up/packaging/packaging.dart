import 'package:sea2see_transmission/src/enums/enums.dart';

class Packaging {
  final String defaultBatchNumber;
  final String batchNumber;
  final FreshFishWhole freshFishWhole;
  final MarketableSizeRange marketableSizeRange;
  final List<MaterialOfPackaging> materialOfPackaging;
  final bool isTemperatureDuringTransportBetween0and2;
  final FreshnessGrade freshnessGrade;
  final double boxNetWeight;
  final int pieces;
  final DateTime arrivalDate;
  final DateTime departureDate;
  final DateTime bestBeforeDate;
  final String certifiedBy;

  const Packaging({
    required this.defaultBatchNumber,
    required this.batchNumber,
    required this.freshFishWhole,
    required this.marketableSizeRange,
    required this.materialOfPackaging,
    required this.isTemperatureDuringTransportBetween0and2,
    required this.freshnessGrade,
    required this.boxNetWeight,
    required this.pieces,
    required this.arrivalDate,
    required this.departureDate,
    required this.bestBeforeDate,
    required this.certifiedBy,
  });
}
