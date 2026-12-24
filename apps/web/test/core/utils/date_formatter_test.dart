import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/core/utils/date_formatter.dart';

void main() {
  group('DateFormatter', () {
    group('formatMonthYear', () {
      test('formats valid ISO date with capitalized month and year', () {
        const isoDate = '2026-03-15';

        final result = DateFormatter.formatMonthYear(isoDate);

        expect(result, 'Mar. de 2026');
      });

      test('returns original string when date is invalid', () {
        const invalidDate = 'invalid-date';

        final result = DateFormatter.formatMonthYear(invalidDate);

        expect(result, invalidDate);
      });
    });

    group('formatMonthYearPeriod', () {
      test('formats period with start and end dates', () {
        const startDate = '2022-01-10';
        const endDate = '2024-12-05';

        final result = DateFormatter.formatMonthYearPeriod(startDate, endDate);

        expect(result, 'Jan. de 2022 – Dez. de 2024');
      });

      test('uses default presentLabel when endDate is null', () {
        const startDate = '2024-06-01';

        final result = DateFormatter.formatMonthYearPeriod(startDate, null);

        expect(result, 'Jun. de 2024 – Atual');
      });

      test('uses custom presentLabel and separator', () {
        const startDate = '2024-06-01';

        final result = DateFormatter.formatMonthYearPeriod(
          startDate,
          null,
          presentLabel: 'Present',
          separator: ' -> ',
        );

        expect(result, 'Jun. de 2024 -> Present');
      });
    });

    group('formatDayMonthYear', () {
      test(
        'formats valid ISO date with zero-padded day and lowercase month',
        () {
          const isoDate = '2026-08-05';

          final result = DateFormatter.formatDayMonthYear(isoDate);

          expect(result, '05 de ago. de 2026');
        },
      );

      test('returns original string when date is invalid', () {
        const invalidDate = 'not-a-date';

        final result = DateFormatter.formatDayMonthYear(invalidDate);

        expect(result, invalidDate);
      });
    });

    group('formatDayMonthYearPeriod', () {
      test('formats single day when endDate is null', () {
        const startDate = '2026-08-10';

        final result = DateFormatter.formatDayMonthYearPeriod(startDate, null);

        expect(result, '10 de ago. de 2026');
      });

      test('formats range when endDate is provided', () {
        const startDate = '2026-08-10';
        const endDate = '2026-08-12';

        final result = DateFormatter.formatDayMonthYearPeriod(
          startDate,
          endDate,
        );

        expect(result, '10 de ago. de 2026 – 12 de ago. de 2026');
      });
    });

    group('extractYear', () {
      test('extracts four-digit year from valid ISO date', () {
        const isoDate = '2025-11-20';

        final result = DateFormatter.extractYear(isoDate);

        expect(result, '2025');
      });

      test('returns original string when date is invalid', () {
        const invalidDate = 'unknown';

        final result = DateFormatter.extractYear(invalidDate);

        expect(result, invalidDate);
      });
    });
  });
}
