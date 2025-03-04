import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:sea2see_transmission/sea2see_transmission.dart';
import 'package:sea2see_transmission/src/models/up/up.dart';

void main() {
  final log = Logger("PublishTest");
  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((record) {
    print('${record.level.name}: ${record.time}: ${record.message}');
  });
  late Sea2seeTransmissionClient client;

  setUpAll(() async {
    client = Sea2seeTransmissionClient();
    await client.initialize(
      retrieveServerAddress: "https://pageup.sea2see-test.tilkal.net",
      publishServerAddress: "https://pageup-node.sea2see-test.tilkal.net",
      poolId: "eu-central-1_NQVJmcbUS",
      clientId: "hohf38kqj4plllqoqoqmihuak",
      channel: "pageup.sea2see",
      stakeHolderId: "GENFROCO000000022",
      stakeHolderUnit: "genfroco-trade",
    );
    await client.signIn("gcarbonare@pageup.fr", "GCpu1203!!!!");
  });

  test('post packing is not null', () async {
    final packing = Packing(
      eventTime: DateTime.now(),
      epcList: [
        "urn:tilkal:platform:id:sgln:loc:smartwater-facility.23a26d9b-3f3c-44b3-9367-5499c7813d86",
      ],
    );
    final result = await client.postPacking(packing);
    log.info('landing result : $result');
    expect(
      () async => result,
      isA<void>(),
    );
  });
  // test('post receiving is not null', () async {
  //   final receiving = Receiving(
  //     eventTime: DateTime.parse("2024-10-31T13:18:00.000Z"),
  //     quantityList: const [
  //       QuantityList(
  //           epcClass:
  //               "urn:tilkal:platform:id:lgtin:class:fuseta.000001.0050381304426",
  //           quantity: 50.0,
  //           uom: "KGM")
  //     ],
  //   );
  //   final result = await client.postReceiving(receiving);
  //   log.info('receiving result : $result');
  //   expect(
  //     () async => result,
  //     isA<void>(),
  //   );
  // });

  // test('post shipping is not null', () async {
  //   final shipping = Shipping(
  //     eventTime: DateTime.parse("2024-10-31T13:18:00.000Z"),
  //     quantityList: const [
  //       QuantityList(
  //           epcClass:
  //               "urn:tilkal:platform:id:lgtin:class:fuseta.000001.0050381304426",
  //           quantity: 50.0,
  //           uom: "KGM")
  //     ],
  //   );
  //   final result = await client.postShipping(shipping);
  //   log.info('shipping result : $result');
  //   expect(
  //     () async => result,
  //     isA<void>(),
  //   );
  // });

  test('post landing is not null', () async {
    final landing = Landing(
      eventTime: DateTime.parse("2024-10-31T13:18:00.000Z"),
      quantityList: const [
        QuantityList(
            epcClass:
                "urn:tilkal:platform:id:lgtin:class:fuseta.000001.0050381304426",
            quantity: 50.0,
            uom: "KGM")
      ],
      sourceList: const [
        SourceList(
            type: "urn:epcglobal:cbv:sdt:owning_party",
            source: "urn:tilkal:platform:id:sgln:loc:boat.1111.01")
      ],
    );
    final result = await client.postLanding(landing);
    log.info('landing result : $result');
    expect(
      () async => result,
      isA<void>(),
    );
  });

  test('jsonEncode landingEvent', () async {
    final landing = Landing(
      eventTime: DateTime.parse("2024-10-31T13:18:00.000Z"),
      quantityList: const [
        QuantityList(
            epcClass:
                "urn:tilkal:platform:id:lgtin:class:fuseta.000001.0050381304426",
            quantity: 50.0,
            uom: "KGM")
      ],
      sourceList: const [
        SourceList(
            type: "urn:epcglobal:cbv:sdt:owning_party",
            source: "urn:tilkal:platform:id:sgln:loc:boat.1111.01")
      ],
    );
    final landingEvent = LandingEvent.fromSourceList(
      eventTime: landing.eventTime,
      quantityList: landing.quantityList,
      source: landing.sourceList,
    );

    expect(jsonEncode(landingEvent), throwsA(null));
  });

  test('post fishing is not null', () async {
    final fishing = [
      Fishing(
        eventTime: DateTime.parse("2024-10-31T10:18:00.000Z"),
        quantityList: const [
          QuantityList(
              epcClass:
                  "urn:tilkal:platform:id:lgtin:class:fuseta.000001.0050381304426",
              quantity: 50.0,
              uom: "KGM")
        ],
        bizLocation: "urn:tilkal:platform:id:sgln:loc:port.01",
        readPoint: "urn:tilkal:platform:id:sgln:loc:region.Sotavento",
        fishingMethod: "Traps",
        typeOfBait: "Dead",
        species: "Octopus",
        speciesPart: "Gutted",
      )
    ];
    final result = await client.postFishing(fishing);
    log.info('fishing result : $result');
    expect(
      () async => result,
      isA<void>(),
    );
  });

  test('post auction is not null', () async {
    final auction = Auction(
        eventTime: DateTime.parse("2024-10-31T14:34:15.763823Z"),
        id: "urn:tilkal:platform:delivery:CONTRACT_FUSETA_AUCTION_0030385255763",
        destinationList: const [
          DestinationList(
              destination: "urn:tilkal:platform:id:sgln:loc:buyer.marco")
        ],
        quantityList: const [
          QuantityList(
              epcClass:
                  "urn:tilkal:platform:id:lgtin:class:fuseta.000001.0060383530594",
              quantity: 500.0,
              uom: "KGM")
        ],
        attributes: const {
          "urn:tilkal:platform:mda#boxes": [
            AuctionAttributes(
              boxNumber: "006",
              estimatedPricePaidToBoat: 5,
            )
          ]
        });
    final result = await client.postAuction(auction);
    log.info('auction result : $result');
    expect(
      () async => result,
      isA<void>(),
    );
  });

  test('post distribution is not null', () async {
    const distribution = Distribution(batchNumber: '');
    final result = await client.postDistribution(distribution);
    log.info('distribution result : $result');
    expect(
      () async => result,
      isA<void>(),
    );
  });

  test('post packaging is not null', () async {
    final packaging = Packaging(
      defaultBatchNumber: '',
      batchNumber: '',
      freshFishWhole: WholeFishPart.entire,
      marketableSizeRange: LightMarketableSizeRange.threeHundredToFourHundred,
      materialOfPackaging: const [MaterialOfPackaging.ldpe],
      isTemperatureDuringTransportBetween0and2: true,
      freshnessGrade: FreshnessGrade.a,
      boxNetWeight: 500,
      pieces: 10,
      arrivalDate: DateTime.now(),
      departureDate: DateTime.now(),
      bestBeforeDate: DateTime.now(),
      certifiedBy: "",
    );
    final result = await client.postPackaging(packaging);
    log.info('packaging result : $result');
    expect(
      () async => result,
      isA<void>(),
    );
  });

  test('post retail is not null', () async {
    final retail = Retail(
      batchNumber: '',
      receptionDate: DateTime.now(),
    );
    final result = await client.postRetail(retail);
    log.info('retail result : $result');
    expect(
      () async => result,
      isA<void>(),
    );
  });
}
