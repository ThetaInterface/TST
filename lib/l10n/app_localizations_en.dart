// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'TST — Workout Statistics';

  @override
  String get navToday => 'Today';

  @override
  String get navSchedule => 'Schedule';

  @override
  String get navStatistics => 'Statistics';

  @override
  String get navSettings => 'Settings';

  @override
  String get sync => 'Sync';

  @override
  String get retry => 'Retry';

  @override
  String get welcomeTitle => 'Welcome to TST';

  @override
  String get welcomeSubtitle =>
      'Connect a shared GitHub repository. Make sure your SSH key has already been added to GitHub.';

  @override
  String get repositoryUrlLabel => 'Repository SSH URL';

  @override
  String get repositoryUrlHint => 'git@github.com:organization/repository.git';

  @override
  String get userIdLabel => 'Unique user ID';

  @override
  String get userIdHint => 'e.g. alex_01';

  @override
  String get displayNameLabel => 'Display name';

  @override
  String get connect => 'Connect repository';

  @override
  String get connecting => 'Connecting...';

  @override
  String get fillAllFields => 'Please fill in all fields.';

  @override
  String todayTitle(String date) {
    return 'Today, $date';
  }

  @override
  String get noWorkoutsToday => 'No workouts scheduled for today';

  @override
  String completedExercises(int completed, int total) {
    return '$completed of $total exercises completed';
  }

  @override
  String get restDayTitle => 'Recovery day';

  @override
  String get restDaySubtitle => 'Add exercises in the Schedule tab.';

  @override
  String get scheduleTitle => 'Workout schedule';

  @override
  String get scheduleSubtitle =>
      'Configure a separate workout for each day of the week';

  @override
  String get addExercise => 'Add exercise';

  @override
  String get scheduleEmptyTitle => 'Your schedule is empty';

  @override
  String get scheduleEmptySubtitle =>
      'Add an exercise to make it appear in your schedule.';

  @override
  String get statisticsTitle => 'Statistics';

  @override
  String get statisticsSubtitle =>
      'Compare participants\' progress for any period';

  @override
  String get participantLabel => 'Participant';

  @override
  String get periodWeek => 'Week';

  @override
  String get periodMonth => 'Month';

  @override
  String get periodYear => 'Year';

  @override
  String get periodAll => 'All time';

  @override
  String dateRangeLabel(String start, String end) {
    return '$start — $end';
  }

  @override
  String get completedMetric => 'Completed';

  @override
  String get scheduledMetric => 'Scheduled';

  @override
  String get efficiencyMetric => 'Completion rate';

  @override
  String get activeDaysMetric => 'Active days';

  @override
  String get currentStreakMetric => 'Current streak';

  @override
  String streakValue(int days) {
    return '$days days';
  }

  @override
  String get volumeMetric => 'Volume';

  @override
  String volumeValue(int count) {
    return '$count reps';
  }

  @override
  String get progressTitle => 'Completion trend';

  @override
  String get noSchedule => 'No exercises';

  @override
  String exerciseSummary(
      int sets, int repetitions, String between, String after) {
    return '$sets sets × $repetitions reps  •  rest $between between sets  •  $after after';
  }

  @override
  String exerciseSummaryLine(
      int sets, int repetitions, String between, String after) {
    return '$sets sets × $repetitions reps\nRest: $between between sets · $after after exercise';
  }

  @override
  String get deleteExerciseTitle => 'Delete exercise?';

  @override
  String deleteExerciseMessage(String name, String weekday) {
    return '“$name” will be removed from $weekday.';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get newExercise => 'New exercise';

  @override
  String get editExercise => 'Edit exercise';

  @override
  String get exerciseNameLabel => 'Exercise name';

  @override
  String get setsLabel => 'Sets';

  @override
  String get repetitionsLabel => 'Repetitions';

  @override
  String get restBetweenLabel => 'Rest between (sec.)';

  @override
  String get restAfterLabel => 'Rest after (sec.)';

  @override
  String get save => 'Save';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle => 'Connection and application preferences';

  @override
  String get profileAndRepository => 'Profile and repository';

  @override
  String get userIdLabelShort => 'User ID';

  @override
  String get userIdHintText =>
      'User ID is used as the JSON file name and cannot be changed after profile creation.';

  @override
  String get appearanceAndSync => 'Appearance and language';

  @override
  String get themeLabel => 'Application theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageLabel => 'Application language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageRussian => 'Russian';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageJapanese => 'Japanese';

  @override
  String get languageKorean => 'Korean';

  @override
  String get settingsSaved => 'Settings saved';

  @override
  String get deleteDataTitle => 'Delete all your data?';

  @override
  String get deleteDataMessage =>
      'Your JSON file will be removed from the shared repository together with your history, schedule, and completion marks. Other participants\' data will not be affected.';

  @override
  String get deleteMyData => 'Delete my data';

  @override
  String get dataDeleted => 'Your data has been deleted from the repository';

  @override
  String get saveSettings => 'Save settings';

  @override
  String deleteWarning(String userId) {
    return 'Deletion is irreversible: the app removes only the current user\'s $userId.json file and never deletes other users\' files.';
  }

  @override
  String get fillRepositoryAndName =>
      'Please fill in the repository URL and display name.';

  @override
  String syncFailed(String error) {
    return 'Failed to sync data: $error';
  }

  @override
  String get invalidUserId =>
      'The user ID must contain at least one letter or digit.';

  @override
  String get gitCommandFailed => 'The git command failed.';

  @override
  String get repositoryCloneFailed => 'Failed to clone the repository.';

  @override
  String get weekdayMonday => 'Monday';

  @override
  String get weekdayTuesday => 'Tuesday';

  @override
  String get weekdayWednesday => 'Wednesday';

  @override
  String get weekdayThursday => 'Thursday';

  @override
  String get weekdayFriday => 'Friday';

  @override
  String get weekdaySaturday => 'Saturday';

  @override
  String get weekdaySunday => 'Sunday';

  @override
  String get weekdayMondayShort => 'Mon';

  @override
  String get weekdayTuesdayShort => 'Tue';

  @override
  String get weekdayWednesdayShort => 'Wed';

  @override
  String get weekdayThursdayShort => 'Thu';

  @override
  String get weekdayFridayShort => 'Fri';

  @override
  String get weekdaySaturdayShort => 'Sat';

  @override
  String get weekdaySundayShort => 'Sun';

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String atSetsSummary(int sets) {
    return '$sets×';
  }
}
