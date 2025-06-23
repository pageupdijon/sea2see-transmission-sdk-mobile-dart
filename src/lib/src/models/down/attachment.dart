class Attachment {
  final String id;
  final String name;
  final String type;

  Attachment({required this.id, required this.name, required this.type});

  factory Attachment.fromJson(Map<String, dynamic> json) => Attachment(
    id: json['id'] as String,
    name: json['name'] as String,
    type: json['type'] as String,
  );

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'type': type};
}
