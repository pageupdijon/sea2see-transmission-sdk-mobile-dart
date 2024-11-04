import 'package:sea2see_transmission/src/models/base/base.dart';

class Shipping {
  final DateTime? eventTime;
  final List<QuantityList>? quantityList;

  const Shipping({
    required this.eventTime,
    required this.quantityList,
  });
}
