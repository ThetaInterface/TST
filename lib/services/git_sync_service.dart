import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../models/workout_models.dart';

enum SyncErrorCode {
  gitCommand,
  clone,
  invalidUserId,
  fillAllFields,
  fillRepositoryAndName,
}

class SyncException implements Exception {
  const SyncException(this.message, {this.code});

  final String message;
  final SyncErrorCode? code;

  @override
  String toString() => message;
}

class GitSyncService {
  Directory? _repositoryDirectory;

  Future<Directory> _getRepositoryDirectory(String repositoryUrl) async {
    final supportDirectory = await getApplicationSupportDirectory();
    var hash = 7;
    for (final codeUnit in repositoryUrl.codeUnits) {
      hash = (hash * 31 + codeUnit) & 0x7fffffff;
    }
    _repositoryDirectory = Directory(
      path.join(supportDirectory.path, 'repositories', '$hash'),
    );
    return _repositoryDirectory!;
  }

  Future<void> _runGit(List<String> arguments, Directory directory) async {
    final result = await Process.run(
      'git',
      arguments,
      workingDirectory: directory.path,
      runInShell: Platform.isWindows,
    );
    if (result.exitCode != 0) {
      final output = '${result.stdout}\n${result.stderr}'.trim();
      throw SyncException(
        output.isEmpty ? 'Git command failed.' : output,
        code: SyncErrorCode.gitCommand,
      );
    }
  }

  Future<Directory> prepareRepository(String repositoryUrl) async {
    final directory = await _getRepositoryDirectory(repositoryUrl);
    await directory.parent.create(recursive: true);
    if (!await Directory(path.join(directory.path, '.git')).exists()) {
      if (await directory.exists()) await directory.delete(recursive: true);
      await directory.parent.create(recursive: true);
      final result = await Process.run(
          'git',
          [
            'clone',
            repositoryUrl,
            directory.path,
          ],
          runInShell: Platform.isWindows);
      if (result.exitCode != 0) {
        final output = '${result.stdout}\n${result.stderr}'.trim();
        throw SyncException(
          output.isEmpty ? 'Failed to clone repository.' : output,
          code: SyncErrorCode.clone,
        );
      }
    } else {
      final head = await Process.run(
        'git',
        ['rev-parse', '--verify', 'HEAD'],
        workingDirectory: directory.path,
        runInShell: Platform.isWindows,
      );
      if (head.exitCode == 0) {
        await _runGit(['pull', '--rebase', '--autostash'], directory);
      }
    }
    return directory;
  }

  Future<List<WorkoutData>> loadUsers(String repositoryUrl) async {
    final directory = await prepareRepository(repositoryUrl);
    final files = await directory
        .list()
        .where(
          (entity) => entity is File && path.extension(entity.path) == '.json',
        )
        .toList();
    final users = <WorkoutData>[];
    for (final entity in files) {
      try {
        final json = jsonDecode(
          await File(entity.path).readAsString(),
        ) as Map<String, dynamic>;
        users.add(WorkoutData.fromJson(json));
      } on FormatException {
        // Ignore unrelated or partially written JSON files in the shared repository.
      } on TypeError {
        // Ignore a JSON file that does not use the workout data schema.
      }
    }
    users.sort(
      (a, b) =>
          a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()),
    );
    return users;
  }

  Future<void> saveUser(String repositoryUrl, WorkoutData data) async {
    final directory = await prepareRepository(repositoryUrl);
    final fileName = '${_safeFileName(data.userId)}.json';
    final file = File(path.join(directory.path, fileName));
    await file.writeAsString('${data.toPrettyJson()}\n');

    await _runGit(['config', 'user.name', 'TST Workout App'], directory);
    await _runGit([
      'config',
      'user.email',
      '${data.userId}@tst.local',
    ], directory);
    await _runGit(['add', '--', fileName], directory);
    final status = await Process.run(
      'git',
      ['diff', '--cached', '--quiet', '--', fileName],
      workingDirectory: directory.path,
      runInShell: Platform.isWindows,
    );
    if (status.exitCode == 0) return;

    await _runGit([
      'commit',
      '-m',
      'Update workout data for ${data.displayName}',
    ], directory);
    await _runGit(['push', '--set-upstream', 'origin', 'HEAD'], directory);
  }

  Future<void> deleteUser(String repositoryUrl, String userId) async {
    final directory = await prepareRepository(repositoryUrl);
    final fileName = '${_safeFileName(userId)}.json';
    final file = File(path.join(directory.path, fileName));
    if (!await file.exists()) return;

    await _runGit(['config', 'user.name', 'TST Workout App'], directory);
    await _runGit(
        ['config', 'user.email', '${_safeFileName(userId)}@tst.local'],
        directory);
    await _runGit(['rm', '--', fileName], directory);
    await _runGit(
        ['commit', '-m', 'Delete workout data for $userId'], directory);
    await _runGit(['push', '--set-upstream', 'origin', 'HEAD'], directory);
  }

  String _safeFileName(String value) {
    final sanitized = value.trim().replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    if (sanitized.isEmpty || sanitized == '.' || sanitized == '..') {
      throw const SyncException(
        'User ID must contain letters or digits.',
        code: SyncErrorCode.invalidUserId,
      );
    }
    return sanitized;
  }
}
