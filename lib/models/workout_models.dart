import 'dart:convert';

class Exercise {
  const Exercise({
    required this.id,
    required this.name,
    required this.sets,
    required this.repetitions,
    required this.restBetweenSeconds,
    required this.restAfterSeconds,
  });

  final String id;
  final String name;
  final int sets;
  final int repetitions;
  final int restBetweenSeconds;
  final int restAfterSeconds;

  Exercise copyWith({
    String? name,
    int? sets,
    int? repetitions,
    int? restBetweenSeconds,
    int? restAfterSeconds,
  }) {
    return Exercise(
      id: id,
      name: name ?? this.name,
      sets: sets ?? this.sets,
      repetitions: repetitions ?? this.repetitions,
      restBetweenSeconds: restBetweenSeconds ?? this.restBetweenSeconds,
      restAfterSeconds: restAfterSeconds ?? this.restAfterSeconds,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'sets': sets,
        'repetitions': repetitions,
        'restBetweenSeconds': restBetweenSeconds,
        'restAfterSeconds': restAfterSeconds,
      };

  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      id: json['id'] as String,
      name: json['name'] as String,
      sets: (json['sets'] as num).toInt(),
      repetitions: (json['repetitions'] as num).toInt(),
      restBetweenSeconds: (json['restBetweenSeconds'] as num?)?.toInt() ?? 0,
      restAfterSeconds: (json['restAfterSeconds'] as num?)?.toInt() ?? 0,
    );
  }
}

class WorkoutData {
  WorkoutData({
    required this.userId,
    required this.displayName,
    Map<int, List<Exercise>>? schedule,
    Map<String, List<String>>? completions,
    DateTime? updatedAt,
  })  : schedule = schedule ?? <int, List<Exercise>>{},
        completions = completions ?? <String, List<String>>{},
        updatedAt = updatedAt ?? DateTime.now().toUtc();

  final String userId;
  String displayName;
  final Map<int, List<Exercise>> schedule;
  final Map<String, List<String>> completions;
  DateTime updatedAt;

  List<Exercise> exercisesForDay(int weekday) =>
      List.unmodifiable(schedule[weekday] ?? const <Exercise>[]);

  bool isCompleted(String dateKey, String exerciseId) =>
      completions[dateKey]?.contains(exerciseId) ?? false;

  void setCompleted(String dateKey, String exerciseId, bool completed) {
    final dayCompletions = List<String>.from(completions[dateKey] ?? const []);
    if (completed && !dayCompletions.contains(exerciseId)) {
      dayCompletions.add(exerciseId);
    } else if (!completed) {
      dayCompletions.remove(exerciseId);
    }
    if (dayCompletions.isEmpty) {
      completions.remove(dateKey);
    } else {
      completions[dateKey] = dayCompletions;
    }
    updatedAt = DateTime.now().toUtc();
  }

  Map<String, dynamic> toJson() => {
        'schemaVersion': 1,
        'userId': userId,
        'displayName': displayName,
        'updatedAt': updatedAt.toIso8601String(),
        'schedule': {
          for (final entry in schedule.entries)
            entry.key.toString():
                entry.value.map((item) => item.toJson()).toList(),
        },
        'completions': completions,
      };

  String toPrettyJson() => const JsonEncoder.withIndent('  ').convert(toJson());

  factory WorkoutData.fromJson(Map<String, dynamic> json) {
    final rawSchedule = json['schedule'] as Map<String, dynamic>? ?? {};
    final rawCompletions = json['completions'] as Map<String, dynamic>? ?? {};
    return WorkoutData(
      userId: json['userId'] as String,
      displayName: json['displayName'] as String? ?? json['userId'] as String,
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
      schedule: {
        for (final entry in rawSchedule.entries)
          int.parse(entry.key): [
            for (final item in (entry.value as List<dynamic>))
              Exercise.fromJson(item as Map<String, dynamic>),
          ],
      },
      completions: {
        for (final entry in rawCompletions.entries)
          entry.key: List<String>.from(entry.value as List<dynamic>),
      },
    );
  }
}
