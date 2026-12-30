// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'TST — 운동 통계';

  @override
  String get navToday => '오늘';

  @override
  String get navSchedule => '일정';

  @override
  String get navStatistics => '통계';

  @override
  String get navSettings => '설정';

  @override
  String get sync => '동기화';

  @override
  String get retry => '다시 시도';

  @override
  String get welcomeTitle => 'TST에 오신 것을 환영합니다';

  @override
  String get welcomeSubtitle =>
      '공유 GitHub 저장소를 연결하세요. SSH 키가 GitHub에 등록되어 있는지 확인하세요.';

  @override
  String get repositoryUrlLabel => '저장소 SSH URL';

  @override
  String get repositoryUrlHint => 'git@github.com:organization/repository.git';

  @override
  String get userIdLabel => '고유 사용자 ID';

  @override
  String get userIdHint => '예: alex_01';

  @override
  String get displayNameLabel => '표시 이름';

  @override
  String get connect => '저장소 연결';

  @override
  String get connecting => '연결 중...';

  @override
  String get fillAllFields => '모든 항목을 입력하세요.';

  @override
  String todayTitle(String date) {
    return '오늘, $date';
  }

  @override
  String get noWorkoutsToday => '오늘 예정된 운동이 없습니다';

  @override
  String completedExercises(int completed, int total) {
    return '$total개 중 $completed개 운동 완료';
  }

  @override
  String get restDayTitle => '회복의 날';

  @override
  String get restDaySubtitle => '‘일정’ 탭에서 운동을 추가하세요.';

  @override
  String get scheduleTitle => '운동 일정';

  @override
  String get scheduleSubtitle => '요일마다 별도의 운동을 설정하세요';

  @override
  String get addExercise => '운동 추가';

  @override
  String get scheduleEmptyTitle => '일정이 비어 있습니다';

  @override
  String get scheduleEmptySubtitle => '운동을 추가하면 일정에 표시됩니다.';

  @override
  String get statisticsTitle => '통계';

  @override
  String get statisticsSubtitle => '원하는 기간 동안 참가자의 진행 상황을 비교하세요';

  @override
  String get participantLabel => '참가자';

  @override
  String get periodWeek => '1주';

  @override
  String get periodMonth => '1개월';

  @override
  String get periodYear => '1년';

  @override
  String get periodAll => '전체 기간';

  @override
  String dateRangeLabel(String start, String end) {
    return '$start — $end';
  }

  @override
  String get completedMetric => '완료';

  @override
  String get scheduledMetric => '예정';

  @override
  String get efficiencyMetric => '달성률';

  @override
  String get activeDaysMetric => '활동 일수';

  @override
  String get currentStreakMetric => '현재 연속 기록';

  @override
  String streakValue(int days) {
    return '$days일';
  }

  @override
  String get volumeMetric => '총 볼륨';

  @override
  String volumeValue(int count) {
    return '$count회';
  }

  @override
  String get progressTitle => '완료 추이';

  @override
  String get noSchedule => '운동 없음';

  @override
  String exerciseSummary(
      int sets, int repetitions, String between, String after) {
    return '$sets세트 × $repetitions회  •  세트 간 휴식 $between  •  종료 후 $after';
  }

  @override
  String exerciseSummaryLine(
      int sets, int repetitions, String between, String after) {
    return '$sets세트 × $repetitions회\n휴식: 세트 간 $between · 운동 후 $after';
  }

  @override
  String get deleteExerciseTitle => '운동을 삭제할까요?';

  @override
  String deleteExerciseMessage(String name, String weekday) {
    return '‘$name’ 운동을 $weekday에서 삭제합니다.';
  }

  @override
  String get cancel => '취소';

  @override
  String get delete => '삭제';

  @override
  String get newExercise => '새 운동';

  @override
  String get editExercise => '운동 수정';

  @override
  String get exerciseNameLabel => '운동 이름';

  @override
  String get setsLabel => '세트';

  @override
  String get repetitionsLabel => '반복';

  @override
  String get restBetweenLabel => '세트 간 휴식(초)';

  @override
  String get restAfterLabel => '운동 후 휴식(초)';

  @override
  String get save => '저장';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsSubtitle => '연결 및 앱 환경 설정';

  @override
  String get profileAndRepository => '프로필 및 저장소';

  @override
  String get userIdLabelShort => '사용자 ID';

  @override
  String get userIdHintText => 'ID는 JSON 파일 이름으로 사용되며 프로필 생성 후에는 변경할 수 없습니다.';

  @override
  String get appearanceAndSync => '화면 및 언어';

  @override
  String get themeLabel => '앱 테마';

  @override
  String get themeSystem => '시스템';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get languageLabel => '앱 언어';

  @override
  String get languageSystem => '시스템';

  @override
  String get languageRussian => '러시아어';

  @override
  String get languageEnglish => '영어';

  @override
  String get languageJapanese => '일본어';

  @override
  String get languageKorean => '한국어';

  @override
  String get settingsSaved => '설정이 저장되었습니다';

  @override
  String get deleteDataTitle => '모든 내 데이터를 삭제할까요?';

  @override
  String get deleteDataMessage =>
      '공유 저장소에서 JSON 파일이 삭제되며 기록, 일정, 완료 표시도 함께 삭제됩니다. 다른 참가자의 데이터는 영향을 받지 않습니다.';

  @override
  String get deleteMyData => '내 데이터 삭제';

  @override
  String get dataDeleted => '저장소에서 내 데이터를 삭제했습니다';

  @override
  String get saveSettings => '설정 저장';

  @override
  String deleteWarning(String userId) {
    return '삭제는 되돌릴 수 없습니다. 앱은 현재 사용자의 $userId.json 파일만 삭제하며 다른 사용자의 파일은 삭제하지 않습니다.';
  }

  @override
  String get fillRepositoryAndName => '저장소 URL과 표시 이름을 입력하세요.';

  @override
  String syncFailed(String error) {
    return '데이터 동기화에 실패했습니다: $error';
  }

  @override
  String get invalidUserId => '사용자 ID에는 문자나 숫자가 하나 이상 있어야 합니다.';

  @override
  String get gitCommandFailed => 'git 명령이 실패했습니다.';

  @override
  String get repositoryCloneFailed => '저장소를 복제하지 못했습니다.';

  @override
  String get weekdayMonday => '월요일';

  @override
  String get weekdayTuesday => '화요일';

  @override
  String get weekdayWednesday => '수요일';

  @override
  String get weekdayThursday => '목요일';

  @override
  String get weekdayFriday => '금요일';

  @override
  String get weekdaySaturday => '토요일';

  @override
  String get weekdaySunday => '일요일';

  @override
  String get weekdayMondayShort => '월';

  @override
  String get weekdayTuesdayShort => '화';

  @override
  String get weekdayWednesdayShort => '수';

  @override
  String get weekdayThursdayShort => '목';

  @override
  String get weekdayFridayShort => '금';

  @override
  String get weekdaySaturdayShort => '토';

  @override
  String get weekdaySundayShort => '일';

  @override
  String durationSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String atSetsSummary(int sets) {
    return '$sets×';
  }
}
