import 'package:dio/dio.dart';

import '../constants/network_constants.dart';

/// Adds `Authorization: Bearer <token>` when a token is available.
/// The token is read on every request, so a refreshed token is picked up
/// automatically (including by retried requests).
class AuthTokenInterceptor extends Interceptor {
  AuthTokenInterceptor({required this._token});

  final String? Function() _token;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _token();
    if (token != null && token.isNotEmpty) {
      options.headers[NetworkConstants.authorizationHeader] =
          NetworkConstants.bearer(token);
    }
    handler.next(options);
  }
}
