// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'packaging_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PackagingEvent _$PackagingEventFromJson(Map<String, dynamic> json) =>
    PackagingEvent(
      eventTime: json['eventTime'] == null
          ? null
          : DateTime.parse(json['eventTime'] as String),
      inputQuantityList: (json['inputQuantityList'] as List<dynamic>?)
          ?.map((e) => Map<String, String>.from(e as Map))
          .toList(),
      outputQuantityList: (json['outputQuantityList'] as List<dynamic>?)
          ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
          .toList(),
      extensions:
          Extensions.fromJson(json['extensions'] as Map<String, dynamic>),
      kind: json['kind'] as String? ?? 'Event',
      eventType: json['eventType'] as String? ?? 'TransformationEvent',
      eventTimeZoneOffset: json['eventTimeZoneOffset'] as String? ?? "+02:00",
      bizStep: json['bizStep'] as String? ??
          "urn:epcglobal:cbv:bizstep:commissioning",
      bizLocation: json['bizLocation'] as String? ??
          "urn:tilkal:platform:id:sgln:loc:smartwater-facility.23a26d9b-3f3c-44b3-9367-5499c7813d86",
    );

Map<String, dynamic> _$PackagingEventToJson(PackagingEvent instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'eventType': instance.eventType,
      'eventTime': instance.eventTime?.toIso8601String(),
      'eventTimeZoneOffset': instance.eventTimeZoneOffset,
      'inputQuantityList': instance.inputQuantityList,
      'outputQuantityList': instance.outputQuantityList,
      'bizStep': instance.bizStep,
      'bizLocation': instance.bizLocation,
      'extensions': instance.extensions,
    };
