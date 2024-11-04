import 'package:sea2see_transmission/src/models/base/base.dart';

class Fishing {
  final DateTime? eventTime;
  final List<QuantityList>? quantityList;
  final String? bizLocation;
  final String? readPoint;
  final String fishingMethod;
  final String typeOfBait;
  final String species;
  final String speciesPart;

  const Fishing({
    required this.eventTime,
    required this.quantityList,
    required this.bizLocation,
    required this.readPoint,
    required this.fishingMethod,
    required this.typeOfBait,
    required this.species,
    required this.speciesPart,
  });
}
