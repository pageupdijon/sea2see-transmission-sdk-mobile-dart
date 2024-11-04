// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'extensions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Extensions _$ExtensionsFromJson(Map<String, dynamic> json) => Extensions(
      comments:
          (json['comments'] as List<dynamic>).map((e) => e as String).toList(),
      properties: json['properties'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ExtensionsToJson(Extensions instance) =>
    <String, dynamic>{
      'comments': instance.comments,
      'properties': instance.properties,
    };
