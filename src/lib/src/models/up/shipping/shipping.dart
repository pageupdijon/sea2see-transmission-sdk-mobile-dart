import 'package:sea2see_transmission/src/models/base/base.dart';

class Shipping {
  final DateTime? eventTime;
  final List<QuantityList>? quantityList;
  final List<DestinationList>? destinationList;
  final List<BizTransactionList>? bizTransactionList;
  final String locationId;

  const Shipping({
    required this.eventTime,
    required this.quantityList,
    required this.destinationList,
    required this.bizTransactionList,
    required this.locationId,
  });

  Shipping.fromJson(Map<String, dynamic> json)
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
        locationId = json['locationId'] as String;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'eventTime': eventTime!.toIso8601String(),
        'quantityList': quantityList,
        'destinationList': destinationList,
        if (bizTransactionList != null)
          'bizTransactionList': bizTransactionList,
        'locationId': locationId,
      };
}
