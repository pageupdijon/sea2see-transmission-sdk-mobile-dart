// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'biz_transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BizTransaction _$BizTransactionFromJson(Map<String, dynamic> json) =>
    BizTransaction(
      eventTime: json['eventTime'] == null
          ? null
          : DateTime.parse(json['eventTime'] as String),
      quantityList: (json['quantityList'] as List<dynamic>?)
          ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as String,
      type: json['type'] as String,
      destinationList: (json['destinationList'] as List<dynamic>)
          .map((e) => DestinationList.fromJson(e as Map<String, dynamic>))
          .toList(),
      activityList: (json['activityList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      eventTimeZoneOffset: json['eventTimeZoneOffset'] as String? ?? "+02:00",
      bizLocation: json['bizLocation'] as String? ??
          'urn:tilkal:platform:id:sgln:loc:smartwater-facility.23a26d9b-3f3c-44b3-9367-5499c7813d86',
      kind: json['kind'] as String? ?? 'Biztransaction',
      sourceList: (json['sourceList'] as List<dynamic>?)
              ?.map((e) => SourceList.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [
            SourceList(
                source:
                    'urn:tilkal:platform:id:sgln:loc:smartwater-facility.23a26d9b-3f3c-44b3-9367-5499c7813d86')
          ],
      attributes: (json['attributes'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as List<dynamic>),
      ),
    );

Map<String, dynamic> _$BizTransactionToJson(BizTransaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'eventTime': instance.eventTime?.toIso8601String(),
      'eventTimeZoneOffset': instance.eventTimeZoneOffset,
      'type': instance.type,
      'bizLocation': instance.bizLocation,
      'quantityList': instance.quantityList,
      'sourceList': instance.sourceList,
      'destinationList': instance.destinationList,
      'activityList': instance.activityList,
      'attributes': instance.attributes,
    };
