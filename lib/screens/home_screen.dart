import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../app_controller.dart';
import '../models/workout_models.dart';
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
  String? selectedUserId;

  AppController get controller => widget.controller;
  WorkoutData get currentUser => controller.currentUser!;

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildToday(context),
      _buildSchedule(context),
      _buildStatistics(context),
      SettingsScreen(controller: controller),
    ];
    final appSettings = controller.settings!;
    return Scaffold(
      appBar: AppBar(
        title: const Text('TST / статистика тренировок'),
        actions: [
          if (controller.isLoading || controller.isSaving)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Center(
                child: SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          else
            IconButton(
              onPressed: controller.sync,
              tooltip: 'Синхронизировать',
              icon: const Icon(Icons.sync),
            ),
          Padding(
            padding: const EdgeInsets.only(right: 22, left: 8),
            child: Center(child: Text(appSettings.displayName)),
          ),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) =>
                setState(() => selectedIndex = index),
            labelType: NavigationRailLabelType.all,
            leading: Padding(
              padding: const EdgeInsets.only(bottom: 26),
              child: Icon(
                Icons.track_changes,
                color: Theme.of(context).colorScheme.primary,
                size: 32,
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.today_outlined),
                selectedIcon: Icon(Icons.today),
                label: Text('Сегодня'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.calendar_month_outlined),
                selectedIcon: Icon(Icons.calendar_month),
                label: Text('План'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.insights_outlined),
                selectedIcon: Icon(Icons.insights),
                label: Text('Статистика'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: Text('Настройки'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: screens[selectedIndex]),
        ],
      ),
      bottomNavigationBar: controller.errorMessage == null
          ? null
          : Material(
              color: Theme.of(context).colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(controller.errorMessage!)),
                    TextButton(
                      onPressed: controller.sync,
                      child: const Text('Повторить'),
                    ),
                  ],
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

  Widget _buildToday(BuildContext context) {
    final date = DateTime.now();
    final dateKey = _dateKey(date);
    final exercises = currentUser.exercisesForDay(date.weekday);
    final completedCount = exercises
        .where((exercise) => currentUser.isCompleted(dateKey, exercise.id))
        .length;
    return _page(
      title: 'Сегодня, ${DateFormat('d MMMM', 'ru').format(date)}',
      subtitle: exercises.isEmpty
          ? 'На сегодня тренировок нет'
          : '$completedCount из ${exercises.length} упражнений выполнено',
      child: exercises.isEmpty
          ? _emptyCard(
              Icons.self_improvement,
              'День восстановления',
              'Добавьте упражнения в разделе «План».',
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

  Widget _buildSchedule(BuildContext context) {
    final exercises = currentUser.exercisesForDay(selectedWeekday);
    return _page(
      title: 'План тренировок',
      subtitle: 'Настройте отдельную тренировку для каждого дня недели',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (var day = 1; day <= 7; day++) _dayChip(day)],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: Text(
                  _weekdayName(selectedWeekday),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              FilledButton.icon(
                onPressed: () => _showExerciseEditor(),
                icon: const Icon(Icons.add),
                label: const Text('Добавить упражнение'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (exercises.isEmpty)
            _emptyCard(
              Icons.playlist_add,
              'План пока пуст',
              'Добавьте упражнение, чтобы оно появилось в расписании.',
            )
          else
            ...exercises.map((exercise) => _plannedExerciseCard(exercise)),
        ],
      ),
    );
  }

  Widget _buildStatistics(BuildContext context) {
    final matchingUsers = controller.users.where(
      (user) => user.userId == (selectedUserId ?? currentUser.userId),
    );
    final selectedUser =
        matchingUsers.isEmpty ? currentUser : matchingUsers.first;
    final range = statisticsRange ??
        DateTimeRange(
          start: DateTime.now().subtract(const Duration(days: 30)),
          end: DateTime.now(),
        );
    final completed = _completionCount(selectedUser, range);
    final total = _scheduledCount(selectedUser, range);
    final rate = total == 0 ? 0.0 : completed / total;
    final activeDays = _activeDays(selectedUser, range);
    final streak = _currentStreak(selectedUser, range);
    final volume = _trainingVolume(selectedUser, range);
    return _page(
      title: 'Статистика',
      subtitle: 'Сравнивайте прогресс участников за любой период',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Wrap(
                spacing: 18,
                runSpacing: 14,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  SizedBox(
                    width: 230,
                    child: DropdownButtonFormField<String>(
                      initialValue: selectedUser.userId,
                      decoration: const InputDecoration(
                        labelText: 'Участник',
                        prefixIcon: Icon(Icons.people_outline),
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
                    onPressed: _chooseDateRange,
                    icon: const Icon(Icons.date_range),
                    label: Text(
                      '${DateFormat('dd.MM.yy').format(range.start)} — ${DateFormat('dd.MM.yy').format(range.end)}',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                  child: _metricCard('Выполнено', '$completed',
                      Icons.check_circle_outline, Colors.green)),
              const SizedBox(width: 14),
              Expanded(
                  child: _metricCard('Запланировано', '$total',
                      Icons.event_note, Colors.blue)),
              const SizedBox(width: 14),
              Expanded(
                  child: _metricCard(
                      'Эффективность',
                      '${(rate * 100).round()}%',
                      Icons.trending_up,
                      Colors.orange)),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                  child: _metricCard('Активные дни', '$activeDays',
                      Icons.calendar_today_outlined, Colors.teal)),
              const SizedBox(width: 14),
              Expanded(
                  child: _metricCard('Текущая серия', '$streak дн.',
                      Icons.local_fire_department_outlined, Colors.red)),
              const SizedBox(width: 14),
              Expanded(
                  child: _metricCard('Объём', '$volume повторений',
                      Icons.fitness_center, Colors.purple)),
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
                    'Динамика выполнения',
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

  Widget _dayChip(int day) {
    final selected = day == selectedWeekday;
    return ChoiceChip(
      label: Text(_weekdayShort(day)),
      selected: selected,
      onSelected: (_) => setState(() => selectedWeekday = day),
    );
  }

  Widget _exerciseCard(
    Exercise exercise, {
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
          '${exercise.sets} подходов × ${exercise.repetitions} повторений  •  отдых ${_duration(exercise.restBetweenSeconds)} между подходами  •  ${_duration(exercise.restAfterSeconds)} после',
        ),
        secondary: CircleAvatar(child: Text('${exercise.sets}×')),
        controlAffinity: ListTileControlAffinity.trailing,
      ),
    );
  }

  Widget _plannedExerciseCard(Exercise exercise) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
        leading: CircleAvatar(child: Text('${exercise.sets}×')),
        title: Text(
          exercise.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${exercise.sets} подходов × ${exercise.repetitions} повторений\nОтдых: ${_duration(exercise.restBetweenSeconds)} между подходами · ${_duration(exercise.restAfterSeconds)} после упражнения',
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(subtitle),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _metricCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: Theme.of(context).textTheme.headlineSmall),
                Text(title),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _progressChart(WorkoutData user, DateTimeRange range) {
    final days = <DateTime>[];
    for (var date =
            DateTime(range.start.year, range.start.month, range.start.day);
        !date.isAfter(range.end);
        date = date.add(const Duration(days: 1))) {
      days.add(date);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final date in days.take(31))
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Tooltip(
                message:
                    '${DateFormat('dd.MM').format(date)}: ${_completionForDate(user, date)}',
                child: Container(
                  height: 20 + (_completionForDate(user, date) * 22),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: .75),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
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
    final shouldRemove = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Удалить упражнение?'),
        content: Text(
          '«${exercise.name}» будет удалено из ${_weekdayName(selectedWeekday).toLowerCase()}.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Удалить'),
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

  Future<void> _chooseDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange: statisticsRange,
    );
    if (picked != null) {
      setState(() => statisticsRange = picked);
    }
  }

  int _completionCount(WorkoutData user, DateTimeRange range) {
    var count = 0;
    for (var date = range.start;
        !date.isAfter(range.end);
        date = date.add(const Duration(days: 1))) {
      count += _completionForDate(user, date);
    }
    return count;
  }

  int _scheduledCount(WorkoutData user, DateTimeRange range) {
    var count = 0;
    for (var date = range.start;
        !date.isAfter(range.end);
        date = date.add(const Duration(days: 1))) {
      count += user.exercisesForDay(date.weekday).length;
    }
    return count;
  }

  int _completionForDate(WorkoutData user, DateTime date) =>
      user.completions[_dateKey(date)]?.length ?? 0;

  int _activeDays(WorkoutData user, DateTimeRange range) {
    var days = 0;
    for (var date = range.start;
        !date.isAfter(range.end);
        date = date.add(const Duration(days: 1))) {
      if (_completionForDate(user, date) > 0) days++;
    }
    return days;
  }

  int _currentStreak(WorkoutData user, DateTimeRange range) {
    var streak = 0;
    for (var date = range.end;
        !date.isBefore(range.start);
        date = date.subtract(const Duration(days: 1))) {
      if (_completionForDate(user, date) == 0) break;
      streak++;
    }
    return streak;
  }

  int _trainingVolume(WorkoutData user, DateTimeRange range) {
    var volume = 0;
    for (var date = range.start;
        !date.isAfter(range.end);
        date = date.add(const Duration(days: 1))) {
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
  String _duration(int seconds) =>
      seconds < 60 ? '$secondsс' : '${seconds ~/ 60}м ${seconds % 60}с';
  String _weekdayName(int day) => const [
        '',
        'Понедельник',
        'Вторник',
        'Среда',
        'Четверг',
        'Пятница',
        'Суббота',
        'Воскресенье',
      ][day];
  String _weekdayShort(int day) =>
      const ['', 'Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'][day];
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
    return AlertDialog(
      title: Text(
        widget.existing == null ? 'Новое упражнение' : 'Изменить упражнение',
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
                decoration: const InputDecoration(
                  labelText: 'Название упражнения',
                  prefixIcon: Icon(Icons.fitness_center),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _numberField(sets, 'Подходы')),
                  const SizedBox(width: 12),
                  Expanded(child: _numberField(repetitions, 'Повторения')),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _numberField(between, 'Отдых между (сек.)')),
                  const SizedBox(width: 12),
                  Expanded(child: _numberField(after, 'Отдых после (сек.)')),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Отмена'),
        ),
        FilledButton(onPressed: _save, child: const Text('Сохранить')),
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
