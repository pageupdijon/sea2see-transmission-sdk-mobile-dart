import 'package:sea2see_transmission/src/models/base/base.dart';
import 'auction_attributes.dart';

class Auction {
  final String id;
  final DateTime? eventTime;
  final List<QuantityList>? quantityList;
  final List<DestinationList> destinationList;
  final Map<String, List<AuctionAttributes>>? attributes;

  const Auction({
    required this.eventTime,
    required this.id,
    required this.destinationList,
    required this.quantityList,
    this.attributes,
  });
}
