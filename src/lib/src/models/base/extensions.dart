import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sea2see_transmission/src/models/base/dto_base.dart';

part 'extensions.g.dart';

@JsonSerializable()
class Extensions extends Equatable implements DtoBase<Extensions> {
  final List<String> comments;
  final Map<String, dynamic>? properties;

  const Extensions({required this.comments, this.properties});

  factory Extensions.fromJson(Map<String, dynamic> json) {
    return _$ExtensionsFromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$ExtensionsToJson(this);

  Extensions copyWith({
    required List<String> comments,
    required Map<String, dynamic>? properties,
  }) {
    return Extensions(
      comments: comments,
      properties: properties,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [comments, properties];

  @override
  Extensions fromJson(Map<String, dynamic> json) => _$ExtensionsFromJson(json);
}
