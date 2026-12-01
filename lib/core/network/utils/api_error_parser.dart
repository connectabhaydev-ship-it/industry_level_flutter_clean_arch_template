import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

/// Extracts a readable message from common API error bodies:
/// `{message}`, `{msg}`, `{error: "..."}`, `{error: {field: [..]}}`,
/// `{errors: [{message}]}`, `{errors: {field: [..]}}`.
@immutable
abstract final class ApiErrorParser {
  const ApiErrorParser._();

  /// Returns null when the body has no recognisable message.
  static String? message(Response<dynamic>? response) {
    final data = response?.data;
    if (data is! Map) return null;

    for (final key in const ['message', 'msg']) {
      final value = data[key];
      if (value != null && value.toString().isNotEmpty) return value.toString();
    }

    for (final key in const ['error', 'errors']) {
      final value = data[key];
      if (value is String && value.isNotEmpty) return value;
      if (value is Map && value.isNotEmpty) {
        return value.values.map(_first).join('\n');
      }
      if (value is List && value.isNotEmpty) {
        return value
            .map(
              (e) => e is Map && e['message'] != null
                  ? e['message'].toString()
                  : e.toString(),
            )
            .join('\n');
      }
    }
    return null;
  }

  static String _first(Object? value) => value is List && value.isNotEmpty
      ? value.first.toString()
      : value.toString();
}
