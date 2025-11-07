import 'package:sea2see_transmission/sea2see_transmission.dart';
import 'package:sea2see_transmission/src/models/up/sale/sale.dart';
import 'package:sea2see_transmission/src/services/publish_service.dart';
import 'package:sea2see_transmission/src/services/retrieve_service.dart';
import 'package:sea2see_transmission/src/services/authentication_service.dart';

base class Sea2seeTransmissionClient {
  static final Sea2seeTransmissionClient _instance =
      Sea2seeTransmissionClient._internal();

  final AuthenticationService _auth;
  final RetrieveService _retrieveService;
  final PublishService _publishService;

  // Singleton constructor
  factory Sea2seeTransmissionClient() {
    return _instance;
  }

  Sea2seeTransmissionClient._internal()
      : _auth = AuthenticationService(),
        _retrieveService = RetrieveService(),
        _publishService = PublishService();

  // Initialize the client with Cognito credentials
  Future<void> initialize({
    required String poolId,
    required String clientId,
    required String retrieveServerAddress,
    required String publishServerAddress,
    required String channel,
    required String stakeHolderId,
    required String stakeHolderUnit,
  }) async {
    _auth.initialize(poolId, clientId);
    _retrieveService.initialize(retrieveServerAddress);
    _publishService.initialize(
      publishServerAddress,
      channel,
      stakeHolderId,
      stakeHolderUnit,
    );
  }

  // Authentication methods
  Future<bool> signIn(String username, String password) async {
    return _auth.signInUser(username, password);
  }

  Future<bool> signOut() async {
    return _auth.signOutUser();
  }

  // API methods
  Future<List<Boat>> getBoats() async {
    return await _retrieveService.getBoats();
  }

  Future<List<FishingZone>> getFishingZones() async {
    return await _retrieveService.getFishingZones();
  }

  Future<List<Specie>> getSpecies() async {
    return await _retrieveService.getSpecies();
  }

  Future<List<Buyer>> getBuyers() async {
    return await _retrieveService.getBuyers();
  }

  Future<DistributionDown> getDistributions(String batchNumber) async {
    return await _retrieveService.getDistributions(batchNumber);
  }

  Future<PackagingDown> getPackaging(String batchNumber) async {
    return await _retrieveService.getPackaging(batchNumber);
  }

  Future<RetailDown> getRetail(String batchNumber) async {
    return await _retrieveService.getRetail(batchNumber);
  }

  Future<List<FinalProduct>> getFinalProducts() async {
    return await _retrieveService.getFinalProducts();
  }

  Future<List<FishProduct>> getFishProducts() async {
    return await _retrieveService.getFishProducts();
  }

  Future<List<Vessel>> getVessels() async {
    return await _retrieveService.getVessels();
  }

  Future<List<PortOfLoading>> getPortsOfLoading() async {
    return await _retrieveService.getPortsOfLoading();
  }

  Future<List<PortOfDischarge>> getPortsOfDischarge() async {
    return await _retrieveService.getPortsOfDischarge();
  }

  Future<List<Factory>> getFactories() async {
    return await _retrieveService.getFactories();
  }

  Future<List<Consignee>> getConsignees() async {
    return await _retrieveService.getConsignees();
  }

  Future<List<FishingBoat>> getFishingBoats() async {
    return await _retrieveService.getFishingBoats();
  }

  Future<List<TransportCompany>> getTransportCompanies() async {
    return await _retrieveService.getTransportCompanies();
  }

  Future<String> postReceiving(Receiving receiving) async {
    return await _publishService.postReceiving(receiving);
  }

  Future<String> postShipping(Shipping shipping) async {
    return await _publishService.postShipping(shipping);
  }

  Future<String> postLanding(Landing landing) async {
    return await _publishService.postLanding(landing);
  }

  Future<String> postPacking(Packing packing) {
    return _publishService.postPacking(packing);
  }

  Future<String> postFishAcquisition(FishAcquisition fishAcquisition) async {
    return await _publishService.postFishAcquisition(fishAcquisition);
  }

  Future<String> postCanning(Canning canning) async {
    return await _publishService.postCanning(canning);
  }

  Future<String> postPackingList(PackingList packingList) async {
    return await _publishService.postPackingList(packingList);
  }

  Future<String> postTunaShipping(TunaShipping tunaShipping) async {
    return await _publishService.postTunaShipping(tunaShipping);
  }

  Future<String> postFishing(List<Fishing> fishing) async {
    return await _publishService.postFishing(fishing);
  }

  Future<String> postAuction(Auction auction) async {
    return await _publishService.postAuction(auction);
  }

  Future<String> postDistribution(Distribution distribution) async {
    return await _publishService.postDistribution(distribution);
  }

  Future<String> postDistributions(List<Distribution> distributions) async {
    return await _publishService.postDistributions(distributions);
  }

  Future<String> postSeaBreamDistributions(List<Distribution> distributions) async {
    return await _publishService.postSeaBreamDistributions(distributions);
  }

  Future<String> postPackaging(Packaging packaging) async {
    return await _publishService.postPackaging(packaging);
  }

  Future<String> postPackagings(List<Packaging> packagings) async {
    return await _publishService.postPackagings(packagings);
  }

  Future<String> postRetails(List<Retail> retails) async {
    return await _publishService.postRetails(retails);
  }

  Future<String> postMeagreRetails(List<Retail> retails) async {
    return await _publishService.postMeagreRetails(retails);
  }

  Future<String> postRetail(Retail retail) async {
    return await _publishService.postRetail(retail);
  }

  Future<String> postSale(Sale sale) async {
    return await _publishService.postSale(sale);
  }
}
