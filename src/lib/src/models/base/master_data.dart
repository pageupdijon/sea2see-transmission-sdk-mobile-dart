import 'package:equatable/equatable.dart';
import 'package:sea2see_transmission/src/enums/vocabulary.dart';

class MasterData extends Equatable {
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

  MasterData.fromJson(Map<String, dynamic> json)
      : id = json['id'] as String,
        attributes = json['attributes'] as Map<String, dynamic>,
        vocabulary = Vocabulary.values
            .firstWhere((e) => e.label == json['vocabulary'] as String),
        kind = json['kind'] as String? ?? 'MasterData',
        locale = json['locale'] as String? ?? "en-US";

  Map<String, dynamic> toJson() => <String, dynamic>{
        'kind': kind,
        'vocabulary': vocabulary.label,
        'id': id,
        'locale': locale,
        'attributes': attributes,
      };

  @override
  List<Object?> get props => [
        kind,
        vocabulary,
        id,
        locale,
        attributes,
      ];
}
