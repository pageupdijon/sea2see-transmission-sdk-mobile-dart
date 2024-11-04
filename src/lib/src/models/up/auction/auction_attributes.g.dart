// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auction_attributes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuctionAttributes _$AuctionAttributesFromJson(Map<String, dynamic> json) =>
    AuctionAttributes(
      boxNumber: json['boxNumber'] as String?,
      estimatedPricePaidToBoat:
          (json['estimatedPricePaidToBoat(€)'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AuctionAttributesToJson(AuctionAttributes instance) =>
    <String, dynamic>{
      'boxNumber': instance.boxNumber,
      'estimatedPricePaidToBoat(€)': instance.estimatedPricePaidToBoat,
    };
