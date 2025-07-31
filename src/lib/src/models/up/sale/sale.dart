import 'package:sea2see_transmission/src/models/exported_models.dart';

class Sale{
  final Consignee client;
  final DateTime dateOfService;
  final DateTime dateOfSale;
  final List<PackingList> packingLists;
  final List<Map<String, List<String>>>? containersContent;

  const Sale({
    required this.client,
    required this.dateOfService,
    required this.dateOfSale,
    required this.packingLists,
    this.containersContent,
  });

  Sale.fromJson(Map<String, dynamic> json)
      : client = Consignee.fromJson(json['client'] as Map<String, dynamic>),
        dateOfService = DateTime.parse(json['dateOfService'] as String),
        dateOfSale = DateTime.parse(json['dateOfSale'] as String),
        packingLists = (json['packingLists'] as List<dynamic>)
            .map((e) => PackingList.fromJson(e as Map<String, dynamic>))
            .toList(),
        containersContent = (json['containersContent'] as List<dynamic>?)
            ?.map((item) => (item as Map<String, dynamic>).map(
                  (key, value) => MapEntry(
                    key,
                    (value as List<dynamic>).cast<String>(),
                  ),
                ))
            .toList();

  Map<String, dynamic> toJson() => <String, dynamic>{
    'client': client.toJson(),
    'dateOfService': dateOfService.toIso8601String(),
    'dateOfSale': dateOfSale.toIso8601String(),
    'packingLists': packingLists.map((e) => e.toJson()).toList(),
    if (containersContent != null)
      'containersContent': containersContent!
          .map((container) => container.map(
                (key, value) => MapEntry(
                  key,
                  value.map((e) => e.toString()).toList(),
                ),
              ))
          .toList(),
  };
}