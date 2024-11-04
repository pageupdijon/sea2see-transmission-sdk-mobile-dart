// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quantity_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuantityList _$QuantityListFromJson(Map<String, dynamic> json) => QuantityList(
      epcClass: json['epcClass'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      uom: json['uom'] as String? ?? 'KGM',
    );

Map<String, dynamic> _$QuantityListToJson(QuantityList instance) =>
    <String, dynamic>{
      'epcClass': instance.epcClass,
      'quantity': instance.quantity,
      'uom': instance.uom,
    };
