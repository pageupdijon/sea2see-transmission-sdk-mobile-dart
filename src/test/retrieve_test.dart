import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:sea2see_transmission/sea2see_transmission.dart';

void main() {
  final log = Logger("RetrieveTest");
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
      stakeHolderId: "GENFROCO000000222",
      stakeHolderUnit: "genfroco-trade",
    );
    await client.signIn("gcarbonare@pageup.fr", "GCpu1203!!!!");
  });

  test('get boats is not null', () async {
    final result = await client.getBoats();
    log.info('boats result : $result');
    expect(result, isNotNull);
  });

  test('get fishing zones is not null', () async {
    final result = await client.getFishingZones();
    log.info('fishing zones result : $result');
    expect(result, isNotNull);
  });

  test('get Species is not null', () async {
    final result = await client.getSpecies();
    log.info('Species result : $result');
    expect(result, isNotNull);
  });

  test('get Buyers is not null', () async {
    final result = await client.getBuyers();
    log.info('Buyers result : $result');
    expect(result, isNotNull);
  });

  test('get Packaging is not null', () async {
    final result = await client.getPackaging("rghj");
    log.info('Buyers result : $result');
    expect(result, isNotNull);
  });
}
