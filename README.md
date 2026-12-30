# TST — Workout Statistics

A Flutter desktop application for planning workouts and storing workout statistics in a shared GitHub repository.

## Features

- workout schedules for every day of the week;
- separate exercise cards with sets, repetitions, rest between sets, and rest after the exercise;
- marking exercises as completed for the current day only;
- viewing your own statistics and the statistics of other participants in the shared repository;
- statistics for a selected date range;
- loading data when the application starts and uploading changes after edits or before the application closes;
- a separate `<userId>.json` file for every participant.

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

GitHub must accept at least one initial commit before the application can clone the repository and create participant files. After that, the application handles creating, committing, and pushing each user's JSON file automatically.
