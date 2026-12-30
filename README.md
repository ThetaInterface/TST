# TST — Workout Statistics

A Flutter desktop application for planning workouts and storing workout statistics in a shared GitHub repository.

## Features

- workout schedules for every day of the week;
- separate exercise cards with sets, repetitions, rest between sets, and rest after the exercise;
- marking exercises as completed for the current day only;
- viewing your own statistics and the statistics of other participants in the shared repository;
- statistics for a week, month, year, all time, or a custom date range;
- additional metrics including active days, current streak, training volume, and completion rate;
- settings for the repository URL, display name, theme, and application language;
- localization for Russian, English, Japanese, and Korean;
- deleting only the current user's data from the shared repository with confirmation;
- loading data when the application starts and uploading changes after edits or before the application closes;
- a separate `<userId>.json` file for every participant.

## Releases

Prebuilt release archives are attached to GitHub Releases:

- `TST-<version>-linux-x64.7z`
- `TST-<version>-windows-x64.7z`
- `TST-<version>-macos-<arch>.7z`

Extract the archive for your platform and run the application (`tst_workout_statistics` on Linux, `tst_workout_statistics.exe` on Windows, or `tst_workout_statistics.app` on macOS).

## Getting started

Requirements:

- Flutter SDK 3.22 or newer;
- Git;
- an SSH key added to GitHub and verified with `ssh -T git@github.com`.

```bash
flutter pub get
flutter run -d linux # or windows / macos
```

On the first launch, the application asks for the shared repository SSH URL, a unique user ID, and a display name. The default repository is `git@github.com:ThetaInterface/TST.git`.

## Data format

The application reads JSON files from the repository root containing the `userId`, `displayName`, `schedule`, and `completions` fields. When saving, it stages and commits only the current user's file, so the application cannot modify another participant's data through the UI or its own synchronization logic.

## Empty repository setup

An empty GitHub repository is supported as long as it already exists and the user has SSH write access. On the first save, the application creates the current user's JSON file, makes the initial commit, and pushes it automatically. After that, it handles creating, committing, and pushing each participant's JSON file.
