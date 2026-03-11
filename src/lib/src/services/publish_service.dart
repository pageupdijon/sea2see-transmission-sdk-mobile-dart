import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:sea2see_transmission/src/enums/enums.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';
import 'package:sea2see_transmission/src/models/base/biz_transactions/biz_transaction.dart';
import 'package:sea2see_transmission/src/models/base/child_epcs.dart';
import 'package:sea2see_transmission/src/models/base/child_quantity_list.dart';
import 'package:sea2see_transmission/src/models/base/master_data.dart';
import 'package:sea2see_transmission/src/models/models.dart';
import 'package:sea2see_transmission/src/models/up/distribution/distribution.dart';
import 'package:sea2see_transmission/src/common/shared.dart';
import 'package:sea2see_transmission/src/common/extensions.dart';
import 'package:sea2see_transmission/src/models/up/packing/packing.dart';
import 'package:sea2see_transmission/src/models/up/packing/packing_event.dart';
import 'package:sea2see_transmission/src/models/up/sale/sale.dart';
import 'package:sea2see_transmission/src/models/up/sale/sale_event.dart';
import 'package:sea2see_transmission/src/models/up/tuna_shipping/tuna_shipping.dart';
import 'package:sea2see_transmission/src/models/up/tuna_shipping/tuna_shipping_event.dart';

class PublishService {
  static const _endpoint = "/evt";
  static final PublishService _instance = PublishService._internal();
  Dio? _dio;
  String? _channel;
  String? _stakeHolderId;
  String? _stakeHolderUnit;
  // Singleton constructor
  factory PublishService() {
    return _instance;
  }

  PublishService._internal();

  void initialize(
    String baseServerAddress,
    String channel,
    String stakeHolderId,
    String stakeHolderUnit,
  ) {
    _channel = channel;
    _stakeHolderId = stakeHolderId;
    _stakeHolderUnit = stakeHolderUnit;
    _dio = Dio(
      BaseOptions(
        baseUrl: baseServerAddress,
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
        contentType: 'application/json',
      ),
    );

    // Add interceptors if needed
    _dio!.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
  }

  Future<String> postReceiving(Receiving receiving) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    final receivingEvent = ReceivingEvent.fromStakeholderId(
      eventTime: receiving.eventTime?.toUtc(),
      quantityList: receiving.quantityList,
      location: receiving.locationId,
    );
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode([receivingEvent]),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postShipping(Shipping shipping) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    final shippingEvent = ShippingEvent.fromStakeholderId(
      eventTime: shipping.eventTime?.toUtc(),
      quantityList: shipping.quantityList,
      location: shipping.locationId,
    );
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode([shippingEvent]),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postLanding(Landing landing) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );

    DateTime? landingEventTime;
    DateTime? commissioningSizingTime;
    if (landing.eventTime != null) {
      landingEventTime = landing.eventTime!.toUtc();
      commissioningSizingTime = landing.eventTime!.toUtc().add(
        const Duration(seconds: 1),
      );
    }
    final landingEvent = LandingEvent.fromSourceList(
      eventTime: landingEventTime,
      quantityList: landing.quantityList,
      source: landing.sourceList,
    );
    final commissioningSizing = LandingEvent.fromSourceList(
      eventTime: commissioningSizingTime,
      bizStep: 'urn:epcglobal:cbv:bizstep:commissioning',
      quantityList: landing.quantityList,
      source: landing.sourceList,
      extensions: const Extensions(comments: ["sizing"]),
    );
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode([landingEvent, commissioningSizing]),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postPacking(Packing packing) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    DateTime? epcCommissioningTime;
    DateTime? ssccCommissioningTime;
    DateTime? packingTime;
    DateTime? shippingSsccTime;
    DateTime? receivingTime;
    DateTime? shippingEpcTime;
    if (packing.eventTime != null) {
      epcCommissioningTime = packing.eventTime!.toUtc();
      ssccCommissioningTime = packing.eventTime!.toUtc().add(
        const Duration(seconds: 1),
      );
      packingTime = packing.eventTime!.toUtc().add(const Duration(seconds: 2));
      shippingSsccTime = packing.eventTime!.toUtc().add(
        const Duration(seconds: 3),
      );
      receivingTime = packing.eventTime!.toUtc().add(
        const Duration(seconds: 4),
      );
      shippingEpcTime = packing.eventTime!.toUtc().add(
        const Duration(seconds: 5),
      );
    }

    // final epcCommissioningStep = PackingEvent(
    //   eventTime: epcCommissioningTime,
    //   bizLocation: "urn:tilkal:platform:id:sgln:loc:${packing.location}",
    //   epcList: packing.epcList,
    // );
    // final ssccCommissioningStep = PackingEvent(
    //   eventTime: ssccCommissioningTime,
    //   bizLocation: "urn:tilkal:platform:id:sgln:loc:${packing.location}",
    //   epcList: [packing.sscc],
    // );
    final packingStep = PackingEvent(
      eventTime: packingTime,
      eventType: "AggregationEvent",
      bizStep: "urn:epcglobal:cbv:bizstep:packing",
      parentID: packing.sscc,
      childEPCs: packing.epcList,
      bizLocation: "urn:tilkal:platform:id:sgln:loc:${packing.location}",
      extensions: null,
    );
    final shippingStepSscc = PackingEvent.getShippingEvent(shippingSsccTime, [
      packing.sscc,
    ], packing.location);
    final receivingStep = PackingEvent.getReceivingEvent(
      receivingTime,
      packing.sscc,
      packing.location,
    );
    final shippingStepEpc = PackingEvent.getShippingEvent(
      shippingEpcTime,
      packing.epcList,
      packing.location,
    );
    final json = jsonEncode([
      // epcCommissioningStep,
      // ssccCommissioningStep,
      packingStep,
      shippingStepSscc,
      receivingStep,
      shippingStepEpc,
    ]);
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: json,
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postFishAcquisition(FishAcquisition fishAcquisition) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );

    final speciesAndBatchNumber =
        "${fishAcquisition.fishProduct.rowId.replaceAll('*', '')}${fishAcquisition.catchCertificateNumber}";

    final harvestEvent =
        FishAcquisitionEvent.commissioningHarvest(
            eventTime: fishAcquisition.dateOfLanding.toUtc(),
            fishingVesselId: fishAcquisition.fishingBoat.rowId,
            faoCatchArea:
                "urn:tilkal:platform:id:FAO.${fishAcquisition.faoCatchArea}",
            speciesAndCertificate: speciesAndBatchNumber,
            fishingCountry: fishAcquisition.countryOfFishing,
          ).toJson()
          ..remove('eventLabel')
          ..update('quantityList', (value) {
            if (value is List) {
              return value
                  .map(
                    (item) =>
                        item is Map ? (Map.of(item)..remove('uom')) : item,
                  )
                  .toList();
            }
            return value;
          }, ifAbsent: () => null);

    final receivingEvent =
        FishAcquisitionEvent.receiving(
            eventTime: fishAcquisition.dateOfIssue.toUtc(),
            factoryId: "urn:tilkal:platform:id:sgln:loc:diversomare.asiservy",
            fishingVesselId: fishAcquisition.fishingBoat.rowId,
            speciesAndBatchNumber: speciesAndBatchNumber,
            estimatedWeight: fishAcquisition.fishWeight,
            conservationMode: fishAcquisition.conservationMode,
          ).toJson()
          ..remove('eventLabel');

    final catchCertificate =
        FishAcquisitionEvent.certificate(
            certificateId:
                "urn:tilkal:platform:certif:CATCH.${fishAcquisition.catchCertificateNumber}",
            certificateType: "CATCH",
            eventTime: fishAcquisition.dateOfLanding.toUtc(),
            batchNumber: speciesAndBatchNumber,
            attachments: [
              Attachment(
                id: "CATCH.${fishAcquisition.catchCertificateNumber}",
                name: "CATCH.${fishAcquisition.catchCertificateNumber}.pdf",
                type: "application/pdf",
              ),
            ],
          ).toJson()
          ..remove('eventLabel')
          ..remove('eventType');

    final originCertificate =
        FishAcquisitionEvent.certificate(
            certificateId:
                "urn:tilkal:platform:certif:ORIGIN.${fishAcquisition.certificateOfOriginNumber}",
            certificateType: "ORIGIN",
            eventTime: fishAcquisition.dateOfLanding.toUtc(),
            batchNumber: speciesAndBatchNumber,
            attachments: [
              Attachment(
                id: "ORIGIN.${fishAcquisition.certificateOfOriginNumber}",
                name: "ORIGIN.${fishAcquisition.certificateOfOriginNumber}.pdf",
                type: "application/pdf",
              ),
            ],
          ).toJson()
          ..remove('eventLabel')
          ..remove('eventType');

    final annexCertificate =
        FishAcquisitionEvent.certificate(
            certificateId:
                "urn:tilkal:platform:certif:ANNEX.${fishAcquisition.annex}",
            certificateType: "ANNEX",
            eventTime: fishAcquisition.dateOfIssue.toUtc(),
            batchNumber: speciesAndBatchNumber,
            attachments: [
              Attachment(
                id: "ANNEX.${fishAcquisition.annex}",
                name: "ANNEX.${fishAcquisition.annex}.pdf",
                type: "application/pdf",
              ),
            ],
          ).toJson()
          ..remove('eventLabel')
          ..remove('eventType');

    final events = [
      harvestEvent,
      receivingEvent,
      catchCertificate,
      originCertificate,
      annexCertificate,
    ];

    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(events),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postCanning(Canning canning) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );

    final masterData = CanningEvent.masterData(
      id:
          "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      attributes: {
        "urn:tilkal:platform:mda#boxNetWeight(KG)":
            canning.processedProductWeight.toInt().toString(),
        "urn:tilkal:platform:mda#bestBeforeDate":
            canning.expirationDate.toIso8601String(),
      },
    );

    final inputQuantityList = [
      QuantityList(
        epcClass:
            "urn:tilkal:platform:idpat:sgtin:class:diversomare.katsuwonuspelamis.${canning.rawFishBatchNumber}",
        quantity: canning.processedQuantity,
        uom: "KGM",
      ),
    ];

    final outputQuantityList = [
      QuantityList(
        epcClass:
            "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
        quantity: canning.processedProductWeight,
        uom: "KGM",
      ),
    ];

    final transformationEvent = CanningEvent.transformation(
      eventTime: canning.dateOfIssue,
      bizLocation: "urn:tilkal:platform:id:sgln:loc:diversomare.asiservy",
      inputQuantityList: inputQuantityList,
      outputQuantityList: outputQuantityList,
    );

    final veterinary1 = CanningEvent.bizTransaction(
      id:
          "urn:tilkal:platform:certif:VETERINARY.${canning.veterinaryCertificate1}",
      type: "CERTIFICATE",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      disposition: "WAITING",
      attributes: {
        "certificateType": "VETERINARY",
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "VETERINARY.${canning.veterinaryCertificate1}",
            name: "VETERINARY.${canning.veterinaryCertificate1}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
    );

    final veterinary2 = CanningEvent.bizTransaction(
      id:
          "urn:tilkal:platform:certif:VETERINARY.${canning.veterinaryCertificate2}",
      type: "CERTIFICATE",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      disposition: "WAITING",
      attributes: {
        "certificateType": "VETERINARY",
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "VETERINARY.${canning.veterinaryCertificate2}",
            name: "VETERINARY.${canning.veterinaryCertificate2}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
    );

    final purchaseOrder = CanningEvent.bizTransaction(
      id: "urn:tilkal:platform:po:CANNING.${canning.canningBillNumber}",
      type: "PURCHASE ORDER",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      bizLocation: "urn:tilkal:platform:id:sgln:loc:diversomare.asiservy",
      disposition: "WAITING",
      bizTransactionList: [
        "urn:tilkal:platform:inv:SALE.${canning.saleInvoice}",
      ],
      sourceList: [
        SourceItem(
          source: "urn:tilkal:platform:id:sgln:loc:diversomare.asiservy",
        ),
      ],
      destinationList: [
        DestinationItem(
          destination:
              "urn:tilkal:platform:id:sgln:loc:diversomare.diversomare",
        ),
      ],
      quantityList: [
        QuantityList(
          epcClass:
              "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
        ),
      ],
      attributes: {
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "CANNING.${canning.canningBillNumber}",
            name: "CANNING.${canning.canningBillNumber}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
    );

    final invoice = CanningEvent.bizTransaction(
      id: "urn:tilkal:platform:inv:SALE.${canning.saleInvoice}",
      type: "INVOICE",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      bizLocation:
          "urn:tilkal:platform:id:sgln:loc:diversomare.gorodskoysupermarket",
      disposition: "WAITING",
      sourceList: [
        SourceItem(
          source: "urn:tilkal:platform:id:sgln:loc:diversomare.diversomare",
        ),
      ],
      destinationList: [
        DestinationItem(
          destination:
              "urn:tilkal:platform:id:sgln:loc:diversomare.gorodskoysupermarket",
        ),
      ],
      quantityList: [
        QuantityList(
          epcClass:
              "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
        ),
      ],
      attributes: {
        "urn:tilkal:platform:mda#bboxQuantity(PC)":
            canning.processedQuantity.toInt().toString(),
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "SALE.${canning.saleInvoice}",
            name: "SALE.${canning.saleInvoice}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
    );

    final purchaseOrderConfirmation = CanningEvent.bizTransaction(
      id: "urn:tilkal:platform:poc:CANNING.${canning.canningBillNumber}",
      type: "PURCHASE ORDER CONFIRMATION",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      bizLocation: "urn:tilkal:platform:id:sgln:loc:diversomare.asiservy",
      disposition: "WAITING",
      bizTransactionList: [
        "urn:tilkal:platform:po:${canning.canningBillNumber}",
      ],
      sourceList: [
        SourceItem(
          source: "urn:tilkal:platform:id:sgln:loc:diversomare.asiservy",
        ),
      ],
      destinationList: [
        DestinationItem(
          destination:
              "urn:tilkal:platform:id:sgln:loc:diversomare.diversomare",
        ),
      ],
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
      attributes: {
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "CANNING.${canning.canningBillNumber}",
            name: "CANNING.${canning.canningBillNumber}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
    );

    final certificate1 = CanningEvent.bizTransaction(
      id:
          "urn:tilkal:platform:certif:NONREUSABLEPACK.${canning.canningBillNumber}",
      type: "CERTIFICATE",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      disposition: "WAITING",
      attributes: {
        "urn:tilkal:platform:mda#certificateType": "VETERINARY",
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "NONREUSABLEPACK.${canning.canningBillNumber}",
            name: "NONREUSABLEPACK.${canning.canningBillNumber}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
    );

    final certificate2 = CanningEvent.bizTransaction(
      id: "urn:tilkal:platform:certif:ANALYSIS.${canning.canningBillNumber}",
      type: "CERTIFICATE",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      disposition: "WAITING",
      attributes: {
        "urn:tilkal:platform:mda#certificateType": "ANALYSIS",
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "ANALYSIS.${canning.canningBillNumber}",
            name: "ANALYSIS.${canning.canningBillNumber}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
    );

    final certificate3 = CanningEvent.bizTransaction(
      id: "urn:tilkal:platform:certif:CONFBADGEPLUS.${canning.canningBillNumber}",
      type: "CERTIFICATE",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      disposition: "WAITING",
      attributes: {
        "urn:tilkal:platform:mda#certificateType": "CONFBADGEPLUS",
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "CONFBADGEPLUS.${canning.canningBillNumber}",
            name: "CONFBADGEPLUS.${canning.canningBillNumber}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
    );

    final certificate4 = CanningEvent.bizTransaction(
      id: "urn:tilkal:platform:certif:CONFORMITY.${canning.canningBillNumber}",
      type: "CERTIFICATE",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      disposition: "WAITING",
      attributes: {
        "urn:tilkal:platform:mda#certificateType": "CONFORMITY",
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "CONFORMITY.${canning.canningBillNumber}",
            name: "CONFORMITY.${canning.canningBillNumber}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
    );

    final certificate5 = CanningEvent.bizTransaction(
      id: "urn:tilkal:platform:certif:MICROBIAL.${canning.canningBillNumber}",
      type: "CERTIFICATE",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      disposition: "WAITING",
      attributes: {
        "urn:tilkal:platform:mda#certificateType": "MICROBIAL",
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "MICROBIAL.${canning.canningBillNumber}",
            name: "MICROBIAL.${canning.canningBillNumber}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
    );

    final certificate6 = CanningEvent.bizTransaction(
      id:
          "urn:tilkal:platform:certif:FUMIGATIONFREE.${canning.canningBillNumber}",
      type: "CERTIFICATE",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      disposition: "WAITING",
      attributes: {
        "urn:tilkal:platform:mda#certificateType": "FUMIGATIONFREE",
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "FUMIGATIONFREE.${canning.canningBillNumber}",
            name: "FUMIGATIONFREE.${canning.canningBillNumber}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
    );

    final certificate7 = CanningEvent.bizTransaction(
      id: "urn:tilkal:platform:certif:HEAVYMETAL.${canning.canningBillNumber}",
      type: "CERTIFICATE",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      disposition: "WAITING",
      attributes: {
        "urn:tilkal:platform:mda#certificateType": "HEAVYMETAL",
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "HEAVYMETAL.${canning.canningBillNumber}",
            name: "HEAVYMETAL.${canning.canningBillNumber}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
    );

    final certificate8 = CanningEvent.bizTransaction(
      id: "urn:tilkal:platform:certif:NOGMO.${canning.canningBillNumber}",
      type: "CERTIFICATE",
      eventTime: canning.dateOfIssue.toUtc(),
      eventTimeZoneOffset: "+02:00",
      disposition: "WAITING",
      attributes: {
        "urn:tilkal:platform:mda#certificateType": "NOGMO",
        "urn:tilkal:platform:mda#attachment": [
          Attachment(
            id: "NOGMO.${canning.canningBillNumber}",
            name: "NOGMO.${canning.canningBillNumber}.pdf",
            type: "application/pdf",
          ).toJson(),
        ],
      },
      epcList: [
        "${canning.processedProduct!.rowId.replaceAll('*', '')}${canning.canFishBatchNumber}",
      ],
    );

    final canningEvent = [
      masterData,
      transformationEvent,
      veterinary1,
      veterinary2,
      purchaseOrder,
      invoice,
      purchaseOrderConfirmation,
      certificate1,
      certificate2,
      certificate3,
      certificate4,
      certificate5,
      certificate6,
      certificate7,
      certificate8,
    ];

    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(canningEvent),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postPackingList(PackingList packingList) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );

    final certificate = PackingListEvent.certificate(
      dateOfShipment: packingList.dateOfShipment.toUtc(),
      packingListNumber: packingList.packingListNumber,
      containerNumber: packingList.containerNumber,
      processedProductRowId:
          packingList.canningList!.first.processedProduct!.rowId,
    );

    final packingEvent = [certificate];

    for (var canning in packingList.canningList!) {
      packingEvent.add(
        PackingListEvent.aggregationEvent(
          packingListNumber: packingList.packingListNumber,
          containerNumber: packingList.containerNumber,
          dateOfShipment: packingList.dateOfShipment.toUtc(),
          processedProductRowId: canning.processedProduct!.rowId,
          processedQuantity: canning.processedQuantity.toInt().toString(),
          rawFishBatchNumber: canning.rawFishBatchNumber,
          canFishBatchNumber: canning.canFishBatchNumber,
        ),
      );
    }

    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(packingEvent),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postTunaShipping(TunaShipping tunaShipping) {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );

    final shipping = TunaShippingEvent.shipping(
      eventID: "urn:tilkal:platform:event:22184463313737015000",
      eventTime: tunaShipping.dateOfLoading.toUtc(),
      transporterId: tunaShipping.transporterName,
      transporterVesselId: tunaShipping.transporterVesselName,
      portOfLoadingId: tunaShipping.portOfLoading,
      portOfDischargeId: tunaShipping.portOfDischarge,
      containerIds: tunaShipping.containerNumbers,
      processedProductRowId: tunaShipping.processedProductRowId,
    );

    final transporting = TunaShippingEvent.transporting(
      eventID: "urn:tilkal:platform:event:22184463313737015000",
      eventTime: tunaShipping.dateOfLoading.toUtc(),
      transporterId: tunaShipping.transporterName,
      transporterVesselId: tunaShipping.transporterVesselName,
      portOfLoadingId: tunaShipping.portOfLoading,
      portOfDischargeId: tunaShipping.portOfDischarge,
      containerIds: tunaShipping.containerNumbers,
      processedProductRowId: tunaShipping.processedProductRowId,
    );

    final receiving = TunaShippingEvent.receiving(
      eventID: "urn:tilkal:platform:event:22184463313737015000",
      eventTime: tunaShipping.dateOfDischarge.toUtc(),
      transporterId: tunaShipping.transporterName,
      transporterVesselId: tunaShipping.transporterVesselName,
      portOfLoadingId: tunaShipping.portOfLoading,
      portOfDischargeId: tunaShipping.portOfDischarge,
      containerIds: tunaShipping.containerNumbers,
      processedProductRowId: tunaShipping.processedProductRowId,
    );

    final billOfLadingAttachment = Attachment(
      id: "LADING.${tunaShipping.billOfLadingNumber}",
      name: "LADING.${tunaShipping.billOfLadingNumber}.pdf",
      type: "application/pdf",
    );

    final bizTransaction = TunaShippingEvent.billOfLading(
      billOfLadingId: tunaShipping.billOfLadingNumber,
      eventTime: tunaShipping.dateOfDischarge.toUtc(),
      transporterId: tunaShipping.transporterName,
      containerIds: tunaShipping.containerNumbers,
      attachments: [billOfLadingAttachment],
      processedProductRowId: tunaShipping.processedProductRowId,
    );

    final tunaShippingEvent = [
      shipping,
      transporting,
      receiving,
      bizTransaction,
    ];

    return authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(tunaShippingEvent),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postFishing(List<Fishing> fishing) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    final fishingEvents =
        fishing
            .map(
              (e) => FishingEvent(
                eventTime: e.eventTime?.toUtc(),
                quantityList: e.quantityList,
                bizLocation: e.bizLocation,
                readPoint: e.readPoint,
                extensions: Extensions(
                  comments: [e.fishingMethod.toLowerCase()],
                  properties: {
                    "fishingMethod": e.fishingMethod,
                    "typeOfBait": e.typeOfBait,
                    "species": "Octopus vulgaris",
                    "speciesPart": e.speciesPart,
                    "tripId": e.tripId,
                  },
                ),
              ),
            )
            .toList();
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(fishingEvents),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postAuction(Auction auction) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    DateTime? auctionBizTransactionTime;
    DateTime? auctionEventTime;
    if (auction.eventTime != null) {
      auctionBizTransactionTime = auction.eventTime!.toUtc();
      auctionEventTime = auction.eventTime!.toUtc().add(
        const Duration(seconds: 1),
      );
    }
    final auctionBizTransaction = BizTransaction(
      id: auction.id,
      type: "Auction",
      eventTime: auctionBizTransactionTime,
      quantityList: auction.quantityList,
      sourceList: const [
        SourceList(source: 'urn:tilkal:platform:id:sgln:loc:port.01'),
      ],
      destinationList: auction.destinationList,
      attributes: auction.attributes,
    );
    final auctionEvent = ShippingEvent.fromStakeholderId(
      eventTime: auctionEventTime,
      quantityList: auction.quantityList,
      location: auction.location,
      bizTransactionList: [
        BizTransactionList(
          bizTransaction: auction.id,
          type: "urn:tilkal:platform:btt:Auction",
        ),
      ],
      extensions: const Extensions(
        comments: [
          "auction", //Trade
        ],
      ),
    );
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode([auctionBizTransaction, auctionEvent]),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  List<Object> _toDistributionEvents(Distribution distribution) {
    final QuantityList quantityList = QuantityList(
      quantity: distribution.weightPackage,
      epcClass: distribution.batchNumber,
    );
    final receiving = ReceivingEvent.fromStakeholderId(
      eventTime: distribution.receptionDate?.toUtc(),
      quantityList: [quantityList],
      location: distribution.locationId,
      extensions: Extensions(
        comments: const ["distribution"],
        properties: {
          "vehicleId": distribution.vehicleId,
          "certifiedBy": distribution.certifiedBy,
          "idDistributor": distribution.idDistributor,
          "idTradingPartner": distribution.idTradingPartner,
        },
      ),
    );

    final shipping = ShippingEvent.fromStakeholderId(
      eventTime: distribution.transactionDate?.toUtc(),
      quantityList: [quantityList],
      location: distribution.locationId,
      extensions: const Extensions(comments: ["distribution"]),
    );
    return [receiving, shipping];
  }

  List<Object> _toSeaBreamDistributionEvents(Distribution distribution) {
    final QuantityList quantityList = QuantityList(
      quantity: distribution.weightPackage,
      epcClass: distribution.batchNumber,
    );
    final receiving = ReceivingEvent.fromStakeholderId(
      eventTime: distribution.receptionDate?.toUtc(),
      quantityList: [quantityList],
      location: distribution.locationId,
      extensions: Extensions(
        comments: const ["shipping"],
        properties: {
          "vehicleId": distribution.vehicleId,
          "certifiedBy": distribution.certifiedBy,
          "idDistributor": distribution.idDistributor,
          "idTradingPartner": distribution.idTradingPartner,
        },
      ),
    );

    final shipping = ShippingEvent.fromStakeholderId(
      eventTime: distribution.transactionDate?.toUtc(),
      quantityList: [quantityList],
      location: distribution.locationId,
      extensions: const Extensions(comments: ["shipping"]),
    );
    return [receiving, shipping];
  }

  Future<String> postDistribution(Distribution distribution) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(_toDistributionEvents(distribution)),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postDistributions(List<Distribution> distributions) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    List<Object> distributionEvents = List.empty(growable: true);
    for (var distribution in distributions) {
      distributionEvents.addAll(_toDistributionEvents(distribution));
    }
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(distributionEvents),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postSeaBreamDistributions(
    List<Distribution> distributions,
  ) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    List<Object> distributionEvents = List.empty(growable: true);
    for (var distribution in distributions) {
      distributionEvents.addAll(_toSeaBreamDistributionEvents(distribution));
    }
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(distributionEvents),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  List<Object> _toPackagingEvents(Packaging packaging) {
    final currentTimestamp = DateTime.now().millisecondsSinceEpoch;
    final QuantityList quantityListOutputDto = QuantityList(
      quantity: packaging.boxNetWeight,
      epcClass: packaging.batchNumber,
    );
    final packagingEvent = PackagingEvent(
      bizLocation: "urn:tilkal:platform:id:sgln:loc:${packaging.locationId}",
      eventTime: packaging.packagingDate.toUtc(),
      inputQuantityList:
          packaging.defaultBatchNumber.isNotEmpty
              ? {"epcClass": packaging.defaultBatchNumber}
              : null, // --> Num de lot SmartWater
      outputQuantityList: [quantityListOutputDto],
      extensions: Extensions(
        comments: const ["packing"],
        properties: {
          "pieces": packaging.pieces,
          "certifiedBy": packaging.certifiedBy,
        },
      ),
    );

    final packagingMasterData = MasterData(
      id: packaging.batchNumber,
      vocabulary: Vocabulary.epcClass,
      locale: "en-US",
      attributes: {
        "urn:tilkal:platform:mda#boxNetWeight(KG)":
            packaging.boxNetWeight, // Poids net de la boite saisie
        "urn:tilkal:platform:mda#marketableSize(G)": packaging
            .marketableSizeRange
            .label
            .removeStringIfContains("g")
            .removeStringIfContains(" "), // sélectionné
        "urn:tilkal:platform:mda#bestBeforeDate":
            packaging.bestBeforeDate, // générée
        "urn:tilkal:platform:mda#freshnessGrade":
            packaging.freshnessGrade.label, // saisie
        "urn:tilkal:platform:mda#materialsOfPackaging":
            packaging.materialOfPackaging
                .map((e) => e.label)
                .toList(), // sélectionné(s)
        "urn:tilkal:platform:mda#part":
            packaging.freshFishWhole.label, // saisie
      },
    );

    final packagingBizTransaction = BizTransaction.fromBizType(
      bizType: BizTransactionType.sale,
      locationId: packaging.locationId,
      eventTime: packaging.arrivalDate.toUtc(),
      quantityList: [quantityListOutputDto],
      id:
          "urn:tilkal:platform:sale:$_stakeHolderUnit.000013000000222-$currentTimestamp",
    );
    return [packagingEvent, packagingMasterData, packagingBizTransaction];
  }

  Future<String> postPackagings(List<Packaging> packagings) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    List<Object> packagingEvents = List.empty(growable: true);
    for (var packaging in packagings) {
      packagingEvents.addAll(_toPackagingEvents(packaging));
    }
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(packagingEvents),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postPackaging(Packaging packaging) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    final packagingEvents = _toPackagingEvents(packaging);
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(packagingEvents),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  List<Object> _toRetailEvent(Retail retail) {
    final currentTimestamp = DateTime.now().millisecondsSinceEpoch;
    final QuantityList quantityListDto = QuantityList(
      epcClass: retail.batchNumber,
    );
    final receivingStep = ReceivingEvent(
      eventTime: retail.receptionDate.toUtc(),
      quantityList: [quantityListDto],
      action: "OBSERVE",
      bizStep: "urn:epcglobal:cbv:bizstep:receiving",
      bizLocation: "urn:tilkal:platform:id:sgln:loc:${retail.locationId}",
      extensions: const Extensions(comments: ["distribution"]),
    );
    final bizTransaction = BizTransaction.fromBizType(
      bizType: BizTransactionType.trade,
      locationId: retail.locationId,
      eventTime: retail.receptionDate.toUtc(),
      quantityList: [quantityListDto],
      id:
          'urn:tilkal:platformTrade:$_stakeHolderUnit.000003000000033-$currentTimestamp',
    );
    return [receivingStep, bizTransaction];
  }

  Future<String> postRetails(List<Retail> retails) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    List<Object> retailEvents = List.empty(growable: true);
    for (var retail in retails) {
      retailEvents.addAll(_toRetailEvent(retail));
    }
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(retailEvents),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  List<Object> _toMeagreRetailEvent(Retail retail) {
    final currentTimestamp = DateTime.now().millisecondsSinceEpoch;
    final QuantityList quantityListDto = QuantityList(
      epcClass: retail.batchNumber,
    );
    final receivingStep = ReceivingEvent(
      eventTime: retail.receptionDate.toUtc(),
      quantityList: [
        QuantityList(epcClass: retail.batchNumber, quantity: retail.quantity),
      ],
      action: "OBSERVE",
      bizStep: "urn:epcglobal:cbv:bizstep:receiving",
      bizLocation:
          "urn:tilkal:platform:id:sgln:loc:seaentia.${retail.idTradingPartner}",
      extensions: const Extensions(comments: ["restaurant"]),
    );
    final bizTransaction = BizTransaction.fromBizType(
      bizType: BizTransactionType.trade,
      locationId: "seaentia.${retail.idTradingPartner}",
      eventTime: retail.receptionDate.toUtc(),
      quantityList: [quantityListDto],
      id:
          'urn:tilkal:platformTrade:$_stakeHolderUnit.000003000000033-$currentTimestamp',
    );
    return [receivingStep, bizTransaction];
  }

  Future<String> postMeagreRetails(List<Retail> retails) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    List<Object> retailEvents = List.empty(growable: true);
    for (var retail in retails) {
      retailEvents.addAll(_toMeagreRetailEvent(retail));
    }
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(retailEvents),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postRetail(Retail retail) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode([retail]),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json",
      },
    );
  }

  Future<String> postSale(Sale sale) async {
    assert(
      _dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
      "Stakeholder ID and unit are required",
    );

    List<String> results = [];

    for (var packingList in sale.packingLists) {
      List<ChildEPCs> childEPCs = [];
      int totalQuantity = 0;

      if (packingList.canningList != null) {
        for (var canning in packingList.canningList!) {
          childEPCs.add(
            ChildEPCs(
              epcClass:
                  "urn:epc:class:lgtin:${(canning.processedProduct!.rowId.split(".").take(2).toList().join(".")).split(":").last}.${canning.canFishBatchNumber}",
            ),
          );
          totalQuantity += canning.processedQuantity.toInt();
        }
      }

      final unpackingEvent = SaleEvent(
        eventType: "AggregationEvent",
        eventTime: sale.dateOfService.toUtc(),
        eventTimeZoneOffset: "+02:00",
        bizLocation: sale.client.rowId,
        bizStep: "urn:epcglobal:cbv:bizstep:unpacking",
        disposition: "urn:epcglobal:cbv:disp:active",
        action: "DELETE",
        childEPCs: childEPCs,
        parentID:
            "urn:epc:id:sscc:${packingList.canningList!.first.processedProduct!.rowId.split(".").first.split(":").last}:${packingList.containerNumber}",
        extensions: const {"comments": "unpacking"},
        attributes: {
          "urn:tilkal:platform:mda#bboxQuantity(PC)": totalQuantity.toString(),
        },
      );

      final result = await authenticatedRequest<String>(
        _dio!,
        _endpoint,
        method: 'POST',
        data: jsonEncode([unpackingEvent]),
        queryParameters: {
          'channel': _channel,
          'type': "application/x.tilkal.epcis+json",
        },
      );

      results.add(result);
    }
    return results.join('\n');
  }
}
