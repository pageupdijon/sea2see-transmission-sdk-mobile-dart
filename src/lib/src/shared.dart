import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:sea2see_transmission/src/services/authentication_service.dart';

Future<String?> getToken() async {
  final auth = AuthenticationService();
  final token = auth.currentToken;

  if (token == null) {
    await auth.refreshToken();
    return auth.currentToken;
  }

  return token;
}

Future<T> authenticatedRequest<T>(Dio dio, String path,
    {String? data,
    required String method,
    T Function(Map<String, dynamic> result)? parser,
    Map<String, dynamic>? queryParameters}) async {
  final token = await getToken();
  if (token == null) {
    throw Exception('Not authenticated');
  }

  final options = Options(
    method: method,
    headers: {
      'Authorization': 'Bearer $token',
    },
  );

  final response = await dio.request<String>(path,
      data: data, options: options, queryParameters: queryParameters);

  if (response.statusCode.isInRange(200, 299)) {
    if (parser != null) {
      return parser(const JsonDecoder().convert(response.data!));
    } else {
      return response.data as T;
    }
  } else {
    throw Exception('Failed to load data');
  }
}

extension IntExtensions on int {
  bool isInRange(int min, int max) => this >= min && this <= max;
}

extension NullableIntExtension on int? {
  bool isInRange(int min, int max) => this != null && this!.isInRange(min, max);
}

extension StringExtensions on String? {
  String removeStringIfContains(String character) {
    if (this!.contains(character)) {
      return this!.replaceAll(character, "");
    }
    return this!;
  }
}
