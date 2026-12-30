import 'package:shared_preferences/shared_preferences.dart';

class AppSettings {
  const AppSettings({
    required this.repositoryUrl,
    required this.userId,
    required this.displayName,
    this.themeMode = 'system',
    this.localeCode = 'system',
    this.dataDeleted = false,
  });

  final String repositoryUrl;
  final String userId;
  final String displayName;
  final String themeMode;
  final String localeCode;
  final bool dataDeleted;

  bool get isComplete =>
      repositoryUrl.trim().isNotEmpty &&
      userId.trim().isNotEmpty &&
      displayName.trim().isNotEmpty;

  AppSettings copyWith({
    String? repositoryUrl,
    String? userId,
    String? displayName,
    String? themeMode,
    String? localeCode,
    bool? dataDeleted,
  }) {
    return AppSettings(
      repositoryUrl: repositoryUrl ?? this.repositoryUrl,
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      themeMode: themeMode ?? this.themeMode,
      localeCode: localeCode ?? this.localeCode,
      dataDeleted: dataDeleted ?? this.dataDeleted,
    );
  }
}

class SettingsService {
  static const _repositoryUrlKey = 'repositoryUrl';
  static const _userIdKey = 'userId';
  static const _displayNameKey = 'displayName';
  static const _themeModeKey = 'themeMode';
  static const _localeCodeKey = 'localeCode';
  static const _dataDeletedKey = 'dataDeleted';

  Future<AppSettings> read() async {
    final preferences = await SharedPreferences.getInstance();
    return AppSettings(
      repositoryUrl: preferences.getString(_repositoryUrlKey) ?? '',
      userId: preferences.getString(_userIdKey) ?? '',
      displayName: preferences.getString(_displayNameKey) ?? '',
      themeMode: preferences.getString(_themeModeKey) ?? 'system',
      localeCode: preferences.getString(_localeCodeKey) ?? 'system',
      dataDeleted: preferences.getBool(_dataDeletedKey) ?? false,
    );
  }

  Future<void> save(AppSettings settings) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _repositoryUrlKey,
      settings.repositoryUrl.trim(),
    );
    await preferences.setString(_userIdKey, settings.userId.trim());
    await preferences.setString(_displayNameKey, settings.displayName.trim());
    await preferences.setString(_themeModeKey, settings.themeMode);
    await preferences.setString(_localeCodeKey, settings.localeCode);
    await preferences.setBool(_dataDeletedKey, settings.dataDeleted);
  }
}
