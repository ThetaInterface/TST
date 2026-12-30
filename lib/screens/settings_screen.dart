import 'package:flutter/material.dart';

import '../app_controller.dart';
import '../services/git_sync_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({required this.controller, super.key});

  final AppController controller;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final TextEditingController repositoryController;
  late final TextEditingController nameController;
  late String themeMode;
  bool isSaving = false;
  String? formError;

  @override
  void initState() {
    super.initState();
    final settings = widget.controller.settings!;
    repositoryController = TextEditingController(text: settings.repositoryUrl);
    nameController = TextEditingController(text: settings.displayName);
    themeMode = settings.themeMode;
  }

  @override
  void dispose() {
    repositoryController.dispose();
    nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      isSaving = true;
      formError = null;
    });
    try {
      await widget.controller.updateSettings(
        repositoryUrl: repositoryController.text,
        displayName: nameController.text,
        themeMode: themeMode,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Настройки сохранены')),
        );
      }
    } on SyncException catch (error) {
      if (mounted) setState(() => formError = error.message);
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  Future<void> _deleteData() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Удалить все свои данные?'),
        content: const Text(
          'Ваш JSON-файл будет удалён из общего репозитория вместе с историей, расписанием и отметками выполнения. Данные других участников не затрагиваются.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Отмена'),
          ),
          FilledButton.tonal(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Удалить мои данные'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await widget.controller.deleteCurrentUser();
    if (!mounted) return;
    if (widget.controller.errorMessage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ваши данные удалены из репозитория')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = widget.controller.settings!;
    return ListView(
      padding: const EdgeInsets.fromLTRB(32, 28, 32, 40),
      children: [
        Text('Настройки', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        Text(
          'Параметры подключения и поведения приложения',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 26),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Профиль и репозиторий',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 18),
                TextField(
                  controller: repositoryController,
                  decoration: const InputDecoration(
                    labelText: 'SSH URL репозитория',
                    prefixIcon: Icon(Icons.cloud_outlined),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Отображаемое имя',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: 14),
                InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'ID пользователя',
                    prefixIcon: Icon(Icons.alternate_email),
                  ),
                  child: Text(settings.userId),
                ),
                const SizedBox(height: 8),
                Text(
                  'ID используется как имя JSON-файла и не меняется после создания профиля.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Внешний вид и синхронизация',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 18),
                DropdownButtonFormField<String>(
                  initialValue: themeMode,
                  decoration: const InputDecoration(
                    labelText: 'Тема приложения',
                    prefixIcon: Icon(Icons.palette_outlined),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'system', child: Text('Системная')),
                    DropdownMenuItem(value: 'light', child: Text('Светлая')),
                    DropdownMenuItem(value: 'dark', child: Text('Тёмная')),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => themeMode = value);
                  },
                ),
              ],
            ),
          ),
        ),
        if (formError != null) ...[
          const SizedBox(height: 14),
          Text(formError!,
              style: TextStyle(color: Theme.of(context).colorScheme.error)),
        ],
        const SizedBox(height: 18),
        Row(
          children: [
            FilledButton.icon(
              onPressed: isSaving ? null : _save,
              icon: isSaving
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.save_outlined),
              label: const Text('Сохранить настройки'),
            ),
            const SizedBox(width: 12),
            OutlinedButton.icon(
              onPressed: isSaving ? null : _deleteData,
              icon: const Icon(Icons.delete_forever_outlined),
              label: const Text('Удалить мои данные'),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Card(
          color: Theme.of(context).colorScheme.errorContainer,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline,
                    color: Theme.of(context).colorScheme.onErrorContainer),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Удаление необратимо: приложение удаляет только файл ${settings.userId}.json текущего пользователя и не выполняет операции удаления для чужих файлов.',
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.onErrorContainer),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
