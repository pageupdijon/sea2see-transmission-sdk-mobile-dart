import 'package:dio/dio.dart';
import 'package:sea2see_transmission/src/models/down/buyer.dart';
import 'package:sea2see_transmission/src/models/models.dart';
import 'package:sea2see_transmission/src/shared.dart';

class RetrieveService {
  static const endpoint = "/v2/graphql";
  static final RetrieveService _instance = RetrieveService._internal();
  late final Dio _dio;
  late final String channel;

  // Singleton constructor
  factory RetrieveService() {
    return _instance;
  }

  RetrieveService._internal();

  void initialize(String baseServerAddress) {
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

  // Example API methods
  Future<List<Boat>> getBoats() async {
    final response = await authenticatedRequest<List<Boat>>(
      _dio,
      endpoint,
      method: "POST",
      parser: (result) => result['data']['locations']['nodes']
          .map<Boat>((x) => Boat.fromJson(x))
          .toList() as List<Boat>,
      data:
          '{"query":"query Boats {\\nlocations(filter:{category:{equalTo:\\"boat\\"}}) {\\n    nodes {\\n      name\\n      rowId\\n      country\\n    }\\n  }\\n}","variables":null,"operationName":null}',
    );
    return response;
  }

  Future<List<FishingZone>> getFishingZones() async {
    final response = await authenticatedRequest(
      _dio,
      endpoint,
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
    final response = await authenticatedRequest(
      _dio,
      endpoint,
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
    final response = await authenticatedRequest(
      _dio,
      endpoint,
      method: 'POST',
      parser: (result) => result['data']['locations']['nodes']
          .map<Buyer>((x) => Buyer.fromJson(x))
          .toList() as List<Buyer>,
      data:
          '{"query":"query Buyers {locations(filter:{category:{equalTo:\\"buyer\\"}}) {nodes {displayId\\nrowId\\ncountry}}}","variables":null,"operationName":null}',
    );
    return response;
  }
}
