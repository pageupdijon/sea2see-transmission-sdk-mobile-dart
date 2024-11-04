import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auction_attributes.g.dart';

@JsonSerializable()
class AuctionAttributes extends Equatable {
  @JsonKey(name: 'boxNumber')
  final String? boxNumber;
  @JsonKey(name: 'estimatedPricePaidToBoat(€)')
  final int? estimatedPricePaidToBoat;

  const AuctionAttributes({
    this.boxNumber,
    this.estimatedPricePaidToBoat,
  });

  factory AuctionAttributes.fromJson(Map<String, dynamic> json) {
    return _$AuctionAttributesFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AuctionAttributesToJson(this);

  AuctionAttributes copyWith({
    String? boxNumber,
    int? estimatedPricePaidToBoat,
  }) {
    return AuctionAttributes(
      boxNumber: boxNumber ?? this.boxNumber,
      estimatedPricePaidToBoat:
          estimatedPricePaidToBoat ?? this.estimatedPricePaidToBoat,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      boxNumber,
      estimatedPricePaidToBoat,
    ];
  }
}
