import 'package:equatable/equatable.dart';

class SourceList extends Equatable {
  final String? type;
  final String? source;

  const SourceList({this.type, this.source});

  SourceList.fromJson(Map<String, dynamic> json)
      : type = json['type'] as String?,
        source = json['source'] as String?;

  Map<String, dynamic> toJson() => {
        if (type != null) 'type': type,
        if (source != null) 'source': source,
      };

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
}
