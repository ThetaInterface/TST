import 'dart:async';

import 'package:flutter/material.dart';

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
      throw const SyncException('Заполните все поля.');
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
  }) async {
    final current = settings;
    if (current == null ||
        repositoryUrl.trim().isEmpty ||
        displayName.trim().isEmpty) {
      throw const SyncException('Заполните URL репозитория и имя.');
    }
    final repositoryChanged =
        current.repositoryUrl.trim() != repositoryUrl.trim();
    settings = current.copyWith(
      repositoryUrl: repositoryUrl,
      displayName: displayName,
      themeMode: themeMode,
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
    errorMessage = null;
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
    errorMessage = null;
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
      errorMessage = null;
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

  String _formatError(Object error) {
    if (error is SyncException) return error.message;
    return 'Не удалось синхронизировать данные: $error';
  }
}
