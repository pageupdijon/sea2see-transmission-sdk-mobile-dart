import 'package:equatable/equatable.dart';

class AuctionAttributes extends Equatable {
  final String? boxNumber;
  final int? estimatedPricePaidToBoat;

  const AuctionAttributes({
    this.boxNumber,
    this.estimatedPricePaidToBoat,
  });

  AuctionAttributes.fromJson(Map<String, dynamic> json)
      : boxNumber = json['boxNumber'] as String?,
        estimatedPricePaidToBoat =
            (json['estimatedPricePaidToBoat(€)'] as num?)?.toInt();

  Map<String, dynamic> toJson() => {
        'boxNumber': boxNumber,
        'estimatedPricePaidToBoat(€)': estimatedPricePaidToBoat,
      };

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
