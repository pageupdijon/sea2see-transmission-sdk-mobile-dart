// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fishing_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FishingEvent _$FishingEventFromJson(Map<String, dynamic> json) => FishingEvent(
      eventTime: json['eventTime'] == null
          ? null
          : DateTime.parse(json['eventTime'] as String),
      quantityList: (json['quantityList'] as List<dynamic>?)
          ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
          .toList(),
      bizLocation: json['bizLocation'] as String?,
      readPoint: json['readPoint'] as String?,
      extensions: json['extensions'] == null
          ? null
          : Extensions.fromJson(json['extensions'] as Map<String, dynamic>),
      eventTimeZoneOffset: json['eventTimeZoneOffset'] as String? ?? "+02:00",
      bizStep: json['bizStep'] as String? ??
          'urn:epcglobal:cbv:bizstep:commissioning',
      action: json['action'] as String? ?? 'ADD',
      disposition:
          json['disposition'] as String? ?? 'urn:epcglobal:cbv:disp:active',
      eventType: json['eventType'] as String? ?? 'ObjectEvent',
      kind: json['kind'] as String? ?? 'Event',
    );

Map<String, dynamic> _$FishingEventToJson(FishingEvent instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'eventType': instance.eventType,
      'eventTime': instance.eventTime?.toIso8601String(),
      'eventTimeZoneOffset': instance.eventTimeZoneOffset,
      'quantityList': instance.quantityList,
      'action': instance.action,
      'bizStep': instance.bizStep,
      'disposition': instance.disposition,
      'bizLocation': instance.bizLocation,
      'readPoint': instance.readPoint,
      'extensions': instance.extensions,
    };
