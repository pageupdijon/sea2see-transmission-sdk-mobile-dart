// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShippingEvent _$ShippingEventFromJson(Map<String, dynamic> json) =>
    ShippingEvent(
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
          json['bizStep'] as String? ?? 'urn:epcglobal:cbv:bizstep:shipping',
      disposition:
          json['disposition'] as String? ?? 'urn:epcglobal:cbv:disp:active',
      kind: json['kind'] as String? ?? 'Event',
      eventType: json['eventType'] as String? ?? 'ObjectEvent',
      sourceList: (json['sourceList'] as List<dynamic>?)
              ?.map((e) => SourceList.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [SourceList(source: 'urn:tilkal:platform:id:sgln:loc:port.01')],
      extensions: json['extensions'] == null
          ? null
          : Extensions.fromJson(json['extensions'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ShippingEventToJson(ShippingEvent instance) =>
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
