import 'package:equatable/equatable.dart';

class DestinationList extends Equatable {
  final String? destination;
  final String? type;

  const DestinationList({this.destination, this.type});

  DestinationList.fromJson(Map<String, dynamic> json)
      : destination = json['destination'] as String?,
        type = json['type'] as String?;

  Map<String, dynamic> toJson() => {
        if (destination != null) 'destination': destination,
        if (type != null) 'type': type,
      };

  DestinationList copyWith({
    String? destination,
    String? type,
  }) {
    return DestinationList(
      destination: destination ?? this.destination,
      type: type ?? this.type,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [destination];
}
