import 'package:dio/dio.dart';
import 'package:sea2see_transmission/sea2see_transmission.dart';
import 'package:sea2see_transmission/src/models/models.dart';
import 'package:sea2see_transmission/src/common/shared.dart';

class RetrieveService {
  static const _endpoint = "/v2/graphql";
  static final RetrieveService _instance = RetrieveService._internal();
  Dio? _dio;

  // Singleton constructor
  factory RetrieveService() {
    return _instance;
  }

  RetrieveService._internal();

  void initialize(String baseServerAddress) {
    _dio = Dio(BaseOptions(
      baseUrl: baseServerAddress,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
      contentType: 'application/json',
    ));

    // Add interceptors if needed
    _dio?.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }

  // Example API methods
  Future<List<Boat>> getBoats() async {
    assert(_dio != null, "Sdk need to be initialized");
    //TODO : Process trip ID when avaliable
    final response = await authenticatedRequest<List<Boat>>(
      _dio!,
      _endpoint,
      method: "POST",
      parser: (result) => result['data']['locations']['nodes']
          .map<Boat>((x) => Boat.fromJson(x))
          .toList() as List<Boat>,
      data:
          '{"query":"query Boats {\\nlocations(filter:{category:{equalTo:\\"boat\\"}}) {\\n    nodes {\\n      name\\n      attributes\\n      rowId\\n      country\\n    }\\n  }\\n}","variables":null,"operationName":null}',
    );
    return response;
  }

  Future<List<FishingZone>> getFishingZones() async {
    assert(_dio != null, "Sdk need to be initialized");
    final response = await authenticatedRequest(
      _dio!,
      _endpoint,
      method: 'POST',
      parser: (result) => result['data']['locations']['nodes']
          .map<FishingZone>((x) => FishingZone.fromJson(x))
          .toList() as List<FishingZone>,
      data:
          '{"query":"query FishingZones {locations(filter:{category:{equalTo:\\"fishingZone\\"}}) {nodes {displayId\\nrowId\\ncountry}}}","variables":null,"operationName":null}',
    );
    return response;
  }

  Future<List<Specie>> getSpecies() async {
    assert(_dio != null, "Sdk need to be initialized");
    final response = await authenticatedRequest(
      _dio!,
      _endpoint,
      method: 'POST',
      parser: (result) => result['data']['assets']['nodes']
          .map<Specie>((x) => Specie.fromJson(x))
          .toList() as List<Specie>,
      data:
          '{"query":"query FishOctopus {assets(filter:{category:{equalTo:\\"Octopus\\"}}) {nodes {rowId\\nattributes}}}","variables":null,"operationName":null}',
    );
    return response;
  }

  Future<List<Buyer>> getBuyers() async {
    assert(_dio != null, "Sdk need to be initialized");
    final response = await authenticatedRequest(
      _dio!,
      _endpoint,
      method: 'POST',
      parser: (result) => result['data']['locations']['nodes']
          .map<Buyer>((x) => Buyer.fromJson(x))
          .toList() as List<Buyer>,
      data:
          '{"query":"query Buyers {locations(filter:{category:{equalTo:\\"buyer\\"}}) {nodes {\\nattributes\\nrowId\\ncountry}}}","variables":null,"operationName":null}',
    );
    return response;
  }

  Future<DistributionDown> getDistributions(String batchNumber) async {
    assert(_dio != null, "Sdk need to be initialized");
    final response = await authenticatedRequest(
      _dio!,
      _endpoint,
      method: 'POST',
      data:
          '{"query":"query FishBoxes(\$lotEpc: String!) { asset(rowId: \$lotEpc) { attributes tradeItem { nodes { attributes } } } lotLifecycle(lotEpc: \$lotEpc) }","variables":{"lotEpc":"$batchNumber"}}',
    );
    return DistributionDown.fromJson(response, batchNumber);
  }

  Future<PackagingDown> getPackaging(String batchNumber) async {
    assert(_dio != null, "Sdk need to be initialized");
    final response = await authenticatedRequest(
      _dio!,
      _endpoint,
      method: 'POST',
      data:
          '{"query":"query BatchDetail(\$lotEpc: String!) { asset(rowId: \$lotEpc) { tradeItem { nodes { attributes } } } lotLifecycle(lotEpc: \$lotEpc) }","variables":{"lotEpc":"$batchNumber"}}',
    );
    return PackagingDown.fromJson(response, batchNumber);
  }

  Future<RetailDown> getRetail(String batchNumber) async {
    assert(_dio != null, "Sdk need to be initialized");
    final response = await authenticatedRequest(
      _dio!,
      _endpoint,
      method: 'POST',
      data:
          '{"query":"query FishBoxes(\$lotEpc: String!) { asset(rowId: \$lotEpc) { attributes tradeItem { nodes { attributes } } } lotLifecycle(lotEpc: \$lotEpc) }","variables":{"lotEpc":"$batchNumber"}}',
    );
    return RetailDown.fromJson(response, batchNumber);
  }
}
