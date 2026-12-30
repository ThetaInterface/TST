import 'package:flutter/material.dart';

import '../app_controller.dart';
import '../l10n/app_localizations.dart';
import '../services/git_sync_service.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({required this.controller, super.key});

  final AppController controller;

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final repositoryController = TextEditingController(
    text: 'git@github.com:ThetaInterface/TST.git',
  );
  final userIdController = TextEditingController();
  final nameController = TextEditingController();
  bool isConnecting = false;
  String? error;

  @override
  void dispose() {
    repositoryController.dispose();
    userIdController.dispose();
    nameController.dispose();
    super.dispose();
  }

  Future<void> _connect() async {
    final l10n = AppLocalizations.of(context)!;
    if (repositoryController.text.trim().isEmpty ||
        userIdController.text.trim().isEmpty ||
        nameController.text.trim().isEmpty) {
      setState(() => error = l10n.fillAllFields);
      return;
    }
    setState(() {
      isConnecting = true;
      error = null;
    });
    try {
      await widget.controller.configure(
        repositoryUrl: repositoryController.text,
        userId: userIdController.text,
        displayName: nameController.text,
      );
    } on SyncException catch (exception) {
      if (mounted) {
        setState(
          () => error = widget.controller.localizeException(exception, l10n),
        );
      }
    } finally {
      if (mounted) setState(() => isConnecting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.fitness_center, size: 44, color: colors.primary),
                    const SizedBox(height: 22),
                    Text(
                      l10n.welcomeTitle,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.welcomeSubtitle,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 28),
                    TextField(
                      controller: repositoryController,
                      decoration: InputDecoration(
                        labelText: l10n.repositoryUrlLabel,
                        hintText: l10n.repositoryUrlHint,
                        prefixIcon: const Icon(Icons.cloud_outlined),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: userIdController,
                      decoration: InputDecoration(
                        labelText: l10n.userIdLabel,
                        hintText: l10n.userIdHint,
                        prefixIcon: const Icon(Icons.alternate_email),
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
                    if (error != null) ...[
                      const SizedBox(height: 16),
                      Text(error!, style: TextStyle(color: colors.error)),
                    ],
                    const SizedBox(height: 26),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: isConnecting ? null : _connect,
                        icon: isConnecting
                            ? const SizedBox.square(
                                dimension: 18,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.link),
                        label: Text(
                          isConnecting ? l10n.connecting : l10n.connect,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
