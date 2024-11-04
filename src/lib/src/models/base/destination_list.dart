import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sea2see_transmission/src/models/base/dto_base.dart';

part 'destination_list.g.dart';

@JsonSerializable()
class DestinationList extends Equatable implements DtoBase<DestinationList> {
  final String? destination;
  final String? type;

  const DestinationList({this.destination, this.type});

  factory DestinationList.fromJson(Map<String, dynamic> json) {
    return _$DestinationListFromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$DestinationListToJson(this);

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

  @override
  DestinationList fromJson(Map<String, dynamic> json) =>
      _$DestinationListFromJson(json);
}
