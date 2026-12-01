import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:industry_level_bloc_flutter_template/config/env/env.dart';
import 'package:industry_level_bloc_flutter_template/core/network/network.dart';

import '../../support/fake_env_values.dart';
import '../../support/fake_http_adapter.dart';

DioApiService _service(FakeHttpAdapter adapter) =>
    DioApiService(dio: Dio()..httpClientAdapter = adapter);

void main() {
  setUpAll(() {
    EnvironmentConfig.initialize(
      environment: AppEnvironment.development,
      values: const FakeEnvValues(),
    );
  });

  test('uses the env base URL and returns response data', () async {
    final adapter = FakeHttpAdapter.fixed(200, {'ok': true});
    final data = await _service(adapter).getApiService(url: '/ping');
    expect(data, {'ok': true});
    expect(adapter.requests.single.uri.toString(), 'https://test.invalid/ping');
  });

  final cases = <int, TypeMatcher<AppExceptions>>{
    400: isA<BadRequestException>(),
    401: isA<UnAuthorizedException>(),
    403: isA<ForbiddenException>(),
    404: isA<NotFoundException>(),
    409: isA<ConflictException>(),
    422: isA<ValidationException>(),
    429: isA<TooManyRequestsException>(),
    503: isA<InternalServerErrorException>(),
  };
  cases.forEach((status, matcher) {
    test('maps $status to ${matcher.runtimeType}', () {
      expect(
        _service(FakeHttpAdapter.fixed(status, {'message': 'x'}))
            .postApiService(url: '/a'),
        throwsA(matcher),
      );
    });
  });

  group('error message extraction', () {
    Future<String> messageFor(Object? body) async {
      try {
        await _service(FakeHttpAdapter.fixed(400, body))
            .getApiService(url: '/a');
      } on AppExceptions catch (e) {
        return e.toString();
      }
      fail('expected an exception');
    }

    test('message / msg', () async {
      expect(await messageFor({'message': 'Bad input'}), 'Bad input');
      expect(await messageFor({'msg': 'Nope'}), 'Nope');
    });

    test('field map', () async {
      expect(
        await messageFor({
          'errors': {
            'email': ['Email taken'],
            'name': ['Too short'],
          },
        }),
        'Email taken\nToo short',
      );
    });

    test('list of objects', () async {
      expect(
        await messageFor({
          'errors': [
            {'message': 'A'},
            {'message': 'B'},
          ],
        }),
        'A\nB',
      );
    });

    test('unknown shape falls back', () async {
      expect(
        await messageFor('plain'),
        'Something went wrong. Please try again.',
      );
    });
  });
}
