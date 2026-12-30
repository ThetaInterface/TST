import 'package:flutter/material.dart';

import '../app_controller.dart';
import '../l10n/app_localizations.dart';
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
  late String localeCode;
  bool isSaving = false;
  String? formError;

  @override
  void initState() {
    super.initState();
    final settings = widget.controller.settings!;
    repositoryController = TextEditingController(text: settings.repositoryUrl);
    nameController = TextEditingController(text: settings.displayName);
    themeMode = settings.themeMode;
    localeCode = settings.localeCode;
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
        localeCode: localeCode,
      );
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.settingsSaved)),
        );
      }
    } on SyncException catch (error) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(
          () => formError = widget.controller.localizeException(error, l10n),
        );
      }
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  Future<void> _deleteData() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteDataTitle),
        content: Text(l10n.deleteDataMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton.tonal(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.deleteMyData),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await widget.controller.deleteCurrentUser();
    if (!mounted) return;
    if (widget.controller.errorMessage == null) {
      final currentL10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(currentL10n.dataDeleted)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = widget.controller.settings!;
    return ListView(
      padding: const EdgeInsets.fromLTRB(32, 28, 32, 40),
      children: [
        Text(l10n.settingsTitle,
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        Text(
          l10n.settingsSubtitle,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 26),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.profileAndRepository,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: repositoryController,
                  decoration: InputDecoration(
                    labelText: l10n.repositoryUrlLabel,
                    prefixIcon: const Icon(Icons.cloud_outlined),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: l10n.displayNameLabel,
                    prefixIcon: const Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: 14),
                InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.userIdLabelShort,
                    prefixIcon: const Icon(Icons.alternate_email),
                  ),
                  child: Text(settings.userId),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.userIdHintText,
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
                Text(
                  l10n.appearanceAndSync,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 18),
                DropdownButtonFormField<String>(
                  key: ValueKey('theme-$themeMode'),
                  initialValue: themeMode,
                  decoration: InputDecoration(
                    labelText: l10n.themeLabel,
                    prefixIcon: const Icon(Icons.palette_outlined),
                  ),
                  items: [
                    DropdownMenuItem(
                        value: 'system', child: Text(l10n.themeSystem)),
                    DropdownMenuItem(
                        value: 'light', child: Text(l10n.themeLight)),
                    DropdownMenuItem(
                        value: 'dark', child: Text(l10n.themeDark)),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => themeMode = value);
                  },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  key: ValueKey('locale-$localeCode'),
                  initialValue: localeCode,
                  decoration: InputDecoration(
                    labelText: l10n.languageLabel,
                    prefixIcon: const Icon(Icons.language),
                  ),
                  items: [
                    DropdownMenuItem(
                        value: 'system', child: Text(l10n.languageSystem)),
                    DropdownMenuItem(
                        value: 'ru', child: Text(l10n.languageRussian)),
                    DropdownMenuItem(
                        value: 'en', child: Text(l10n.languageEnglish)),
                    DropdownMenuItem(
                        value: 'ja', child: Text(l10n.languageJapanese)),
                    DropdownMenuItem(
                        value: 'ko', child: Text(l10n.languageKorean)),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => localeCode = value);
                  },
                ),
              ],
            ),
          ),
        ),
        if (formError != null) ...[
          const SizedBox(height: 14),
          Text(
            formError!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
        const SizedBox(height: 18),
        Wrap(
          spacing: 12,
          runSpacing: 10,
          children: [
            FilledButton.icon(
              onPressed: isSaving ? null : _save,
              icon: isSaving
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              label: Text(l10n.saveSettings),
            ),
            OutlinedButton.icon(
              onPressed: isSaving ? null : _deleteData,
              icon: const Icon(Icons.delete_forever_outlined),
              label: Text(l10n.deleteMyData),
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
                Icon(
                  Icons.info_outline,
                  color: Theme.of(context).colorScheme.onErrorContainer,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.deleteWarning(settings.userId),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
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
