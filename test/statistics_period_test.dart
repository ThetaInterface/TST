import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tst_workout_statistics/utils/statistics_period.dart';

void main() {
  final now = DateTime(2026, 12, 30, 15, 45);

  test('resolves rolling week, month, and year ranges inclusive of today', () {
    final week = resolveStatisticsPeriodRange(
      period: StatisticsPeriod.week,
      now: now,
      completionDateKeys: const [],
    );
    expect(week.start, DateTime(2026, 12, 24));
    expect(week.end, DateTime(2026, 12, 30));

    final month = resolveStatisticsPeriodRange(
      period: StatisticsPeriod.month,
      now: now,
      completionDateKeys: const [],
    );
    expect(month.start, DateTime(2026, 12, 1));
    expect(month.end, DateTime(2026, 12, 30));

    final year = resolveStatisticsPeriodRange(
      period: StatisticsPeriod.year,
      now: now,
      completionDateKeys: const [],
    );
    expect(year.start, DateTime(2025, 12, 31));
    expect(year.end, DateTime(2026, 12, 30));
  });

  test('all-time range starts at the earliest valid completion date', () {
    final range = resolveStatisticsPeriodRange(
      period: StatisticsPeriod.all,
      now: now,
      completionDateKeys: const [
        '2026-12-29',
        'not-a-date',
        '2024-03-05',
        '2027-01-01',
        '2025-06-10',
      ],
    );
    expect(range.start, DateTime(2024, 3, 5));
    expect(range.end, DateTime(2026, 12, 30));
  });

  test('all-time range falls back to today without completions', () {
    final range = resolveStatisticsPeriodRange(
      period: StatisticsPeriod.all,
      now: now,
      completionDateKeys: const ['invalid', '2027-01-01'],
    );
    expect(range.start, DateTime(2026, 12, 30));
    expect(range.end, DateTime(2026, 12, 30));
  });

  test('custom range keeps selected days and defaults to a month', () {
    final custom = resolveStatisticsPeriodRange(
      period: StatisticsPeriod.custom,
      now: now,
      completionDateKeys: const [],
      customRange: DateTimeRange(
        start: DateTime(2025, 5, 2, 18),
        end: DateTime(2025, 5, 9, 9),
      ),
    );
    expect(custom.start, DateTime(2025, 5, 2));
    expect(custom.end, DateTime(2025, 5, 9));

    final fallback = resolveStatisticsPeriodRange(
      period: StatisticsPeriod.custom,
      now: now,
      completionDateKeys: const [],
    );
    expect(fallback.start, DateTime(2026, 12, 1));
    expect(fallback.end, DateTime(2026, 12, 30));
  });
}
