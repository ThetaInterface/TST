import 'package:flutter/material.dart';

enum StatisticsPeriod { week, month, year, all, custom }

DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

DateTime _daysBefore(DateTime date, int days) =>
    DateTime(date.year, date.month, date.day - days);

DateTimeRange resolveStatisticsPeriodRange({
  required StatisticsPeriod period,
  required DateTime now,
  required Iterable<String> completionDateKeys,
  DateTimeRange? customRange,
}) {
  final today = dateOnly(now);

  DateTimeRange rolling(int days) {
    return DateTimeRange(
      start: _daysBefore(today, days - 1),
      end: today,
    );
  }

  switch (period) {
    case StatisticsPeriod.week:
      return rolling(7);
    case StatisticsPeriod.month:
      return rolling(30);
    case StatisticsPeriod.year:
      return rolling(365);
    case StatisticsPeriod.all:
      DateTime? earliest;
      for (final key in completionDateKeys) {
        final parsed = DateTime.tryParse(key);
        if (parsed == null) continue;
        final date = dateOnly(parsed);
        if (date.isAfter(today)) continue;
        if (earliest == null || date.isBefore(earliest)) earliest = date;
      }
      return DateTimeRange(start: earliest ?? today, end: today);
    case StatisticsPeriod.custom:
      if (customRange == null) return rolling(30);
      return DateTimeRange(
        start: dateOnly(customRange.start),
        end: dateOnly(customRange.end),
      );
  }
}
