import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:sea2see_transmission/src/enums/enums.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';
import 'package:sea2see_transmission/src/models/base/biz_transactions/biz_transaction.dart';
import 'package:sea2see_transmission/src/models/base/master_data.dart';
import 'package:sea2see_transmission/src/models/models.dart';
import 'package:sea2see_transmission/src/models/up/distribution/distribution.dart';
import 'package:sea2see_transmission/src/common/shared.dart';
import 'package:sea2see_transmission/src/common/extensions.dart';
import 'package:sea2see_transmission/src/models/up/packing/packing.dart';
import 'package:sea2see_transmission/src/models/up/packing/packing_event.dart';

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
    _dio = Dio(BaseOptions(
      baseUrl: baseServerAddress,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
      contentType: 'application/json',
    ));

    // Add interceptors if needed
    _dio!.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }

  Future<String> postReceiving(Receiving receiving) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");
    final receivingEvent = ReceivingEvent.fromStakeholderId(
      eventTime: receiving.eventTime,
      quantityList: receiving.quantityList,
      location: receiving.locationId,
    );
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode([
        receivingEvent,
      ]),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postShipping(Shipping shipping) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");
    final shippingEvent = ShippingEvent.fromStakeholderId(
      eventTime: shipping.eventTime,
      quantityList: shipping.quantityList,
      location: shipping.locationId,
    );
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode([
        shippingEvent,
      ]),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postLanding(Landing landing) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");
    final landingEvent = LandingEvent.fromSourceList(
      eventTime: landing.eventTime,
      quantityList: landing.quantityList,
      source: landing.sourceList,
    );
    final commissioningSizing = LandingEvent.fromSourceList(
      eventTime: landing.eventTime,
      bizStep: 'urn:epcglobal:cbv:bizstep:commissioning',
      quantityList: landing.quantityList,
      source: landing.sourceList,
      extensions: const Extensions(
        comments: [
          "sizing",
        ],
      ),
    );
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode([landingEvent, commissioningSizing]),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postPacking(Packing packing) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");

    final epcCommissioningStep = PackingEvent(
      eventTime: packing.eventTime,
      bizLocation: "urn:tilkal:platform:id:sgln:loc:${packing.location}",
      epcList: packing.epcList,
    );
    final ssccCommissioningStep = PackingEvent(
      eventTime: packing.eventTime,
      bizLocation: "urn:tilkal:platform:id:sgln:loc:${packing.location}",
      epcList: [packing.sscc],
    );
    final packingStep = PackingEvent(
      eventType: "AggregationEvent",
      bizStep: "urn:epcglobal:cbv:bizstep:packing",
      eventTime: packing.eventTime,
      parentID: packing.sscc,
      childEPCs: packing.epcList,
      bizLocation: "urn:tilkal:platform:id:sgln:loc:${packing.location}",
      extensions: null,
    );
    final shippingStepSscc = PackingEvent.getShippingEvent(
        packing.eventTime, [packing.sscc], packing.location);
    final receivingStep = PackingEvent.getReceivingEvent(
        packing.eventTime, packing.sscc, packing.location);
    final shippingStepEpc = PackingEvent.getShippingEvent(
        packing.eventTime, packing.epcList, packing.location);
    final json = jsonEncode(
      [
        epcCommissioningStep,
        ssccCommissioningStep,
        packingStep,
        shippingStepSscc,
        receivingStep,
        shippingStepEpc,
      ],
    );
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: json,
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postFishing(List<Fishing> fishing) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");
    final fishingEvents = fishing
        .map(
          (e) => FishingEvent(
            eventTime: e.eventTime,
            quantityList: e.quantityList,
            bizLocation: e.bizLocation,
            readPoint: e.readPoint,
            extensions: Extensions(
              comments: [e.fishingMethod.toLowerCase()],
              properties: {
                "fishingMethod": e.fishingMethod,
                "typeOfBait": e.typeOfBait,
                "species": e.species,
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
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postAuction(
    Auction auction,
  ) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");
    final auctionBizTransaction = BizTransaction(
      id: auction.id,
      type: "Auction",
      eventTime: auction.eventTime,
      quantityList: auction.quantityList,
      sourceList: const [
        SourceList(source: 'urn:tilkal:platform:id:sgln:loc:port.01')
      ],
      destinationList: auction.destinationList,
      attributes: auction.attributes,
    );
    final auctionEvent = ShippingEvent.fromStakeholderId(
        eventTime: auction.eventTime,
        quantityList: auction.quantityList,
        location: auction.location,
        extensions: const Extensions(
          comments: [
            "auction",
          ],
        ));
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode([
        auctionBizTransaction,
        auctionEvent,
      ]),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  List<Object> _toDistributionEvents(Distribution distribution) {
    final QuantityList quantityList = QuantityList(
      quantity: distribution.weightPackage,
      epcClass: distribution.batchNumber,
    );
    final receiving = ReceivingEvent.fromStakeholderId(
      eventTime: distribution.receptionDate,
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
      eventTime: distribution.transactionDate,
      quantityList: [quantityList],
      location: distribution.locationId,
    );
    return [
      receiving,
      shipping,
    ];
  }

  Future<String> postDistribution(Distribution distribution) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(_toDistributionEvents(distribution)),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postDistributions(List<Distribution> distributions) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");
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
        'type': "application/x.tilkal.epcis+json"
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
      eventTime: packaging.packagingDate,
      inputQuantityList: packaging.defaultBatchNumber.isNotEmpty
          ? [
              {"epcClass": packaging.defaultBatchNumber}
            ]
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
              .marketableSizeRange.label
              .removeStringIfContains("g")
              .removeStringIfContains(" "), // sélectionné
          "urn:tilkal:platform:mda#bestBeforeDate":
              packaging.bestBeforeDate.toIso8601String(), // générée
          "urn:tilkal:platform:mda#freshnessGrade":
              packaging.freshnessGrade.label, // saisie
          "urn:tilkal:platform:mda#materialsOfPackaging": packaging
              .materialOfPackaging
              .map((e) => e.label)
              .toList(), // sélectionné(s)
          "urn:tilkal:platform:mda#part":
              packaging.freshFishWhole.label, // saisie
        });

    final packagingBizTransaction = BizTransaction.fromBizType(
        bizType: BizTransactionType.sale,
        locationId: packaging.locationId,
        eventTime: packaging.arrivalDate,
        quantityList: [quantityListOutputDto],
        id: "urn:tilkal:platform:sale:$_stakeHolderUnit.000013000000222-$currentTimestamp");
    return [
      packagingEvent,
      packagingMasterData,
      packagingBizTransaction,
    ];
  }

  Future<String> postPackagings(List<Packaging> packagings) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");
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
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postPackaging(Packaging packaging) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");
    final packagingEvents = _toPackagingEvents(packaging);
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode(packagingEvents),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  List<Object> _toRetailEvent(Retail retail) {
    final currentTimestamp = DateTime.now().millisecondsSinceEpoch;
    final QuantityList quantityListDto = QuantityList(
      epcClass: retail.batchNumber,
    );
    final bizTransaction = BizTransaction.fromBizType(
      bizType: BizTransactionType.trade,
      locationId: retail.locationId,
      eventTime: retail.receptionDate,
      quantityList: [quantityListDto],
      id: 'urn:tilkal:platformTrade:$_stakeHolderUnit.000003000000033-$currentTimestamp',
    );
    return [bizTransaction];
  }

  Future<String> postRetails(
    List<Retail> retails,
  ) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");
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
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postRetail(Retail retail) async {
    assert(_dio != null || _stakeHolderId != null || _stakeHolderUnit != null,
        "Stakeholder ID and unit are required");
    return await authenticatedRequest<String>(
      _dio!,
      _endpoint,
      method: 'POST',
      data: jsonEncode([retail]),
      queryParameters: {
        'channel': _channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }
}
