import 'package:sea2see_transmission/src/models/base/base.dart';

class Fishing {
  final DateTime? eventTime;
  final List<QuantityList>? quantityList;
  final String? bizLocation;
  final String? readPoint;
  final String fishingMethod;
  final String typeOfBait;
  final String species;
  final String speciesPart;
  final String? tripId;

  const Fishing({
    required this.eventTime,
    required this.quantityList,
    required this.bizLocation,
    required this.readPoint,
    required this.fishingMethod,
    required this.typeOfBait,
    required this.species,
    required this.speciesPart,
    required this.tripId,
  });

  Fishing.fromJson(Map<String, dynamic> json)
      : eventTime = json['eventTime'] == null
            ? null
            : DateTime.parse(json['eventTime'] as String),
        quantityList = (json['quantityList'] as List<dynamic>?)
            ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
            .toList(),
        bizLocation = json['bizLocation'] as String?,
        readPoint = json['readPoint'] as String?,
        fishingMethod = json['fishingMethod'] as String,
        typeOfBait = json['typeOfBait'] as String,
        species = json['species'] as String,
        speciesPart = json['speciesPart'] as String,
        tripId = json['tripId'] as String;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'eventTime': eventTime?.toIso8601String(),
        'quantityList': quantityList,
        'bizLocation': bizLocation,
        'readPoint': readPoint,
        'fishingMethod': fishingMethod,
        'typeOfBait': typeOfBait,
        'species': species,
        'speciesPart': speciesPart,
        'tripId': tripId,
      };
}
