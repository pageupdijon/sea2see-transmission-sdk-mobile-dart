class Specie {
  String rowId;
  String gtin;
  String region;
  String category;
  String sizeClass;
  String countryOrigin;
  String description;

  Specie.fromJson(Map<String, dynamic> data)
      : rowId = data['rowId'],
        gtin = data['attributes']['gtin'],
        region = data['attributes']['region'],
        category = data['attributes']['category'],
        sizeClass = data['attributes']['SizeClass'],
        countryOrigin = data['attributes']['countryOfOrigin'],
        description = data['attributes']['descriptionShort'];

  Specie({
    required this.rowId,
    required this.gtin,
    required this.region,
    required this.category,
    required this.sizeClass,
    required this.countryOrigin,
    required this.description,
  });
}
