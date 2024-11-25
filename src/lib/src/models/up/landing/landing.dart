import 'package:sea2see_transmission/src/models/base/base.dart';

class Landing {
  final DateTime? eventTime;
  final List<QuantityList>? quantityList;
  final List<SourceList>? sourceList;

  const Landing({
    required this.eventTime,
    required this.quantityList,
    required this.sourceList,
  });

  Landing.fromJson(Map<String, dynamic> json)
      : eventTime = json['eventTime'] == null
            ? null
            : DateTime.parse(json['eventTime'] as String),
        quantityList = (json['quantityList'] as List<dynamic>?)
            ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
            .toList(),
        sourceList = (json['sourceList'] as List<dynamic>?)
            ?.map((e) => SourceList.fromJson(e as Map<String, dynamic>))
            .toList();

  Map<String, dynamic> toJson() => <String, dynamic>{
        'eventTime': eventTime?.toIso8601String(),
        'quantityList': quantityList,
        'sourceList': sourceList,
      };
}
