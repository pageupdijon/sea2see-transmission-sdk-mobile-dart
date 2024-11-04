// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'biz_transaction_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BizTransactionList _$BizTransactionListFromJson(Map<String, dynamic> json) =>
    BizTransactionList(
      type: json['type'] as String?,
      bizTransaction: json['bizTransaction'] as String?,
    );

Map<String, dynamic> _$BizTransactionListToJson(BizTransactionList instance) =>
    <String, dynamic>{
      'type': instance.type,
      'bizTransaction': instance.bizTransaction,
    };
