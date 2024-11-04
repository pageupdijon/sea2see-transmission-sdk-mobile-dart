import 'package:sea2see_transmission/src/models/base/base.dart';

class Receiving {
  final DateTime? eventTime;
  final List<QuantityList>? quantityList;
  final Extensions? extensions;

  const Receiving(
      {required this.eventTime, required this.quantityList, this.extensions});
}
