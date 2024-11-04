import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:sea2see_transmission/src/enums/enums.dart';
import 'package:sea2see_transmission/src/enums/vocabulary.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';
import 'package:sea2see_transmission/src/models/base/biz_transactions/biz_transaction.dart';
import 'package:sea2see_transmission/src/models/base/master_data.dart';
import 'package:sea2see_transmission/src/models/models.dart';
import 'package:sea2see_transmission/src/models/up/distribution/distribution.dart';
import 'package:sea2see_transmission/src/shared.dart';

class PublishService {
  static const endpoint = "/v2/graphql";
  static const publishEndpoint = "/api/publish";
  static final PublishService _instance = PublishService._internal();
  late final Dio _dio;
  late final String channel;
  late final String stakeHolderId;
  late final String stakeHolderUnit;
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
    this.channel = channel;
    this.stakeHolderId = stakeHolderId;
    this.stakeHolderUnit = stakeHolderUnit;
    _dio = Dio(BaseOptions(
      baseUrl: baseServerAddress,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
      contentType: 'application/json',
    ));

    // Add interceptors if needed
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }

  Future<String> postReceiving(Receiving receiving) async {
    final receivingEvent = ReceivingEvent.fromStakeholderId(
      eventTime: receiving.eventTime,
      quantityList: receiving.quantityList,
      stakeHolderId: stakeHolderId,
    );
    return await authenticatedRequest<String>(
      _dio,
      publishEndpoint,
      method: 'POST',
      data: jsonEncode(
        receivingEvent,
      ),
      queryParameters: {
        'channel': channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postShipping(Shipping shipping) async {
    final shippingEvent = ShippingEvent.fromStakeholderId(
      eventTime: shipping.eventTime,
      quantityList: shipping.quantityList,
      stakeHolderId: stakeHolderId,
    );
    return await authenticatedRequest<String>(
      _dio,
      publishEndpoint,
      method: 'POST',
      data: jsonEncode(
        shippingEvent,
      ),
      queryParameters: {
        'channel': channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postLanding(Landing landing) async {
    final landingEvent = LandingEvent.fromSourceList(
      eventTime: landing.eventTime,
      quantityList: landing.quantityList,
      source: landing.sourceList,
    );
    return await authenticatedRequest<String>(
      _dio,
      publishEndpoint,
      method: 'POST',
      data: jsonEncode(landingEvent),
      queryParameters: {
        'channel': channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postFishing(List<Fishing> fishing) async {
    final fishingEvents = fishing
        .map(
          (e) => FishingEvent(
            eventTime: e.eventTime,
            quantityList: e.quantityList,
            bizLocation: e.bizLocation,
            readPoint: e.readPoint,
            extensions: Extensions(
              comments: const [],
              properties: {
                "fishingMethod": e.fishingMethod,
                "typeOfBait": e.typeOfBait,
                "species": e.species,
                "speciesPart": e.speciesPart,
              },
            ),
          ),
        )
        .toList();
    return await authenticatedRequest<String>(
      _dio,
      publishEndpoint,
      method: 'POST',
      data: jsonEncode(fishingEvents),
      queryParameters: {
        'channel': channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postAuction(
    Auction auction,
  ) async {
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
    return await authenticatedRequest<String>(
      _dio,
      publishEndpoint,
      method: 'POST',
      data: jsonEncode(
        auctionBizTransaction,
      ),
      queryParameters: {
        'channel': channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postDistribution(Distribution distribution) async {
    final QuantityList quantityList = QuantityList(
      quantity: distribution.weightPackage,
      epcClass: distribution.batchNumber,
    );
    final receiving = ReceivingEvent.fromStakeholderId(
      eventTime: distribution.receptionDate,
      quantityList: [quantityList],
      stakeHolderId: stakeHolderId,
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
      stakeHolderId: stakeHolderId,
    );
    return await authenticatedRequest<String>(
      _dio,
      publishEndpoint,
      method: 'POST',
      data: jsonEncode([
        receiving,
        shipping,
      ]),
      queryParameters: {
        'channel': channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postPackaging(Packaging packaging) async {
    final currentTimestamp = DateTime.now().millisecondsSinceEpoch;
    final QuantityList quantityListOutputDto = QuantityList(
      quantity: packaging.boxNetWeight,
      epcClass: packaging.batchNumber,
    );
    final packagingEvent = PackagingEvent(
      eventTime: DateTime.now(),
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
          "urn:tilkal:platform:mda#materialsOfPackaging": [
            packaging.materialOfPackaging.map((e) => e.label).toList()
          ], // sélectionné(s)
          "urn:tilkal:platform:mda#part":
              packaging.freshFishWhole.label, // saisie
        });

    final packagingBizTransaction = BizTransaction.fromBizType(
        bizType: BizTransactionType.sale,
        stakeHolderId: stakeHolderId,
        eventTime: DateTime.now(),
        quantityList: [quantityListOutputDto],
        id: "urn:tilkal:platform:sale:$stakeHolderUnit.000013000000222-$currentTimestamp");
    return await authenticatedRequest<String>(
      _dio,
      publishEndpoint,
      method: 'POST',
      data: jsonEncode([
        packagingEvent,
        packagingMasterData,
        packagingBizTransaction,
      ]),
      queryParameters: {
        'channel': channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }

  Future<String> postRetail(Retail retail) async {
    final currentTimestamp = DateTime.now().millisecondsSinceEpoch;
    final QuantityList quantityListDto = QuantityList(
      quantity: retail.boxNetWeight,
      epcClass: retail.batchNumber,
    );
    final bizTransaction = BizTransaction.fromBizType(
      bizType: BizTransactionType.trade,
      stakeHolderId: stakeHolderId,
      eventTime: retail.receptionDate,
      quantityList: [quantityListDto],
      id: 'urn:tilkal:platformTrade:$stakeHolderUnit.000003000000033-$currentTimestamp',
    );

    return await authenticatedRequest<String>(
      _dio,
      publishEndpoint,
      method: 'POST',
      data: jsonEncode([
        bizTransaction,
      ]),
      queryParameters: {
        'channel': channel,
        'type': "application/x.tilkal.epcis+json"
      },
    );
  }
}
