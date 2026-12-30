import 'dart:async';

import 'package:flutter/material.dart';

import 'l10n/app_localizations.dart';
import 'models/workout_models.dart';
import 'services/git_sync_service.dart';
import 'services/settings_service.dart';

class AppController extends ChangeNotifier {
  AppController({SettingsService? settingsService, GitSyncService? syncService})
      : _settingsService = settingsService ?? SettingsService(),
        _syncService = syncService ?? GitSyncService();

  final SettingsService _settingsService;
  final GitSyncService _syncService;
  AppSettings? settings;
  WorkoutData? currentUser;
  List<WorkoutData> users = [];
  bool isLoading = false;
  bool isSaving = false;
  String? errorMessage;
  String? errorLocalizationKey;
  Object? errorDetails;
  DateTime? lastSyncedAt;
  Future<void>? _activeSync;
  Future<void> _saveQueue = Future<void>.value();
  bool _userDataDeleted = false;

  bool get isConfigured => settings?.isComplete == true;

  ThemeMode get themeMode {
    switch (settings?.themeMode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Locale? get locale {
    switch (settings?.localeCode) {
      case 'ru':
        return const Locale('ru');
      case 'en':
        return const Locale('en');
      case 'ja':
        return const Locale('ja');
      case 'ko':
        return const Locale('ko');
      default:
        return null;
    }
  }

  Future<void> initialize() async {
    settings = await _settingsService.read();
    _userDataDeleted = settings?.dataDeleted ?? false;
    if (isConfigured) await sync();
    notifyListeners();
  }

  Future<void> configure({
    required String repositoryUrl,
    required String userId,
    required String displayName,
  }) async {
    final nextSettings = AppSettings(
      repositoryUrl: repositoryUrl,
      userId: userId,
      displayName: displayName,
    );
    if (!nextSettings.isComplete) {
      throw const SyncException(
        'Please fill in all fields.',
        code: SyncErrorCode.fillAllFields,
      );
    }
    settings = nextSettings;
    _userDataDeleted = false;
    await _settingsService.save(nextSettings);
    currentUser = WorkoutData(
      userId: userId.trim(),
      displayName: displayName.trim(),
    );
    await sync();
  }

  Future<void> updateSettings({
    required String repositoryUrl,
    required String displayName,
    required String themeMode,
    required String localeCode,
  }) async {
    final current = settings;
    if (current == null ||
        repositoryUrl.trim().isEmpty ||
        displayName.trim().isEmpty) {
      throw const SyncException(
        'Please fill in the repository URL and display name.',
        code: SyncErrorCode.fillRepositoryAndName,
      );
    }
    final repositoryChanged =
        current.repositoryUrl.trim() != repositoryUrl.trim();
    settings = current.copyWith(
      repositoryUrl: repositoryUrl,
      displayName: displayName,
      themeMode: themeMode,
      localeCode: localeCode,
      dataDeleted: repositoryChanged ? false : current.dataDeleted,
    );
    _userDataDeleted = repositoryChanged ? false : _userDataDeleted;
    await _settingsService.save(settings!);
    if (currentUser != null) currentUser!.displayName = displayName.trim();
    notifyListeners();
    if (repositoryChanged || currentUser == null) {
      await sync();
    } else {
      await saveCurrentUser();
    }
  }

  Future<void> sync() {
    final runningSync = _activeSync;
    if (runningSync != null) return runningSync;
    final operation = _syncInternal();
    _activeSync = operation;
    operation.whenComplete(() {
      if (identical(_activeSync, operation)) _activeSync = null;
    });
    return operation;
  }

  Future<void> _syncInternal() async {
    final appSettings = settings;
    if (appSettings == null || !appSettings.isComplete) return;
    isLoading = true;
    _clearError();
    notifyListeners();
    try {
      final loadedUsers = await _syncService.loadUsers(
        appSettings.repositoryUrl,
      );
      final matchingUsers = loadedUsers.where(
        (item) => item.userId == appSettings.userId,
      );
      final matching = matchingUsers.isEmpty ? null : matchingUsers.first;
      currentUser = matching ??
          WorkoutData(
            userId: appSettings.userId,
            displayName: appSettings.displayName,
          );
      currentUser!.displayName = appSettings.displayName;
      users = [
        for (final user in loadedUsers)
          if (user.userId != currentUser!.userId) user,
        currentUser!,
      ];
      lastSyncedAt = DateTime.now();
    } catch (error) {
      errorMessage = _formatError(error);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> saveCurrentUser() async {
    _saveQueue = _saveQueue.then((_) => _saveCurrentUserInternal());
    return _saveQueue;
  }

  Future<void> _saveCurrentUserInternal() async {
    final appSettings = settings;
    final data = currentUser;
    if (appSettings == null || data == null || _userDataDeleted) return;
    isSaving = true;
    _clearError();
    notifyListeners();
    try {
      await _syncService.saveUser(appSettings.repositoryUrl, data);
      lastSyncedAt = DateTime.now();
      users = [
        for (final user in users)
          if (user.userId != data.userId) user,
        data,
      ];
    } catch (error) {
      errorMessage = _formatError(error);
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<void> saveAndSync() => saveCurrentUser();

  Future<void> deleteCurrentUser() async {
    final appSettings = settings;
    final data = currentUser;
    if (appSettings == null || data == null) return;
    _saveQueue = _saveQueue.then((_) async {
      isSaving = true;
      _clearError();
      notifyListeners();
      try {
        await _syncService.deleteUser(appSettings.repositoryUrl, data.userId);
        currentUser = WorkoutData(
          userId: appSettings.userId,
          displayName: appSettings.displayName,
        );
        _userDataDeleted = true;
        settings = settings?.copyWith(dataDeleted: true);
        if (settings != null) await _settingsService.save(settings!);
        users = [
          for (final user in users)
            if (user.userId != appSettings.userId) user,
          currentUser!,
        ];
        lastSyncedAt = DateTime.now();
      } catch (error) {
        errorMessage = _formatError(error);
      } finally {
        isSaving = false;
        notifyListeners();
      }
    });
    return _saveQueue;
  }

  void updateSchedule(int weekday, List<Exercise> exercises) {
    _userDataDeleted = false;
    _clearDeletedState();
    currentUser?.schedule[weekday] = exercises;
    notifyListeners();
    unawaited(saveCurrentUser());
  }

  void markCompleted(String dateKey, String exerciseId, bool completed) {
    _userDataDeleted = false;
    _clearDeletedState();
    currentUser?.setCompleted(dateKey, exerciseId, completed);
    notifyListeners();
    unawaited(saveCurrentUser());
  }

  void _clearDeletedState() {
    final currentSettings = settings;
    if (currentSettings == null || !currentSettings.dataDeleted) return;
    settings = currentSettings.copyWith(dataDeleted: false);
    unawaited(_settingsService.save(settings!));
  }

  void _clearError() {
    errorMessage = null;
    errorLocalizationKey = null;
    errorDetails = null;
  }

  String _formatError(Object error) {
    if (error is SyncException) {
      switch (error.code) {
        case SyncErrorCode.gitCommand:
          errorLocalizationKey = error.message == 'Git command failed.'
              ? 'gitCommandFailed'
              : null;
          errorDetails = error.message;
          return error.message;
        case SyncErrorCode.clone:
          errorLocalizationKey = 'repositoryCloneFailed';
          errorDetails = error.message;
          return error.message;
        case SyncErrorCode.invalidUserId:
          errorLocalizationKey = 'invalidUserId';
          errorDetails = error.message;
          return error.message;
        case SyncErrorCode.fillAllFields:
          errorLocalizationKey = 'fillAllFields';
          errorDetails = error.message;
          return error.message;
        case SyncErrorCode.fillRepositoryAndName:
          errorLocalizationKey = 'fillRepositoryAndName';
          errorDetails = error.message;
          return error.message;
        case null:
          errorLocalizationKey = null;
          errorDetails = null;
          return error.message;
      }
    }
    errorLocalizationKey = 'syncFailed';
    errorDetails = error;
    return 'Failed to sync data: $error';
  }

  String localizedError(AppLocalizations l10n) {
    switch (errorLocalizationKey) {
      case 'gitCommandFailed':
        return l10n.gitCommandFailed;
      case 'repositoryCloneFailed':
        return l10n.repositoryCloneFailed;
      case 'invalidUserId':
        return l10n.invalidUserId;
      case 'fillAllFields':
        return l10n.fillAllFields;
      case 'fillRepositoryAndName':
        return l10n.fillRepositoryAndName;
      case 'syncFailed':
        return l10n.syncFailed('${errorDetails ?? ''}');
      default:
        return errorMessage ?? '';
    }
  }

  String localizeException(SyncException error, AppLocalizations l10n) {
    switch (error.code) {
      case SyncErrorCode.gitCommand:
        return error.message == 'Git command failed.'
            ? l10n.gitCommandFailed
            : error.message;
      case SyncErrorCode.clone:
        return error.message == 'Failed to clone repository.'
            ? l10n.repositoryCloneFailed
            : error.message;
      case SyncErrorCode.invalidUserId:
        return l10n.invalidUserId;
      case SyncErrorCode.fillAllFields:
        return l10n.fillAllFields;
      case SyncErrorCode.fillRepositoryAndName:
        return l10n.fillRepositoryAndName;
      case null:
        return error.message;
    }
  }
}
