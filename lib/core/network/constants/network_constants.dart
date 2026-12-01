import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

@immutable
abstract final class NetworkConstants {
  const NetworkConstants._();

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  static const String contentTypeJson = 'application/json';
  static const String acceptJson = 'application/json';
  static const ResponseType responseTypeJson = ResponseType.json;

  static const String authorizationHeader = 'Authorization';
  static const String bearerPrefix = 'Bearer';

  static String bearer(String token) => '$bearerPrefix $token';
}
