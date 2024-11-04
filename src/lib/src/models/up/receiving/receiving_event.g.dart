// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receiving_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReceivingEvent _$ReceivingEventFromJson(Map<String, dynamic> json) =>
    ReceivingEvent(
      eventTime: json['eventTime'] == null
          ? null
          : DateTime.parse(json['eventTime'] as String),
      quantityList: (json['quantityList'] as List<dynamic>?)
          ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
          .toList(),
      destinationList: (json['destinationList'] as List<dynamic>?)
          ?.map((e) => DestinationList.fromJson(e as Map<String, dynamic>))
          .toList(),
      bizLocation: json['bizLocation'] as String,
      bizTransactionList: (json['bizTransactionList'] as List<dynamic>?)
          ?.map((e) => BizTransactionList.fromJson(e as Map<String, dynamic>))
          .toList(),
      eventTimeZoneOffset: json['eventTimeZoneOffset'] as String? ?? "+02:00",
      action: json['action'] as String? ?? 'OBSERVE',
      bizStep:
          json['bizStep'] as String? ?? 'urn:epcglobal:cbv:bizstep:receiving',
      disposition:
          json['disposition'] as String? ?? 'urn:epcglobal:cbv:disp:active',
      kind: json['kind'] as String? ?? 'Event',
      eventType: json['eventType'] as String? ?? 'ObjectEvent',
      extensions: json['extensions'] == null
          ? const Extensions(comments: ["receiving_by_buyer"])
          : Extensions.fromJson(json['extensions'] as Map<String, dynamic>),
      sourceList: (json['sourceList'] as List<dynamic>?)
              ?.map((e) => SourceList.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [SourceList(source: 'urn:tilkal:platform:id:sgln:loc:port.01')],
    );

Map<String, dynamic> _$ReceivingEventToJson(ReceivingEvent instance) =>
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
      'bizTransactionList': instance.bizTransactionList,
      'extensions': instance.extensions,
    };
