import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('ko'),
    Locale('ru')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'TST — Workout Statistics'**
  String get appTitle;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get navSchedule;

  /// No description provided for @navStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get navStatistics;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @sync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get sync;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to TST'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect a shared GitHub repository. Make sure your SSH key has already been added to GitHub.'**
  String get welcomeSubtitle;

  /// No description provided for @repositoryUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'Repository SSH URL'**
  String get repositoryUrlLabel;

  /// No description provided for @repositoryUrlHint.
  ///
  /// In en, this message translates to:
  /// **'git@github.com:organization/repository.git'**
  String get repositoryUrlHint;

  /// No description provided for @userIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Unique user ID'**
  String get userIdLabel;

  /// No description provided for @userIdHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. alex_01'**
  String get userIdHint;

  /// No description provided for @displayNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayNameLabel;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect repository'**
  String get connect;

  /// No description provided for @connecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting...'**
  String get connecting;

  /// No description provided for @fillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields.'**
  String get fillAllFields;

  /// No description provided for @todayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today, {date}'**
  String todayTitle(String date);

  /// No description provided for @noWorkoutsToday.
  ///
  /// In en, this message translates to:
  /// **'No workouts scheduled for today'**
  String get noWorkoutsToday;

  /// No description provided for @completedExercises.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} exercises completed'**
  String completedExercises(int completed, int total);

  /// No description provided for @restDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Recovery day'**
  String get restDayTitle;

  /// No description provided for @restDaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add exercises in the Schedule tab.'**
  String get restDaySubtitle;

  /// No description provided for @scheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout schedule'**
  String get scheduleTitle;

  /// No description provided for @scheduleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure a separate workout for each day of the week'**
  String get scheduleSubtitle;

  /// No description provided for @addExercise.
  ///
  /// In en, this message translates to:
  /// **'Add exercise'**
  String get addExercise;

  /// No description provided for @scheduleEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your schedule is empty'**
  String get scheduleEmptyTitle;

  /// No description provided for @scheduleEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add an exercise to make it appear in your schedule.'**
  String get scheduleEmptySubtitle;

  /// No description provided for @statisticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statisticsTitle;

  /// No description provided for @statisticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Compare participants\' progress for any period'**
  String get statisticsSubtitle;

  /// No description provided for @participantLabel.
  ///
  /// In en, this message translates to:
  /// **'Participant'**
  String get participantLabel;

  /// No description provided for @periodWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get periodWeek;

  /// No description provided for @periodMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get periodMonth;

  /// No description provided for @periodYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get periodYear;

  /// No description provided for @periodAll.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get periodAll;

  /// No description provided for @dateRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'{start} — {end}'**
  String dateRangeLabel(String start, String end);

  /// No description provided for @completedMetric.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedMetric;

  /// No description provided for @scheduledMetric.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduledMetric;

  /// No description provided for @efficiencyMetric.
  ///
  /// In en, this message translates to:
  /// **'Completion rate'**
  String get efficiencyMetric;

  /// No description provided for @activeDaysMetric.
  ///
  /// In en, this message translates to:
  /// **'Active days'**
  String get activeDaysMetric;

  /// No description provided for @currentStreakMetric.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get currentStreakMetric;

  /// No description provided for @streakValue.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String streakValue(int days);

  /// No description provided for @volumeMetric.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volumeMetric;

  /// No description provided for @volumeValue.
  ///
  /// In en, this message translates to:
  /// **'{count} reps'**
  String volumeValue(int count);

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'Completion trend'**
  String get progressTitle;

  /// No description provided for @noSchedule.
  ///
  /// In en, this message translates to:
  /// **'No exercises'**
  String get noSchedule;

  /// No description provided for @exerciseSummary.
  ///
  /// In en, this message translates to:
  /// **'{sets} sets × {repetitions} reps  •  rest {between} between sets  •  {after} after'**
  String exerciseSummary(
      int sets, int repetitions, String between, String after);

  /// No description provided for @exerciseSummaryLine.
  ///
  /// In en, this message translates to:
  /// **'{sets} sets × {repetitions} reps\nRest: {between} between sets · {after} after exercise'**
  String exerciseSummaryLine(
      int sets, int repetitions, String between, String after);

  /// No description provided for @deleteExerciseTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete exercise?'**
  String get deleteExerciseTitle;

  /// No description provided for @deleteExerciseMessage.
  ///
  /// In en, this message translates to:
  /// **'“{name}” will be removed from {weekday}.'**
  String deleteExerciseMessage(String name, String weekday);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @newExercise.
  ///
  /// In en, this message translates to:
  /// **'New exercise'**
  String get newExercise;

  /// No description provided for @editExercise.
  ///
  /// In en, this message translates to:
  /// **'Edit exercise'**
  String get editExercise;

  /// No description provided for @exerciseNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Exercise name'**
  String get exerciseNameLabel;

  /// No description provided for @setsLabel.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get setsLabel;

  /// No description provided for @repetitionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Repetitions'**
  String get repetitionsLabel;

  /// No description provided for @restBetweenLabel.
  ///
  /// In en, this message translates to:
  /// **'Rest between (sec.)'**
  String get restBetweenLabel;

  /// No description provided for @restAfterLabel.
  ///
  /// In en, this message translates to:
  /// **'Rest after (sec.)'**
  String get restAfterLabel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connection and application preferences'**
  String get settingsSubtitle;

  /// No description provided for @profileAndRepository.
  ///
  /// In en, this message translates to:
  /// **'Profile and repository'**
  String get profileAndRepository;

  /// No description provided for @userIdLabelShort.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get userIdLabelShort;

  /// No description provided for @userIdHintText.
  ///
  /// In en, this message translates to:
  /// **'User ID is used as the JSON file name and cannot be changed after profile creation.'**
  String get userIdHintText;

  /// No description provided for @appearanceAndSync.
  ///
  /// In en, this message translates to:
  /// **'Appearance and language'**
  String get appearanceAndSync;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Application theme'**
  String get themeLabel;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Application language'**
  String get languageLabel;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageRussian.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get languageRussian;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageJapanese.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get languageJapanese;

  /// No description provided for @languageKorean.
  ///
  /// In en, this message translates to:
  /// **'Korean'**
  String get languageKorean;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get settingsSaved;

  /// No description provided for @deleteDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all your data?'**
  String get deleteDataTitle;

  /// No description provided for @deleteDataMessage.
  ///
  /// In en, this message translates to:
  /// **'Your JSON file will be removed from the shared repository together with your history, schedule, and completion marks. Other participants\' data will not be affected.'**
  String get deleteDataMessage;

  /// No description provided for @deleteMyData.
  ///
  /// In en, this message translates to:
  /// **'Delete my data'**
  String get deleteMyData;

  /// No description provided for @dataDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your data has been deleted from the repository'**
  String get dataDeleted;

  /// No description provided for @saveSettings.
  ///
  /// In en, this message translates to:
  /// **'Save settings'**
  String get saveSettings;

  /// No description provided for @deleteWarning.
  ///
  /// In en, this message translates to:
  /// **'Deletion is irreversible: the app removes only the current user\'s {userId}.json file and never deletes other users\' files.'**
  String deleteWarning(String userId);

  /// No description provided for @fillRepositoryAndName.
  ///
  /// In en, this message translates to:
  /// **'Please fill in the repository URL and display name.'**
  String get fillRepositoryAndName;

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to sync data: {error}'**
  String syncFailed(String error);

  /// No description provided for @invalidUserId.
  ///
  /// In en, this message translates to:
  /// **'The user ID must contain at least one letter or digit.'**
  String get invalidUserId;

  /// No description provided for @gitCommandFailed.
  ///
  /// In en, this message translates to:
  /// **'The git command failed.'**
  String get gitCommandFailed;

  /// No description provided for @repositoryCloneFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to clone the repository.'**
  String get repositoryCloneFailed;

  /// No description provided for @weekdayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get weekdayMonday;

  /// No description provided for @weekdayTuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get weekdayTuesday;

  /// No description provided for @weekdayWednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get weekdayWednesday;

  /// No description provided for @weekdayThursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get weekdayThursday;

  /// No description provided for @weekdayFriday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get weekdayFriday;

  /// No description provided for @weekdaySaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get weekdaySaturday;

  /// No description provided for @weekdaySunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get weekdaySunday;

  /// No description provided for @weekdayMondayShort.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get weekdayMondayShort;

  /// No description provided for @weekdayTuesdayShort.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get weekdayTuesdayShort;

  /// No description provided for @weekdayWednesdayShort.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get weekdayWednesdayShort;

  /// No description provided for @weekdayThursdayShort.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get weekdayThursdayShort;

  /// No description provided for @weekdayFridayShort.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get weekdayFridayShort;

  /// No description provided for @weekdaySaturdayShort.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get weekdaySaturdayShort;

  /// No description provided for @weekdaySundayShort.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get weekdaySundayShort;

  /// No description provided for @durationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String durationSeconds(int seconds);

  /// No description provided for @durationMinutesSeconds.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m {seconds}s'**
  String durationMinutesSeconds(int minutes, int seconds);

  /// No description provided for @atSetsSummary.
  ///
  /// In en, this message translates to:
  /// **'{sets}×'**
  String atSetsSummary(int sets);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'ko', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
