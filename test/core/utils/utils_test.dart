import 'package:flutter_test/flutter_test.dart';
import 'package:industry_level_bloc_flutter_template/core/utils/date_time_utils.dart';
import 'package:industry_level_bloc_flutter_template/core/utils/enum_utils.dart';

enum _Status { pending, confirmed }

void main() {
  group('EnumUtils.fromBackendKey', () {
    test('matches case-insensitively', () {
      expect(
        EnumUtils.fromBackendKey(_Status.values, 'CONFIRMED', (e) => e.name),
        _Status.confirmed,
      );
    });
    test('returns null for unknown or null', () {
      expect(
        EnumUtils.fromBackendKey(_Status.values, 'x', (e) => e.name),
        isNull,
      );
      expect(
        EnumUtils.fromBackendKey(_Status.values, null, (e) => e.name),
        isNull,
      );
    });
  });

  group('DateTimeUtils', () {
    test('formatSeconds / formatDuration', () {
      expect(DateTimeUtils.formatSeconds(65), '01:05');
      expect(
        DateTimeUtils.formatDuration(const Duration(seconds: 3725)),
        '01:02:05',
      );
    });

    test('timeAgo', () {
      final now = DateTime(2026, 12, 1, 12);
      expect(
        DateTimeUtils.timeAgo(
          now.subtract(const Duration(seconds: 5)),
          now: now,
        ),
        '5s ago',
      );
      expect(
        DateTimeUtils.timeAgo(now.subtract(const Duration(hours: 2)), now: now),
        '2h ago',
      );
      expect(
        DateTimeUtils.timeAgo(now.subtract(const Duration(days: 14)), now: now),
        '2w ago',
      );
      expect(
        DateTimeUtils.timeAgo(
          now.subtract(const Duration(days: 400)),
          now: now,
        ),
        '1y ago',
      );
    });
  });
}
