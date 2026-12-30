// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'TST — ワークアウト統計';

  @override
  String get navToday => '今日';

  @override
  String get navSchedule => '予定';

  @override
  String get navStatistics => '統計';

  @override
  String get navSettings => '設定';

  @override
  String get sync => '同期';

  @override
  String get retry => '再試行';

  @override
  String get welcomeTitle => 'TST へようこそ';

  @override
  String get welcomeSubtitle =>
      '共有 GitHub リポジトリを接続してください。SSH キーが GitHub に登録されていることを確認してください。';

  @override
  String get repositoryUrlLabel => 'リポジトリの SSH URL';

  @override
  String get repositoryUrlHint => 'git@github.com:organization/repository.git';

  @override
  String get userIdLabel => '一意のユーザー ID';

  @override
  String get userIdHint => '例: alex_01';

  @override
  String get displayNameLabel => '表示名';

  @override
  String get connect => 'リポジトリを接続';

  @override
  String get connecting => '接続中...';

  @override
  String get fillAllFields => 'すべての項目を入力してください。';

  @override
  String todayTitle(String date) {
    return '今日、$date';
  }

  @override
  String get noWorkoutsToday => '今日のトレーニングはありません';

  @override
  String completedExercises(int completed, int total) {
    return '$total 件中 $completed 件のエクササイズを完了';
  }

  @override
  String get restDayTitle => 'リカバリーデー';

  @override
  String get restDaySubtitle => '「予定」タブでエクササイズを追加してください。';

  @override
  String get scheduleTitle => 'トレーニング予定';

  @override
  String get scheduleSubtitle => '曜日ごとに個別のトレーニングを設定します';

  @override
  String get addExercise => 'エクササイズを追加';

  @override
  String get scheduleEmptyTitle => '予定はまだありません';

  @override
  String get scheduleEmptySubtitle => 'エクササイズを追加すると予定に表示されます。';

  @override
  String get statisticsTitle => '統計';

  @override
  String get statisticsSubtitle => '指定した期間で参加者の進捗を比較できます';

  @override
  String get participantLabel => '参加者';

  @override
  String get periodWeek => '1週間';

  @override
  String get periodMonth => '1か月';

  @override
  String get periodYear => '1年間';

  @override
  String get periodAll => '全期間';

  @override
  String dateRangeLabel(String start, String end) {
    return '$start — $end';
  }

  @override
  String get completedMetric => '完了';

  @override
  String get scheduledMetric => '予定';

  @override
  String get efficiencyMetric => '達成率';

  @override
  String get activeDaysMetric => '活動日数';

  @override
  String get currentStreakMetric => '現在の連続記録';

  @override
  String streakValue(int days) {
    return '$days 日';
  }

  @override
  String get volumeMetric => '総ボリューム';

  @override
  String volumeValue(int count) {
    return '$count 回';
  }

  @override
  String get progressTitle => '完了率の推移';

  @override
  String get noSchedule => 'エクササイズなし';

  @override
  String exerciseSummary(
      int sets, int repetitions, String between, String after) {
    return '$sets セット × $repetitions 回  •  セット間休憩 $between  •  終了後 $after';
  }

  @override
  String exerciseSummaryLine(
      int sets, int repetitions, String between, String after) {
    return '$sets セット × $repetitions 回\n休憩: セット間 $between · エクササイズ後 $after';
  }

  @override
  String get deleteExerciseTitle => 'エクササイズを削除しますか？';

  @override
  String deleteExerciseMessage(String name, String weekday) {
    return '「$name」を$weekdayから削除します。';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String get delete => '削除';

  @override
  String get newExercise => '新しいエクササイズ';

  @override
  String get editExercise => 'エクササイズを編集';

  @override
  String get exerciseNameLabel => 'エクササイズ名';

  @override
  String get setsLabel => 'セット数';

  @override
  String get repetitionsLabel => '回数';

  @override
  String get restBetweenLabel => 'セット間休憩（秒）';

  @override
  String get restAfterLabel => '終了後休憩（秒）';

  @override
  String get save => '保存';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsSubtitle => '接続とアプリの設定';

  @override
  String get profileAndRepository => 'プロフィールとリポジトリ';

  @override
  String get userIdLabelShort => 'ユーザー ID';

  @override
  String get userIdHintText => 'ID は JSON ファイル名として使用され、プロフィール作成後は変更できません。';

  @override
  String get appearanceAndSync => '外観と言語';

  @override
  String get themeLabel => 'アプリのテーマ';

  @override
  String get themeSystem => 'システム';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get languageLabel => 'アプリの言語';

  @override
  String get languageSystem => 'システム';

  @override
  String get languageRussian => 'ロシア語';

  @override
  String get languageEnglish => '英語';

  @override
  String get languageJapanese => '日本語';

  @override
  String get languageKorean => '韓国語';

  @override
  String get settingsSaved => '設定を保存しました';

  @override
  String get deleteDataTitle => 'すべてのデータを削除しますか？';

  @override
  String get deleteDataMessage =>
      'JSON ファイルが共有リポジトリから削除され、履歴、予定、完了記録も失われます。他の参加者のデータには影響しません。';

  @override
  String get deleteMyData => '自分のデータを削除';

  @override
  String get dataDeleted => 'リポジトリからデータを削除しました';

  @override
  String get saveSettings => '設定を保存';

  @override
  String deleteWarning(String userId) {
    return '削除は元に戻せません。アプリが削除するのは現在のユーザーの $userId.json ファイルのみで、他のユーザーのファイルは削除しません。';
  }

  @override
  String get fillRepositoryAndName => 'リポジトリ URL と表示名を入力してください。';

  @override
  String syncFailed(String error) {
    return 'データの同期に失敗しました: $error';
  }

  @override
  String get invalidUserId => 'ユーザー ID には文字または数字を少なくとも 1 文字含めてください。';

  @override
  String get gitCommandFailed => 'git コマンドが失敗しました。';

  @override
  String get repositoryCloneFailed => 'リポジトリのクローンに失敗しました。';

  @override
  String get weekdayMonday => '月曜日';

  @override
  String get weekdayTuesday => '火曜日';

  @override
  String get weekdayWednesday => '水曜日';

  @override
  String get weekdayThursday => '木曜日';

  @override
  String get weekdayFriday => '金曜日';

  @override
  String get weekdaySaturday => '土曜日';

  @override
  String get weekdaySunday => '日曜日';

  @override
  String get weekdayMondayShort => '月';

  @override
  String get weekdayTuesdayShort => '火';

  @override
  String get weekdayWednesdayShort => '水';

  @override
  String get weekdayThursdayShort => '木';

  @override
  String get weekdayFridayShort => '金';

  @override
  String get weekdaySaturdayShort => '土';

  @override
  String get weekdaySundayShort => '日';

  @override
  String durationSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String atSetsSummary(int sets) {
    return '$sets×';
  }
}
