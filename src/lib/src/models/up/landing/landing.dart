import 'package:sea2see_transmission/src/models/base/base.dart';

class Landing {
  final DateTime? eventTime;
  final List<QuantityList>? quantityList;
  final List<SourceList>? sourceList;

  const Landing({
    required this.eventTime,
    required this.quantityList,
    required this.sourceList,
  });
}
