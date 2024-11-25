import 'dart:convert';
import 'package:sea2see_transmission/sea2see_transmission.dart';
import 'package:sea2see_transmission/src/models/down/distribution_down.dart';

class RetailDown {
  final String? idDistributor;
  final String? idTradingPartner;
  final DateTime? receptionDate;
  final DateTime? transactionDate;
  final String? vehicleId;
  final String? certifiedBy;
  final DistributionDown? distributionInfo;

  const RetailDown({
    required this.idDistributor,
    required this.idTradingPartner,
    required this.receptionDate,
    required this.transactionDate,
    required this.vehicleId,
    required this.certifiedBy,
    required this.distributionInfo,
  });

  factory RetailDown.fromJson(String result, String batchNumber) {
    final Map<String, dynamic> resultJson = jsonDecode(result);
    final lotLifecycle = resultJson['data']?['lotLifecycle'];

    String? idDistributor;
    String? idTradingPartner;
    DateTime? receptionDate;
    DateTime? transactionDate;
    String? certifiedBy;
    String? vehicleId;

    if (lotLifecycle != null) {
      for (var event in lotLifecycle) {
        try {
          if (event['eventActivity'] != "distribution") {
            continue;
          }
          if (event['eventStep'] == 'shipping') {
            transactionDate = event['eventTime'] ?? transactionDate;
          } else if (event['eventStep'] == 'receiving') {
            vehicleId = event['eventAttributes']?['vehicleId'] ?? vehicleId;
            certifiedBy =
                event['eventAttributes']?['certifiedBy'] ?? certifiedBy;
            idDistributor =
                event['eventAttributes']?['idDistributor'] ?? idDistributor;
            idTradingPartner = event['eventAttributes']?['idTradingPartner'] ??
                idTradingPartner;
            receptionDate = event['eventTime'] ?? receptionDate;
          }
        } catch (e) {
          print('Error processing event: ${e.toString()}');
        }
      }
    }

    return RetailDown(
      idDistributor: idDistributor,
      idTradingPartner: idTradingPartner,
      receptionDate: receptionDate,
      transactionDate: transactionDate,
      vehicleId: vehicleId,
      certifiedBy: certifiedBy,
      distributionInfo: DistributionDown.fromJson(result, batchNumber),
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'idDistributor': idDistributor,
        'idTradingPartner': idTradingPartner,
        'receptionDate': receptionDate,
        'transactionDate': transactionDate,
        'vehicleId': vehicleId,
        'certifiedBy': certifiedBy,
        'distributionInfo': distributionInfo,
      };
}
