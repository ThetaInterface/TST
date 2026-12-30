import 'dart:async';

import 'package:flutter/foundation.dart';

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

  bool get isConfigured => settings?.isComplete == true;

  Future<void> initialize() async {
    settings = await _settingsService.read();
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
    await _settingsService.save(nextSettings);
    currentUser = WorkoutData(
      userId: userId.trim(),
      displayName: displayName.trim(),
    );
    await sync();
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
    if (appSettings == null || data == null) return;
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

  void updateSchedule(int weekday, List<Exercise> exercises) {
    currentUser?.schedule[weekday] = exercises;
    notifyListeners();
    unawaited(saveCurrentUser());
  }

  void markCompleted(String dateKey, String exerciseId, bool completed) {
    currentUser?.setCompleted(dateKey, exerciseId, completed);
    notifyListeners();
    unawaited(saveCurrentUser());
  }

  String _formatError(Object error) {
    if (error is SyncException) return error.message;
    return 'Не удалось синхронизировать данные: $error';
  }
}
