import 'package:equatable/equatable.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

class PackagingEvent extends Equatable {
  final String kind;
  final String eventType;
  final DateTime? eventTime;
  final String? eventTimeZoneOffset;
  final List<Map<String, String>>? inputQuantityList;
  final List<QuantityList>? outputQuantityList;
  final String bizStep;
  final String bizLocation;
  final Extensions extensions;

  const PackagingEvent({
    required this.eventTime,
    required this.inputQuantityList,
    required this.outputQuantityList,
    required this.extensions,
    required this.bizLocation,
    this.kind = 'Event',
    this.eventType = 'TransformationEvent',
    this.eventTimeZoneOffset = "+02:00",
    this.bizStep = "urn:epcglobal:cbv:bizstep:commissioning",
  });

  @override
  List<Object?> get props => [
        kind,
        eventType,
        eventTime,
        eventTimeZoneOffset,
        inputQuantityList,
        outputQuantityList,
        bizStep,
        bizLocation,
        extensions,
      ];

  PackagingEvent.fromJson(Map<String, dynamic> json)
      : eventTime = json['eventTime'] == null
            ? null
            : DateTime.parse(json['eventTime'] as String),
        inputQuantityList = (json['inputQuantityList'] as List<dynamic>?)
            ?.map((e) => Map<String, String>.from(e as Map))
            .toList(),
        outputQuantityList = (json['outputQuantityList'] as List<dynamic>?)
            ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
            .toList(),
        extensions =
            Extensions.fromJson(json['extensions'] as Map<String, dynamic>),
        kind = json['kind'] as String? ?? 'Event',
        eventType = json['eventType'] as String? ?? 'TransformationEvent',
        eventTimeZoneOffset =
            json['eventTimeZoneOffset'] as String? ?? "+02:00",
        bizStep = json['bizStep'] as String? ??
            "urn:epcglobal:cbv:bizstep:commissioning",
        bizLocation = json['bizLocation'] as String;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'kind': kind,
        'eventType': eventType,
        'eventTime': eventTime?.toIso8601String(),
        'eventTimeZoneOffset': eventTimeZoneOffset,
        'inputQuantityList': inputQuantityList,
        'outputQuantityList': outputQuantityList,
        'bizStep': bizStep,
        'bizLocation': bizLocation,
        'extensions': extensions,
      };
}
