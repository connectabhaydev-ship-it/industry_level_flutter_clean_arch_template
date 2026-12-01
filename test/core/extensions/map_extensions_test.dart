import 'package:flutter_test/flutter_test.dart';
import 'package:industry_level_bloc_flutter_template/core/extensions/map_extensions.dart';

void main() {
  test('removeNullOrEmpty drops null, blank, empty list and empty map', () {
    final body = <String, dynamic>{
      'a': 1,
      'b': null,
      'c': '  ',
      'd': <int>[],
      'e': <String, dynamic>{},
      'f': false,
      'g': 'x',
    }.removeNullOrEmpty();
    expect(body, {'a': 1, 'f': false, 'g': 'x'});
  });

  test('toStringMap drops nulls and stringifies values', () {
    expect(<String, dynamic>{'a': 1, 'b': null, 'c': true}.toStringMap(), {
      'a': '1',
      'c': 'true',
    });
  });
}
