import 'package:sea2see_transmission/src/models/models.dart';

class Canning{
  final String batchNumber;
  final Factory? factory;
  final DateTime dateOfIssue;
  final String rawFishBatchNumber;
  final String canFishBatchNumber;
  final String veterinaryCertificate1;
  final String veterinaryCertificate2;
  final String saleInvoice;
  final String canningBillNumber;
  final double processedQuantity;
  final FinalProduct? processedProduct;
  final double processedProductWeight;
  final DateTime expirationDate;

  const Canning({
    required this.batchNumber,
    required this.factory,
    required this.dateOfIssue,
    required this.rawFishBatchNumber,
    required this.canFishBatchNumber,
    required this.veterinaryCertificate1,
    required this.veterinaryCertificate2,
    required this.saleInvoice,
    required this.canningBillNumber,
    required this.processedQuantity,
    required this.processedProduct,
    required this.processedProductWeight,
    required this.expirationDate,
  });

  Canning.fromJson(Map<String, dynamic> json)
      : batchNumber = json['batchNumber'] as String,
        factory = json['factory'] != null
            ? Factory.fromJson(json['factory'] as Map<String, dynamic>)
            : null,
        dateOfIssue = DateTime.parse(json['dateOfIssue'] as String),
        rawFishBatchNumber = json['rawFishBatchNumber'] as String,
        canFishBatchNumber = json['canFishBatchNumber'] as String,
        veterinaryCertificate1 = json['veterinaryCertificate1'] as String,
        veterinaryCertificate2 = json['veterinaryCertificate2'] as String,
        saleInvoice = json['saleInvoice'] as String,
        canningBillNumber = json['canningBillNumber'] as String,
        processedQuantity = (json['processedQuantity'] as num).toDouble(),
        processedProduct = json['processedProduct'] != null
            ? FinalProduct.fromJson(
                json['processedProduct'] as Map<String, dynamic>)
            : null,
        processedProductWeight =
            (json['processedProductWeight'] as num).toDouble(),
        expirationDate = DateTime.parse(json['expirationDate'] as String);

  Map<String, dynamic> toJson() => <String, dynamic>{
    'batchNumber': batchNumber,
    'factory': factory?.toJson(),
    'dateOfIssue': dateOfIssue.toIso8601String(),
    'rawFishBatchNumber': rawFishBatchNumber,
    'canFishBatchNumber': canFishBatchNumber,
    'veterinaryCertificate1': veterinaryCertificate1,
    'veterinaryCertificate2': veterinaryCertificate2,
    'saleInvoice': saleInvoice,
    'canningBillNumber': canningBillNumber,
    'processedQuantity': processedQuantity,
    'processedProduct': processedProduct?.toJson(),
    'processedProductWeight': processedProductWeight,
    'expirationDate': expirationDate.toIso8601String(),
  };
}