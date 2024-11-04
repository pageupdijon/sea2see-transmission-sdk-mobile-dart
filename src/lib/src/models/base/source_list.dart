import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sea2see_transmission/src/models/base/dto_base.dart';

part 'source_list.g.dart';

@JsonSerializable()
class SourceList extends Equatable implements DtoBase<SourceList> {
  final String? type;
  final String? source;

  const SourceList({this.type, this.source});

  factory SourceList.fromJson(Map<String, dynamic> json) {
    return _$SourceListFromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$SourceListToJson(this);

  SourceList copyWith({
    String? source,
    String? type,
  }) {
    return SourceList(
      source: source ?? this.source,
      type: type ?? this.type,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [source];

  @override
  SourceList fromJson(Map<String, dynamic> json) => _$SourceListFromJson(json);
}
