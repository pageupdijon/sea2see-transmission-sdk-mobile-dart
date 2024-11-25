import 'dart:convert';

class PackagingDown {
  final String? batchName;
  final DateTime? productionDate;
  final String? productionSite;
  final String? countryOfOrigin;
  final String? packagingCode;
  final DateTime? harvestDate;
  final String? faoZone;
  final String? scientificName;
  final String? descriptionShort;
  final String? farmedRegistry;
  final String? originalBatchNumber;

  const PackagingDown({
    this.batchName,
    this.productionDate,
    this.productionSite,
    this.countryOfOrigin,
    this.packagingCode,
    this.harvestDate,
    this.faoZone,
    this.scientificName,
    this.descriptionShort,
    this.farmedRegistry,
    this.originalBatchNumber,
  });

  factory PackagingDown.fromJson(String result, String batchNumber) {
    final Map<String, dynamic> resultJson = jsonDecode(result);
    final lotLifecycle = resultJson['data']?['lotLifecycle'];
    final tradeItemAttributes =
        resultJson['data']?['asset']?['tradeItem']?['nodes']?[0]?['attributes'];
    String? batchName;
    String? productionDate;
    String? productionSite;
    String? countryOfOrigin;
    String? packagingCode;
    String? harvestDate;
    String? faoZone;
    String? scientificName;
    String? descriptionShort;
    String? farmedRegistry;

    if (lotLifecycle != null) {
      for (var event in lotLifecycle) {
        try {
          if (event['eventActivity'] == 'growing_stocking') {
            productionDate = event['eventTime'] ?? productionDate;
            productionSite = event['locationName'] ?? productionSite;
            countryOfOrigin =
                event['locationAttributes']?['countryCode'] ?? countryOfOrigin;
            packagingCode =
                event['locationAttributes']?['packagingCode'] ?? packagingCode;
            farmedRegistry = event['locationAttributes']?['farmedRegistry'] ??
                farmedRegistry; //"GR11FISH0013"
          } else if (event['eventActivity'] == 'harvest_selling') {
            harvestDate = event['eventTime'] ?? harvestDate;
          } else if (event['eventStep'] == 'cycle_counting') {
            faoZone = event['locationAttributes']?['faoZone'] ?? faoZone;
          } else if (event['eventStep'] == 'comissioning') {
            batchName = event['eventAttributes']?['batch_name'] ?? batchName;
          }
        } catch (e) {
          print('Error processing event: ${e.toString()}');
          // Continue to the next event if there's an error
        }
      }
    }

    try {
      scientificName = tradeItemAttributes?['scientificName'] ?? scientificName;
      descriptionShort =
          tradeItemAttributes?['descriptionShort'] ?? descriptionShort;
    } catch (e) {
      print('Error processing trade item attributes: ${e.toString()}');
    }

    return PackagingDown(
      batchName: batchName,
      productionDate:
          productionDate != null ? DateTime.parse(productionDate) : null,
      productionSite: productionSite,
      countryOfOrigin: countryOfOrigin,
      packagingCode: packagingCode,
      harvestDate: harvestDate != null ? DateTime.parse(harvestDate) : null,
      faoZone: faoZone,
      scientificName: scientificName,
      descriptionShort: descriptionShort,
      farmedRegistry: farmedRegistry,
      originalBatchNumber: batchNumber,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'batchName': batchName,
        'productionDate': productionDate?.toIso8601String(),
        'productionSite': productionSite,
        'countryOfOrigin': countryOfOrigin,
        'packagingCode': packagingCode,
        'harvestDate': harvestDate?.toIso8601String(),
        'faoZone': faoZone,
        'scientificName': scientificName,
        'descriptionShort': descriptionShort,
        'farmedRegistry': farmedRegistry,
        'originalBatchNumber': originalBatchNumber,
      };
}
