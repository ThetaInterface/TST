// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'TST — статистика тренировок';

  @override
  String get navToday => 'Сегодня';

  @override
  String get navSchedule => 'План';

  @override
  String get navStatistics => 'Статистика';

  @override
  String get navSettings => 'Настройки';

  @override
  String get sync => 'Синхронизировать';

  @override
  String get retry => 'Повторить';

  @override
  String get welcomeTitle => 'Добро пожаловать в TST';

  @override
  String get welcomeSubtitle =>
      'Подключите общий GitHub-репозиторий. Убедитесь, что SSH-ключ уже добавлен в GitHub.';

  @override
  String get repositoryUrlLabel => 'SSH URL репозитория';

  @override
  String get repositoryUrlHint => 'git@github.com:organization/repository.git';

  @override
  String get userIdLabel => 'Уникальный ID пользователя';

  @override
  String get userIdHint => 'например, alex_01';

  @override
  String get displayNameLabel => 'Отображаемое имя';

  @override
  String get connect => 'Подключить репозиторий';

  @override
  String get connecting => 'Подключение...';

  @override
  String get fillAllFields => 'Заполните все поля.';

  @override
  String todayTitle(String date) {
    return 'Сегодня, $date';
  }

  @override
  String get noWorkoutsToday => 'На сегодня тренировок нет';

  @override
  String completedExercises(int completed, int total) {
    return '$completed из $total упражнений выполнено';
  }

  @override
  String get restDayTitle => 'День восстановления';

  @override
  String get restDaySubtitle => 'Добавьте упражнения в разделе «План».';

  @override
  String get scheduleTitle => 'План тренировок';

  @override
  String get scheduleSubtitle =>
      'Настройте отдельную тренировку для каждого дня недели';

  @override
  String get addExercise => 'Добавить упражнение';

  @override
  String get scheduleEmptyTitle => 'План пока пуст';

  @override
  String get scheduleEmptySubtitle =>
      'Добавьте упражнение, чтобы оно появилось в расписании.';

  @override
  String get statisticsTitle => 'Статистика';

  @override
  String get statisticsSubtitle =>
      'Сравнивайте прогресс участников за любой период';

  @override
  String get participantLabel => 'Участник';

  @override
  String get periodWeek => 'За неделю';

  @override
  String get periodMonth => 'За месяц';

  @override
  String get periodYear => 'За год';

  @override
  String get periodAll => 'За всё время';

  @override
  String dateRangeLabel(String start, String end) {
    return '$start — $end';
  }

  @override
  String get completedMetric => 'Выполнено';

  @override
  String get scheduledMetric => 'Запланировано';

  @override
  String get efficiencyMetric => 'Эффективность';

  @override
  String get activeDaysMetric => 'Активные дни';

  @override
  String get currentStreakMetric => 'Текущая серия';

  @override
  String streakValue(int days) {
    return '$days дн.';
  }

  @override
  String get volumeMetric => 'Объём';

  @override
  String volumeValue(int count) {
    return '$count повторений';
  }

  @override
  String get progressTitle => 'Динамика выполнения';

  @override
  String get noSchedule => 'Нет упражнений';

  @override
  String exerciseSummary(
      int sets, int repetitions, String between, String after) {
    return '$sets подходов × $repetitions повторений  •  отдых $between между подходами  •  $after после';
  }

  @override
  String exerciseSummaryLine(
      int sets, int repetitions, String between, String after) {
    return '$sets подходов × $repetitions повторений\nОтдых: $between между подходами · $after после упражнения';
  }

  @override
  String get deleteExerciseTitle => 'Удалить упражнение?';

  @override
  String deleteExerciseMessage(String name, String weekday) {
    return '«$name» будет удалено из $weekday.';
  }

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get newExercise => 'Новое упражнение';

  @override
  String get editExercise => 'Изменить упражнение';

  @override
  String get exerciseNameLabel => 'Название упражнения';

  @override
  String get setsLabel => 'Подходы';

  @override
  String get repetitionsLabel => 'Повторения';

  @override
  String get restBetweenLabel => 'Отдых между (сек.)';

  @override
  String get restAfterLabel => 'Отдых после (сек.)';

  @override
  String get save => 'Сохранить';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsSubtitle => 'Параметры подключения и поведения приложения';

  @override
  String get profileAndRepository => 'Профиль и репозиторий';

  @override
  String get userIdLabelShort => 'ID пользователя';

  @override
  String get userIdHintText =>
      'ID используется как имя JSON-файла и не меняется после создания профиля.';

  @override
  String get appearanceAndSync => 'Внешний вид и язык';

  @override
  String get themeLabel => 'Тема приложения';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get languageLabel => 'Язык приложения';

  @override
  String get languageSystem => 'Системный';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageEnglish => 'Английский';

  @override
  String get languageJapanese => 'Японский';

  @override
  String get languageKorean => 'Корейский';

  @override
  String get settingsSaved => 'Настройки сохранены';

  @override
  String get deleteDataTitle => 'Удалить все свои данные?';

  @override
  String get deleteDataMessage =>
      'Ваш JSON-файл будет удалён из общего репозитория вместе с историей, расписанием и отметками выполнения. Данные других участников не затрагиваются.';

  @override
  String get deleteMyData => 'Удалить мои данные';

  @override
  String get dataDeleted => 'Ваши данные удалены из репозитория';

  @override
  String get saveSettings => 'Сохранить настройки';

  @override
  String deleteWarning(String userId) {
    return 'Удаление необратимо: приложение удаляет только файл $userId.json текущего пользователя и не выполняет операции удаления для чужих файлов.';
  }

  @override
  String get fillRepositoryAndName => 'Заполните URL репозитория и имя.';

  @override
  String syncFailed(String error) {
    return 'Не удалось синхронизировать данные: $error';
  }

  @override
  String get invalidUserId =>
      'Идентификатор пользователя должен содержать буквы или цифры.';

  @override
  String get gitCommandFailed => 'Команда git завершилась с ошибкой.';

  @override
  String get repositoryCloneFailed => 'Не удалось клонировать репозиторий.';

  @override
  String get weekdayMonday => 'Понедельник';

  @override
  String get weekdayTuesday => 'Вторник';

  @override
  String get weekdayWednesday => 'Среда';

  @override
  String get weekdayThursday => 'Четверг';

  @override
  String get weekdayFriday => 'Пятница';

  @override
  String get weekdaySaturday => 'Суббота';

  @override
  String get weekdaySunday => 'Воскресенье';

  @override
  String get weekdayMondayShort => 'Пн';

  @override
  String get weekdayTuesdayShort => 'Вт';

  @override
  String get weekdayWednesdayShort => 'Ср';

  @override
  String get weekdayThursdayShort => 'Чт';

  @override
  String get weekdayFridayShort => 'Пт';

  @override
  String get weekdaySaturdayShort => 'Сб';

  @override
  String get weekdaySundayShort => 'Вс';

  @override
  String durationSeconds(int seconds) {
    return '$secondsс';
  }

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutesм $secondsс';
  }

  @override
  String atSetsSummary(int sets) {
    return '$sets×';
  }
}
