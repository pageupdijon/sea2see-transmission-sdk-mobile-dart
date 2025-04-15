import 'package:sea2see_transmission/src/models/base/base.dart';

class Receiving {
  final DateTime? eventTime;
  final List<QuantityList>? quantityList;
  final List<DestinationList>? destinationList;
  final List<BizTransactionList>? bizTransactionList;
  final Extensions? extensions;
  final String locationId;

  const Receiving({
    required this.eventTime,
    required this.quantityList,
    required this.destinationList,
    required this.bizTransactionList,
    required this.locationId,
    this.extensions,
  });

  Receiving.fromJson(Map<String, dynamic> json)
      : eventTime = DateTime.parse(json['eventTime'] as String),
        quantityList = (json['quantityList'] as List<dynamic>?)
            ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
            .toList(),
        destinationList = (json['destinationList'] as List<dynamic>?)
            ?.map((e) => DestinationList.fromJson(e as Map<String, dynamic>))
            .toList(),
        bizTransactionList = (json['bizTransactionList'] as List<dynamic>?)
            ?.map((e) => BizTransactionList.fromJson(e as Map<String, dynamic>))
            .toList(),
        extensions = json['extensions'] as Extensions?,
        locationId = json['locationId'] as String;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'eventTime': eventTime!.toIso8601String(),
        if (quantityList != null) 'quantityList': quantityList,
        if (destinationList != null) 'destinationList': destinationList,
        if (bizTransactionList != null)
          'bizTransactionList': bizTransactionList,
        if (extensions != null) 'extensions': extensions,
        'locationId': locationId,
      };
}
