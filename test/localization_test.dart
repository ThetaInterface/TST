import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tst_workout_statistics/l10n/app_localizations.dart';

void main() {
  test('supports Russian, English, Japanese, and Korean locales', () {
    final supported = AppLocalizations.supportedLocales
        .map((locale) => locale.languageCode)
        .toSet();
    expect(supported, containsAll(['ru', 'en', 'ja', 'ko']));

    expect(lookupAppLocalizations(const Locale('ru')).navSettings, 'Настройки');
    expect(lookupAppLocalizations(const Locale('en')).navSettings, 'Settings');
    expect(lookupAppLocalizations(const Locale('ja')).navSettings, '設定');
    expect(lookupAppLocalizations(const Locale('ko')).navSettings, '설정');
  });
}
