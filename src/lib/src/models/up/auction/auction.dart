import 'package:sea2see_transmission/src/models/base/base.dart';
import 'auction_attributes.dart';

class Auction {
  final String id;
  final DateTime? eventTime;
  final List<QuantityList>? quantityList;
  final List<DestinationList> destinationList;
  final Map<String, List<AuctionAttributes>>? attributes;
  final String location;

  const Auction({
    required this.eventTime,
    required this.id,
    required this.destinationList,
    required this.quantityList,
    required this.location,
    this.attributes,
  });

  Auction.fromJson(Map<String, dynamic> json)
      : id = json['id'] as String,
        eventTime = json['eventTime'] == null
            ? null
            : DateTime.parse(json['eventTime'] as String),
        quantityList = (json['quantityList'] as List<dynamic>?)
            ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
            .toList(),
        destinationList = (json['destinationList'] as List<dynamic>)
            .map((e) => DestinationList.fromJson(e as Map<String, dynamic>))
            .toList(),
        location = json['location'] as String,
        attributes =
            (json['attributes'] as Map<String, dynamic>).map((string, dyn) {
          final List<AuctionAttributes> list = (dyn as List<dynamic>)
              .map(
                (e) => AuctionAttributes.fromJson(e),
              )
              .toList();
          return MapEntry<String, List<AuctionAttributes>>(string, list);
        });

  Map<String, dynamic> toJson() => {
        'id': id,
        'eventTime': eventTime?.toIso8601String(),
        'quantityList': quantityList,
        'destinationList': destinationList,
        'location': location,
        'attributes': attributes,
      };
}
