// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MasterData _$MasterDataFromJson(Map<String, dynamic> json) => MasterData(
      id: json['id'] as String,
      attributes: json['attributes'] as Map<String, dynamic>,
      vocabulary: $enumDecode(_$VocabularyEnumMap, json['vocabulary']),
      kind: json['kind'] as String? ?? 'MasterData',
      locale: json['locale'] as String? ?? "en-US",
    );

Map<String, dynamic> _$MasterDataToJson(MasterData instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'vocabulary': _$VocabularyEnumMap[instance.vocabulary]!,
      'id': instance.id,
      'locale': instance.locale,
      'attributes': instance.attributes,
    };

const _$VocabularyEnumMap = {
  Vocabulary.packaging: 'urn:tilkal:platform:vocabulary:packaging',
  Vocabulary.epcClass: 'urn:epcglobal:epcis:vtype:EPCClass',
};
