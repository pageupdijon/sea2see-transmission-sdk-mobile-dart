import 'package:sea2see_transmission/src/models/models.dart';

class PackingList {
  final String packingListNumber;
  final List<String> batchNumbers;
  final List<Map<String, String>> batchQuantities;
  final DateTime dateOfShipment;
  final String containerNumber;
  final List<Canning>? canningList;

  const PackingList({
    required this.packingListNumber,
    required this.batchNumbers,
    required this.batchQuantities,
    required this.dateOfShipment,
    required this.containerNumber,
    this.canningList,
  });

  PackingList.fromJson(Map<String, dynamic> json)
      : packingListNumber = json['packingListNumber'] as String,
        batchNumbers = List<String>.from(json['batchNumbers'] as List<dynamic>),
        batchQuantities = (json['batchQuantities'] as List<dynamic>)
            .map((e) => Map<String, String>.from(e as Map))
            .toList(),
        dateOfShipment = DateTime.parse(json['dateOfShipment'] as String),
        containerNumber = json['containerNumber'] as String,
        canningList = (json['canningList'] as List<dynamic>?)
            ?.map((e) => Canning.fromJson(e as Map<String, dynamic>))
            .toList();

  Map<String, dynamic> toJson() => <String, dynamic>{
    'packingListNumber': packingListNumber,
    'batchNumbers': batchNumbers,
    'batchQuantities': batchQuantities,
    'dateOfShipment': dateOfShipment.toIso8601String(),
    'containerNumber': containerNumber,
    'canningList': canningList?.map((e) => e.toJson()).toList(),
  };
}