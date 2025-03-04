import 'package:equatable/equatable.dart';

class Extensions extends Equatable {
  final List<String> comments;
  final Map<String, dynamic>? properties;

  const Extensions({required this.comments, this.properties});

  Extensions.fromJson(Map<String, dynamic> json)
      : comments = (json['comments'] as List<dynamic>)
            .map((e) => e as String)
            .toList(),
        properties = json['properties'] as Map<String, dynamic>?;

  Map<String, dynamic> toJson() => {
        'comments': comments,
        if (properties != null) 'properties': properties,
      };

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
}
