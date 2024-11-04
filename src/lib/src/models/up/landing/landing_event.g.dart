// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'landing_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LandingEvent _$LandingEventFromJson(Map<String, dynamic> json) => LandingEvent(
      eventTime: json['eventTime'] == null
          ? null
          : DateTime.parse(json['eventTime'] as String),
      quantityList: (json['quantityList'] as List<dynamic>?)
          ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
          .toList(),
      sourceList: (json['sourceList'] as List<dynamic>?)
          ?.map((e) => SourceList.fromJson(e as Map<String, dynamic>))
          .toList(),
      kind: json['kind'] as String? ?? 'Event',
      eventTimeZoneOffset: json['eventTimeZoneOffset'] as String? ?? "+02:00",
      eventType: json['eventType'] as String? ?? 'ObjectEvent',
      action: json['action'] as String? ?? 'ADD',
      bizStep:
          json['bizStep'] as String? ?? 'urn:epcglobal:cbv:bizstep:receiving',
      disposition:
          json['disposition'] as String? ?? 'urn:epcglobal:cbv:disp:active',
      bizLocation: json['bizLocation'] as String? ??
          'urn:tilkal:platform:id:sgln:loc:port.01',
      destinationList: (json['destinationList'] as List<dynamic>?)
              ?.map((e) => DestinationList.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [
            DestinationList(
                destination: 'urn:tilkal:platform:id:sgln:loc:port.01',
                type: 'urn:epcglobal:cbv:sdt:owning_party')
          ],
      extensions: json['extensions'] == null
          ? const Extensions(comments: ["receiving_at_port"])
          : Extensions.fromJson(json['extensions'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LandingEventToJson(LandingEvent instance) =>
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
      'sourceList': instance.sourceList,
      'destinationList': instance.destinationList,
      'extensions': instance.extensions,
    };
