import 'package:intl/intl.dart';

class Packing {
  final DateTime? eventTime;
  String sscc;
  final List<String>? epcList;
  final String location;

  Packing({
    required this.location,
    required this.eventTime,
    required this.epcList,
  }) : sscc =
            "urn:tilkal:platform:id:sscc:obj:AGNOUNDA:${DateFormat('yyyyMMdd').format(eventTime!) + eventTime.millisecondsSinceEpoch.toString()}";

  Packing.fromJson(
    Map<String, dynamic> json,
  )   : eventTime = json['eventTime'] == null
            ? null
            : DateTime.parse(json['eventTime'] as String),
        sscc = json['sscc'] as String,
        epcList = (json['epcList'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList(),
        location = json['location'] as String;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'eventTime': eventTime?.toIso8601String(),
        'sscc': sscc,
        'epcList': epcList,
        'location': location,
      };
}
