import 'dart:convert';
import 'package:sea2see_transmission/sea2see_transmission.dart';
import 'package:collection/collection.dart';

class DistributionDown {
  final BaseFishPart? freshFishWhole;
  final BaseMarketableSizeRange? marketableSizeRange;
  final List<MaterialOfPackaging>? materialOfPackaging;
  final bool? isTemperatureDuringTransportBetween0and2;
  final FreshnessGrade? freshnessGrade;
  final double? boxNetWeight;
  final int? pieces;
  final DateTime? arrivalDate;
  final DateTime? departureDate;
  final DateTime? bestBeforeDate;
  final String? certifiedBy;
  final PackagingDown packagingInfo;

  const DistributionDown({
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
    required this.packagingInfo,
  });

  factory DistributionDown.fromJson(String result, String originalBatchNumber) {
    final Map<String, dynamic> resultJson = jsonDecode(result);
    final attributes = resultJson['data']?['asset']?['attributes'];
    final lotLifecycle = resultJson['data']?['lotLifecycle'];

    String? certifiedBy;
    String? arrivalDate;
    String? departureDate;
    String? freshFishWhole;
    String? bestBeforeDate;
    String? freshnessGrade;
    int? boxNetWeight;
    List<dynamic>? materialOfPackaging;
    String? marketableSizeRange;
    bool? isTemperatureDuringTransportBetween0and2;
    int? pieces;

    if (lotLifecycle != null) {
      for (var event in lotLifecycle) {
        try {
          if (event['eventActivity'] != "packing") {
            continue;
          }
          if (event['eventStep'] == 'commissioning') {
            pieces =
                event['eventAttributes']?["properties"]?['pieces'] ?? pieces;
            certifiedBy = event['eventAttributes']?["properties"]
                    ?['certifiedBy'] ??
                certifiedBy;
            arrivalDate = event['eventTime'] ?? arrivalDate;
          } else if (event['eventStep'] == 'shipping') {
            departureDate = event['eventTime'] ?? departureDate;
            isTemperatureDuringTransportBetween0and2 = event['eventAttributes']
                    ?['isTemperatureOfTransportBetween0and2'] ??
                isTemperatureDuringTransportBetween0and2;
          }
        } catch (e) {
          print('Error processing event: ${e.toString()}');
          // Continue to the next event if there's an error
        }
      }
    }
    final marketableList = [
      ...HeavyMarketableSizeRange.values as List<BaseMarketableSizeRange>,
      ...LightMarketableSizeRange.values as List<BaseMarketableSizeRange>,
    ];

    final fishPartList = [
      ...WholeFishPart.values as List<BaseFishPart>,
      ...CutFishPart.values as List<BaseFishPart>,
    ];

    try {
      freshFishWhole = attributes?['part'] ?? attributes;
      bestBeforeDate = attributes?['bestBeforeDate'] ?? bestBeforeDate;
      freshnessGrade = attributes?['freshnessGrade'] ?? freshnessGrade;
      boxNetWeight = attributes?['boxNetWeight(KG)'] ?? boxNetWeight;
      marketableSizeRange =
          attributes?['marketableSize(G)'] ?? marketableSizeRange;
      materialOfPackaging =
          attributes?['materialsOfPackaging'][0] ?? materialOfPackaging;
    } catch (e) {
      print('Error processing trade item attributes: ${e.toString()}');
    }

    return DistributionDown(
      certifiedBy: certifiedBy,
      arrivalDate: arrivalDate != null ? DateTime.parse(arrivalDate) : null,
      departureDate:
          departureDate != null ? DateTime.parse(departureDate) : null,
      freshFishWhole: fishPartList.firstWhereOrNull(
        (element) => element.label == freshFishWhole,
      ),
      bestBeforeDate:
          bestBeforeDate != null ? DateTime.parse(bestBeforeDate) : null,
      freshnessGrade: FreshnessGrade.values
          .firstWhereOrNull((element) => element.label == freshnessGrade),
      boxNetWeight: boxNetWeight?.toDouble() ?? 0,
      materialOfPackaging: materialOfPackaging
          ?.map((e) => MaterialOfPackaging.values
              .firstWhere((element) => element.label == e as String))
          .toList(),
      marketableSizeRange: marketableList
          .firstWhereOrNull((element) => element.value == marketableSizeRange),
      isTemperatureDuringTransportBetween0and2:
          isTemperatureDuringTransportBetween0and2,
      pieces: pieces,
      packagingInfo: PackagingDown.fromJson(result, originalBatchNumber),
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'certifiedBy': certifiedBy,
        'arrivalDate': arrivalDate,
        'departureDate': departureDate,
        'freshFishWhole': freshFishWhole,
        'bestBeforeDate': bestBeforeDate,
        'freshnessGrade': freshnessGrade,
        'boxNetWeight': boxNetWeight,
        'materialOfPackaging': materialOfPackaging,
        'marketableSizeRange': marketableSizeRange,
        'isTemperatureDuringTransportBetween0and2':
            isTemperatureDuringTransportBetween0and2,
        'pieces': pieces,
        'packagingInfo': packagingInfo,
      };
}
