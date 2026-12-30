import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../app_controller.dart';
import '../l10n/app_localizations.dart';
import '../models/workout_models.dart';
import '../utils/statistics_period.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({required this.controller, super.key});

  final AppController controller;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  int selectedWeekday = DateTime.now().weekday;
  DateTimeRange? statisticsRange;
  StatisticsPeriod statisticsPeriod = StatisticsPeriod.month;
  String? selectedUserId;

  AppController get controller => widget.controller;
  WorkoutData get currentUser => controller.currentUser!;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final screens = [
      _buildToday(context, l10n),
      _buildSchedule(context, l10n),
      _buildStatistics(context, l10n),
      SettingsScreen(controller: controller),
    ];
    final appSettings = controller.settings!;
    final destinations = [
      _NavDestination(
        icon: Icons.today_outlined,
        selectedIcon: Icons.today,
        label: l10n.navToday,
      ),
      _NavDestination(
        icon: Icons.calendar_month_outlined,
        selectedIcon: Icons.calendar_month,
        label: l10n.navSchedule,
      ),
      _NavDestination(
        icon: Icons.insights_outlined,
        selectedIcon: Icons.insights,
        label: l10n.navStatistics,
      ),
      _NavDestination(
        icon: Icons.settings_outlined,
        selectedIcon: Icons.settings,
        label: l10n.navSettings,
      ),
    ];
    return Scaffold(
      body: Row(
        children: [
          Container(
            key: const ValueKey('navigation-sidebar'),
            width: 104,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerLow,
              border: Border(
                right: BorderSide(color: Theme.of(context).dividerColor),
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 24),
                Icon(
                  Icons.track_changes,
                  color: Theme.of(context).colorScheme.primary,
                  size: 32,
                ),
                const SizedBox(height: 20),
                for (var index = 0; index < destinations.length; index++)
                  _buildNavItem(context, index, destinations[index]),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: kToolbarHeight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 18, left: 18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (controller.isLoading || controller.isSaving)
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        else
                          IconButton(
                            onPressed: controller.sync,
                            tooltip: l10n.sync,
                            icon: const Icon(Icons.sync),
                          ),
                        const SizedBox(width: 4),
                        Text(appSettings.displayName),
                      ],
                    ),
                  ),
                ),
                Expanded(child: screens[selectedIndex]),
                if (controller.errorMessage != null)
                  Material(
                    color: Theme.of(context).colorScheme.errorContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          Icon(
                            Icons.error_outline,
                            color:
                                Theme.of(context).colorScheme.onErrorContainer,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                              child: Text(controller.localizedError(l10n))),
                          TextButton(
                            onPressed: controller.sync,
                            child: Text(l10n.retry),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    int index,
    _NavDestination destination,
  ) {
    final selected = index == selectedIndex;
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => setState(() => selectedIndex = index),
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 56,
                  height: 32,
                  decoration: BoxDecoration(
                    color: selected
                        ? colors.secondaryContainer
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Icon(
                      selected ? destination.selectedIcon : destination.icon,
                      color: selected
                          ? colors.onSecondaryContainer
                          : colors.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  destination.label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: selected
                            ? colors.onSurface
                            : colors.onSurfaceVariant,
                        fontWeight: selected ? FontWeight.w600 : null,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _page({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(32, 28, 32, 40),
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        Text(subtitle, style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 26),
        child,
      ],
    );
  }

  Widget _buildToday(BuildContext context, AppLocalizations l10n) {
    final date = DateTime.now();
    final dateKey = _dateKey(date);
    final exercises = currentUser.exercisesForDay(date.weekday);
    final completedCount = exercises
        .where((exercise) => currentUser.isCompleted(dateKey, exercise.id))
        .length;
    return _page(
      title: l10n.todayTitle(
        DateFormat('d MMMM', l10n.localeName).format(date),
      ),
      subtitle: exercises.isEmpty
          ? l10n.noWorkoutsToday
          : l10n.completedExercises(completedCount, exercises.length),
      child: exercises.isEmpty
          ? _emptyCard(
              Icons.self_improvement,
              l10n.restDayTitle,
              l10n.restDaySubtitle,
            )
          : Column(
              children: [
                LinearProgressIndicator(
                  value: completedCount / exercises.length,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(8),
                ),
                const SizedBox(height: 18),
                ...exercises.map(
                  (exercise) => _exerciseCard(
                    exercise,
                    l10n,
                    checked: currentUser.isCompleted(dateKey, exercise.id),
                    onChanged: (value) => controller.markCompleted(
                      dateKey,
                      exercise.id,
                      value ?? false,
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildSchedule(BuildContext context, AppLocalizations l10n) {
    final exercises = currentUser.exercisesForDay(selectedWeekday);
    return _page(
      title: l10n.scheduleTitle,
      subtitle: l10n.scheduleSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var day = 1; day <= 7; day++) _dayChip(day, l10n),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: Text(
                  _weekdayName(selectedWeekday, l10n),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              const SizedBox(width: 12),
              FilledButton.icon(
                onPressed: () => _showExerciseEditor(),
                icon: const Icon(Icons.add),
                label: Text(l10n.addExercise),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (exercises.isEmpty)
            _emptyCard(
              Icons.playlist_add,
              l10n.scheduleEmptyTitle,
              l10n.scheduleEmptySubtitle,
            )
          else
            ...exercises.map(
              (exercise) => _plannedExerciseCard(exercise, l10n),
            ),
        ],
      ),
    );
  }

  Widget _buildStatistics(BuildContext context, AppLocalizations l10n) {
    final matchingUsers = controller.users.where(
      (user) => user.userId == (selectedUserId ?? currentUser.userId),
    );
    final selectedUser =
        matchingUsers.isEmpty ? currentUser : matchingUsers.first;
    final range = resolveStatisticsPeriodRange(
      period: statisticsPeriod,
      now: DateTime.now(),
      completionDateKeys: selectedUser.completions.keys,
      customRange: statisticsRange,
    );
    final completed = _completionCount(selectedUser, range);
    final total = _scheduledCount(selectedUser, range);
    final rate = total == 0 ? 0.0 : completed / total;
    final activeDays = _activeDays(selectedUser, range);
    final streak = _currentStreak(selectedUser, range);
    final volume = _trainingVolume(selectedUser, range);
    final dateFormat = DateFormat('dd.MM.yy', l10n.localeName);
    return _page(
      title: l10n.statisticsTitle,
      subtitle: l10n.statisticsSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 18,
                    runSpacing: 14,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: 230,
                        child: DropdownButtonFormField<String>(
                          key: ValueKey('participant-${selectedUser.userId}'),
                          initialValue: selectedUser.userId,
                          decoration: InputDecoration(
                            labelText: l10n.participantLabel,
                            prefixIcon: const Icon(Icons.people_outline),
                          ),
                          items: [
                            for (final user in controller.users)
                              DropdownMenuItem(
                                value: user.userId,
                                child: Text(user.displayName),
                              ),
                          ],
                          onChanged: (value) =>
                              setState(() => selectedUserId = value),
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _chooseDateRange(selectedUser),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: statisticsPeriod ==
                                  StatisticsPeriod.custom
                              ? Theme.of(context).colorScheme.secondaryContainer
                              : null,
                        ),
                        icon: const Icon(Icons.date_range),
                        label: Text(
                          l10n.dateRangeLabel(
                            dateFormat.format(range.start),
                            dateFormat.format(range.end),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _periodChip(
                        l10n.periodWeek,
                        StatisticsPeriod.week,
                      ),
                      _periodChip(
                        l10n.periodMonth,
                        StatisticsPeriod.month,
                      ),
                      _periodChip(
                        l10n.periodYear,
                        StatisticsPeriod.year,
                      ),
                      _periodChip(
                        l10n.periodAll,
                        StatisticsPeriod.all,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                  child: _metricCard(l10n.completedMetric, '$completed',
                      Icons.check_circle_outline, Colors.green)),
              const SizedBox(width: 14),
              Expanded(
                  child: _metricCard(l10n.scheduledMetric, '$total',
                      Icons.event_note, Colors.blue)),
              const SizedBox(width: 14),
              Expanded(
                  child: _metricCard(
                      l10n.efficiencyMetric,
                      '${(rate * 100).round()}%',
                      Icons.trending_up,
                      Colors.orange)),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                  child: _metricCard(l10n.activeDaysMetric, '$activeDays',
                      Icons.calendar_today_outlined, Colors.teal)),
              const SizedBox(width: 14),
              Expanded(
                  child: _metricCard(
                      l10n.currentStreakMetric,
                      l10n.streakValue(streak),
                      Icons.local_fire_department_outlined,
                      Colors.red)),
              const SizedBox(width: 14),
              Expanded(
                  child: _metricCard(
                      l10n.volumeMetric,
                      l10n.volumeValue(volume),
                      Icons.fitness_center,
                      Colors.purple)),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.progressTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    height: 170,
                    child: _progressChart(selectedUser, range),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dayChip(int day, AppLocalizations l10n) {
    final selected = day == selectedWeekday;
    return ChoiceChip(
      label: Text(_weekdayShort(day, l10n)),
      selected: selected,
      onSelected: (_) => setState(() => selectedWeekday = day),
    );
  }

  Widget _exerciseCard(
    Exercise exercise,
    AppLocalizations l10n, {
    required bool checked,
    required ValueChanged<bool?> onChanged,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: CheckboxListTile(
        value: checked,
        onChanged: onChanged,
        title: Text(
          exercise.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          l10n.exerciseSummary(
            exercise.sets,
            exercise.repetitions,
            _duration(exercise.restBetweenSeconds, l10n),
            _duration(exercise.restAfterSeconds, l10n),
          ),
        ),
        secondary: CircleAvatar(
          child: Text(l10n.atSetsSummary(exercise.sets)),
        ),
        controlAffinity: ListTileControlAffinity.trailing,
      ),
    );
  }

  Widget _plannedExerciseCard(Exercise exercise, AppLocalizations l10n) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
        leading: CircleAvatar(
          child: Text(l10n.atSetsSummary(exercise.sets)),
        ),
        title: Text(
          exercise.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          l10n.exerciseSummaryLine(
            exercise.sets,
            exercise.repetitions,
            _duration(exercise.restBetweenSeconds, l10n),
            _duration(exercise.restAfterSeconds, l10n),
          ),
        ),
        isThreeLine: true,
        trailing: Wrap(
          children: [
            IconButton(
              onPressed: () => _showExerciseEditor(existing: exercise),
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              onPressed: () => _removeExercise(exercise),
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyCard(IconData icon, String title, String subtitle) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Row(
          children: [
            Icon(icon, size: 34, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(subtitle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metricCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _periodChip(String label, StatisticsPeriod period) {
    return ChoiceChip(
      label: Text(label),
      selected: statisticsPeriod == period,
      onSelected: (_) => setState(() => statisticsPeriod = period),
    );
  }

  Widget _progressChart(WorkoutData user, DateTimeRange range) {
    final l10n = AppLocalizations.of(context)!;
    final buckets = _buildChartBuckets(user, range, l10n.localeName);
    final maxCount = buckets.fold<int>(
      0,
      (maximum, bucket) => bucket.count > maximum ? bucket.count : maximum,
    );
    final color = Theme.of(context).colorScheme.primary;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final bucket in buckets)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Tooltip(
                message: '${bucket.label}: ${bucket.count}',
                child: Container(
                  height:
                      maxCount == 0 ? 20 : 20 + (bucket.count / maxCount * 130),
                  decoration: BoxDecoration(
                    color: color.withValues(
                      alpha: bucket.count == 0 ? .18 : .78,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  List<_ChartBucket> _buildChartBuckets(
    WorkoutData user,
    DateTimeRange range,
    String localeName,
  ) {
    final days = <DateTime>[];
    final end = dateOnly(range.end);
    for (var date = dateOnly(range.start);
        !date.isAfter(end);
        date = _nextDate(date)) {
      days.add(date);
    }
    if (days.isEmpty) return const [];

    final dayFormat = DateFormat('dd.MM', localeName);
    if (days.length <= 31) {
      return [
        for (final date in days)
          _ChartBucket(
            label: dayFormat.format(date),
            count: _completionForDate(user, date),
          ),
      ];
    }

    if (days.length <= 182) {
      final buckets = <_ChartBucket>[];
      for (var index = 0; index < days.length; index += 7) {
        final bucketEnd = index + 7 < days.length ? index + 7 : days.length;
        var count = 0;
        for (var cursor = index; cursor < bucketEnd; cursor++) {
          count += _completionForDate(user, days[cursor]);
        }
        buckets.add(
          _ChartBucket(
            label:
                '${dayFormat.format(days[index])}–${dayFormat.format(days[bucketEnd - 1])}',
            count: count,
          ),
        );
      }
      return buckets;
    }

    final monthBuckets = <_ChartBucket>[];
    for (var index = 0; index < days.length;) {
      final date = days[index];
      var cursor = index;
      var count = 0;
      while (cursor < days.length &&
          days[cursor].year == date.year &&
          days[cursor].month == date.month) {
        count += _completionForDate(user, days[cursor]);
        cursor++;
      }
      monthBuckets.add(
        _ChartBucket(
          label: DateFormat('MM.yyyy', localeName).format(date),
          count: count,
        ),
      );
      index = cursor;
    }
    if (monthBuckets.length <= 36) return monthBuckets;

    final yearBuckets = <_ChartBucket>[];
    for (var index = 0; index < days.length;) {
      final year = days[index].year;
      var cursor = index;
      var count = 0;
      while (cursor < days.length && days[cursor].year == year) {
        count += _completionForDate(user, days[cursor]);
        cursor++;
      }
      yearBuckets.add(_ChartBucket(label: '$year', count: count));
      index = cursor;
    }
    return yearBuckets;
  }

  Future<void> _showExerciseEditor({Exercise? existing}) async {
    final result = await showDialog<Exercise>(
      context: context,
      builder: (_) => ExerciseDialog(existing: existing),
    );
    if (result == null) return;
    final exercises = List<Exercise>.from(
      currentUser.exercisesForDay(selectedWeekday),
    );
    final index = existing == null
        ? -1
        : exercises.indexWhere((item) => item.id == existing.id);
    if (index == -1) {
      exercises.add(result);
    } else {
      exercises[index] = result;
    }
    controller.updateSchedule(selectedWeekday, exercises);
  }

  Future<void> _removeExercise(Exercise exercise) async {
    final l10n = AppLocalizations.of(context)!;
    final shouldRemove = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteExerciseTitle),
        content: Text(
          l10n.deleteExerciseMessage(
            exercise.name,
            _weekdayName(selectedWeekday, l10n).toLowerCase(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (shouldRemove == true) {
      controller.updateSchedule(
        selectedWeekday,
        currentUser
            .exercisesForDay(selectedWeekday)
            .where((item) => item.id != exercise.id)
            .toList(),
      );
    }
  }

  Future<void> _chooseDateRange(WorkoutData user) async {
    final today = dateOnly(DateTime.now());
    final currentRange = resolveStatisticsPeriodRange(
      period: statisticsPeriod,
      now: today,
      completionDateKeys: user.completions.keys,
      customRange: statisticsRange,
    );
    final firstDate = DateTime(2000);
    var initialStart =
        currentRange.start.isBefore(firstDate) ? firstDate : currentRange.start;
    if (initialStart.isAfter(today)) initialStart = today;
    var initialEnd = currentRange.end.isAfter(today) ? today : currentRange.end;
    if (initialEnd.isBefore(initialStart)) initialEnd = initialStart;
    final picked = await showDateRangePicker(
      context: context,
      firstDate: firstDate,
      lastDate: today,
      initialDateRange: DateTimeRange(start: initialStart, end: initialEnd),
    );
    if (picked != null) {
      setState(() {
        statisticsRange = picked;
        statisticsPeriod = StatisticsPeriod.custom;
      });
    }
  }

  DateTime _nextDate(DateTime date) =>
      DateTime(date.year, date.month, date.day + 1);

  DateTime _previousDate(DateTime date) =>
      DateTime(date.year, date.month, date.day - 1);

  int _completionCount(WorkoutData user, DateTimeRange range) {
    var count = 0;
    final end = dateOnly(range.end);
    for (var date = dateOnly(range.start);
        !date.isAfter(end);
        date = _nextDate(date)) {
      count += _completionForDate(user, date);
    }
    return count;
  }

  int _scheduledCount(WorkoutData user, DateTimeRange range) {
    var count = 0;
    final end = dateOnly(range.end);
    for (var date = dateOnly(range.start);
        !date.isAfter(end);
        date = _nextDate(date)) {
      count += user.exercisesForDay(date.weekday).length;
    }
    return count;
  }

  int _completionForDate(WorkoutData user, DateTime date) =>
      user.completions[_dateKey(date)]?.length ?? 0;

  int _activeDays(WorkoutData user, DateTimeRange range) {
    var days = 0;
    final end = dateOnly(range.end);
    for (var date = dateOnly(range.start);
        !date.isAfter(end);
        date = _nextDate(date)) {
      if (_completionForDate(user, date) > 0) days++;
    }
    return days;
  }

  int _currentStreak(WorkoutData user, DateTimeRange range) {
    var streak = 0;
    final start = dateOnly(range.start);
    for (var date = dateOnly(range.end);
        !date.isBefore(start);
        date = _previousDate(date)) {
      if (_completionForDate(user, date) == 0) break;
      streak++;
    }
    return streak;
  }

  int _trainingVolume(WorkoutData user, DateTimeRange range) {
    var volume = 0;
    final end = dateOnly(range.end);
    for (var date = dateOnly(range.start);
        !date.isAfter(end);
        date = _nextDate(date)) {
      final completedIds = user.completions[_dateKey(date)] ?? const <String>[];
      for (final exercise in user.exercisesForDay(date.weekday)) {
        if (completedIds.contains(exercise.id)) {
          volume += exercise.sets * exercise.repetitions;
        }
      }
    }
    return volume;
  }

  String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  String _duration(int seconds, AppLocalizations l10n) => seconds < 60
      ? l10n.durationSeconds(seconds)
      : l10n.durationMinutesSeconds(seconds ~/ 60, seconds % 60);
  String _weekdayName(int day, AppLocalizations l10n) => [
        '',
        l10n.weekdayMonday,
        l10n.weekdayTuesday,
        l10n.weekdayWednesday,
        l10n.weekdayThursday,
        l10n.weekdayFriday,
        l10n.weekdaySaturday,
        l10n.weekdaySunday,
      ][day];
  String _weekdayShort(int day, AppLocalizations l10n) => [
        '',
        l10n.weekdayMondayShort,
        l10n.weekdayTuesdayShort,
        l10n.weekdayWednesdayShort,
        l10n.weekdayThursdayShort,
        l10n.weekdayFridayShort,
        l10n.weekdaySaturdayShort,
        l10n.weekdaySundayShort,
      ][day];
}

class _NavDestination {
  const _NavDestination({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

class _ChartBucket {
  const _ChartBucket({required this.label, required this.count});

  final String label;
  final int count;
}

class ExerciseDialog extends StatefulWidget {
  const ExerciseDialog({this.existing, super.key});

  final Exercise? existing;

  @override
  State<ExerciseDialog> createState() => _ExerciseDialogState();
}

class _ExerciseDialogState extends State<ExerciseDialog> {
  late final TextEditingController name;
  late final TextEditingController sets;
  late final TextEditingController repetitions;
  late final TextEditingController between;
  late final TextEditingController after;

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    name = TextEditingController(text: item?.name ?? '');
    sets = TextEditingController(text: '${item?.sets ?? 3}');
    repetitions = TextEditingController(text: '${item?.repetitions ?? 10}');
    between = TextEditingController(text: '${item?.restBetweenSeconds ?? 60}');
    after = TextEditingController(text: '${item?.restAfterSeconds ?? 120}');
  }

  @override
  void dispose() {
    for (final controller in [name, sets, repetitions, between, after]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(
        widget.existing == null ? l10n.newExercise : l10n.editExercise,
      ),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: l10n.exerciseNameLabel,
                  prefixIcon: const Icon(Icons.fitness_center),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _numberField(sets, l10n.setsLabel)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _numberField(repetitions, l10n.repetitionsLabel),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _numberField(between, l10n.restBetweenLabel),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: _numberField(after, l10n.restAfterLabel)),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _save, child: Text(l10n.save)),
      ],
    );
  }

  Widget _numberField(TextEditingController controller, String label) =>
      TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(labelText: label),
      );

  void _save() {
    final parsed = [
      int.tryParse(sets.text),
      int.tryParse(repetitions.text),
      int.tryParse(between.text),
      int.tryParse(after.text),
    ];
    if (name.text.trim().isEmpty ||
        parsed.any((item) => item == null || item < 0)) {
      return;
    }
    Navigator.pop(
      context,
      Exercise(
        id: widget.existing?.id ?? '${DateTime.now().microsecondsSinceEpoch}',
        name: name.text.trim(),
        sets: parsed[0]!,
        repetitions: parsed[1]!,
        restBetweenSeconds: parsed[2]!,
        restAfterSeconds: parsed[3]!,
      ),
    );
  }
}
