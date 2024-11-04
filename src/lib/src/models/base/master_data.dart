import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sea2see_transmission/src/enums/vocabulary.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

part 'master_data.g.dart';

@JsonSerializable()
class MasterData extends Equatable implements DtoBase<MasterData> {
  final String kind;
  final Vocabulary vocabulary;
  final String id;
  final String locale;
  final Map<String, dynamic> attributes;

  const MasterData({
    required this.id,
    required this.attributes,
    required this.vocabulary,
    this.kind = 'MasterData',
    this.locale = "en-US",
  });

  @override
  MasterData fromJson(Map<String, dynamic> json) {
    return _$MasterDataFromJson(json);
  }

  @override
  List<Object?> get props => [
        kind,
        vocabulary,
        id,
        locale,
        attributes,
      ];

  @override
  Map<String, dynamic> toJson() => _$MasterDataToJson(this);
}
