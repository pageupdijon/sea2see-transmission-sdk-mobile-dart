import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:sea2see_transmission/sea2see_transmission.dart';

void main() {
  final log = Logger("AuthenticationTest");
  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((record) {
    print('${record.level.name}: ${record.time}: ${record.message}');
  });
  late Sea2seeTransmissionClient client;

  setUp(() async {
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
  });

  test('sign in is not null', () async {
    final result = await client.signIn("gcarbonare@pageup.fr", "GCpu1203!!!!");
    log.info('signInUser result : $result');
    expect(result, isNotNull);
  });

  test('sign out is true', () async {
    final result = await Sea2seeTransmissionClient().signOut();
    expect(result, isTrue);
  });
}
