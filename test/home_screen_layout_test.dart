import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tst_workout_statistics/app_controller.dart';
import 'package:tst_workout_statistics/l10n/app_localizations.dart';
import 'package:tst_workout_statistics/models/workout_models.dart';
import 'package:tst_workout_statistics/screens/home_screen.dart';
import 'package:tst_workout_statistics/services/settings_service.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });

  for (final code in ['ru', 'en', 'ja', 'ko']) {
    testWidgets('home screen renders and centers settings icon ($code)',
        (tester) async {
      final controller = AppController()
        ..settings = const AppSettings(
          repositoryUrl: 'git@github.com:example/repo.git',
          userId: 'alex',
          displayName: 'Alex',
          localeCode: 'ru',
        )
        ..currentUser = WorkoutData(
          userId: 'alex',
          displayName: 'Alex',
          schedule: {
            1: const [
              Exercise(
                id: 'squat',
                name: 'Squat',
                sets: 3,
                repetitions: 10,
                restBetweenSeconds: 60,
                restAfterSeconds: 120,
              ),
            ],
          },
        )
        ..users = [
          WorkoutData(userId: 'alex', displayName: 'Alex'),
        ];

      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(code),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: HomeScreen(controller: controller),
        ),
      );
      await tester.pumpAndSettle();

      final l10n = lookupAppLocalizations(Locale(code));
      final sidebar = find.byKey(const ValueKey('navigation-sidebar'));
      expect(sidebar, findsOneWidget);
      expect(tester.getTopLeft(sidebar).dy, 0);
      final settingsIcon = find.byIcon(Icons.settings_outlined);
      expect(settingsIcon, findsOneWidget);
      expect(tester.getCenter(settingsIcon).dx, closeTo(52, 1));

      await tester.tap(find.text(l10n.navSchedule));
      await tester.pumpAndSettle();
      expect(find.text(l10n.addExercise), findsOneWidget);

      await tester.tap(find.text(l10n.navStatistics));
      await tester.pumpAndSettle();
      expect(find.text(l10n.completedMetric), findsOneWidget);

      await tester.tap(find.text(l10n.navSettings));
      await tester.pumpAndSettle();
      expect(find.text(l10n.settingsSubtitle), findsOneWidget);
      final saveButton = find.byKey(const ValueKey('save-settings-button'));
      expect(saveButton, findsOneWidget);
      final saveButtonSize = tester.getSize(saveButton);
      expect(saveButtonSize.height, greaterThanOrEqualTo(54));
      expect(saveButtonSize.width, greaterThan(300));
      await tester.drag(find.byType(ListView), const Offset(0, -700));
      await tester.pumpAndSettle();
      expect(find.text(l10n.deleteMyData), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
