import 'package:shared_preferences/shared_preferences.dart';

class AppSettings {
  const AppSettings({
    required this.repositoryUrl,
    required this.userId,
    required this.displayName,
  });

  final String repositoryUrl;
  final String userId;
  final String displayName;

  bool get isComplete =>
      repositoryUrl.trim().isNotEmpty &&
      userId.trim().isNotEmpty &&
      displayName.trim().isNotEmpty;
}

class SettingsService {
  static const _repositoryUrlKey = 'repositoryUrl';
  static const _userIdKey = 'userId';
  static const _displayNameKey = 'displayName';

  Future<AppSettings> read() async {
    final preferences = await SharedPreferences.getInstance();
    return AppSettings(
      repositoryUrl: preferences.getString(_repositoryUrlKey) ?? '',
      userId: preferences.getString(_userIdKey) ?? '',
      displayName: preferences.getString(_displayNameKey) ?? '',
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
  }
}
