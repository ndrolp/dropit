import 'dart:io';
import 'dart:convert';

import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/core/data/local_data_backup.dart';
import 'package:dropit/core/services/plan_notification_service.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DataManagementPage extends ConsumerStatefulWidget {
  const DataManagementPage({super.key});

  @override
  ConsumerState<DataManagementPage> createState() => _DataManagementPageState();
}

class _DataManagementPageState extends ConsumerState<DataManagementPage> {
  bool _busy = false;

  Future<void> _export() async {
    setState(() => _busy = true);
    try {
      final l10n = AppLocalizations.of(context)!;
      final backup = await LocalDataTransfer(ref.read(databaseProvider))
          .exportBackup();
      final path = await FilePicker.platform.saveFile(
        dialogTitle: l10n.exportData,
        fileName: 'dropit-backup.json',
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
      if (path != null) {
        await File(path).writeAsString(backup.encode());
        if (mounted) _show(l10n.exportComplete);
      }
    } on Exception {
      if (mounted) _show(AppLocalizations.of(context)!.dataOperationError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _import() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        withData: true,
      );
      final selected = result?.files.single;
      if (selected == null) return;
      final source = selected.bytes != null
          ? utf8.decode(selected.bytes!)
          : await File(selected.path!).readAsString();
      final backup = LocalDataBackup.fromJson(source);
      if (!mounted) return;
      final approved = await _confirm(
        AppLocalizations.of(context)!.importData,
        AppLocalizations.of(context)!.importDataDescription,
      );
      if (approved != true) return;
      setState(() => _busy = true);
      await LocalDataTransfer(ref.read(databaseProvider)).importBackup(backup);
      await PlanNotificationService.instance.syncPlanNotifications(
        ref.read(databaseProvider),
      );
      if (mounted) _show(AppLocalizations.of(context)!.importComplete);
    } on FormatException {
      if (mounted) _show(AppLocalizations.of(context)!.invalidBackup);
    } on Exception {
      if (mounted) _show(AppLocalizations.of(context)!.dataOperationError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deleteAll() async {
    final l10n = AppLocalizations.of(context)!;
    final approved = await _confirm(
      l10n.deleteAllData,
      l10n.deleteAllDataDescription,
    );
    if (approved != true) return;
    setState(() => _busy = true);
    try {
      final database = ref.read(databaseProvider);
      await LocalDataTransfer(database).deleteAll();
      await PlanNotificationService.instance.syncPlanNotifications(database);
      if (mounted) context.go(Routes.onboarding);
    } on Exception {
      if (mounted) _show(l10n.dataOperationError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<bool?> _confirm(String title, String content) => showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(content),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(AppLocalizations.of(context)!.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(AppLocalizations.of(context)!.confirm),
        ),
      ],
    ),
  );

  void _show(String message) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.dataManagement)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(l10n.dataManagementDescription),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.file_upload_outlined),
            title: Text(l10n.exportData),
            subtitle: Text(l10n.exportDataDescription),
            enabled: !_busy,
            onTap: _export,
          ),
          ListTile(
            leading: const Icon(Icons.file_download_outlined),
            title: Text(l10n.importData),
            subtitle: Text(l10n.importDataDescription),
            enabled: !_busy,
            onTap: _import,
          ),
          const Divider(height: 40),
          ListTile(
            leading: Icon(
              Icons.delete_forever_outlined,
              color: Theme.of(context).colorScheme.error,
            ),
            title: Text(
              l10n.deleteAllData,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            subtitle: Text(l10n.deleteAllDataDescription),
            enabled: !_busy,
            onTap: _deleteAll,
          ),
          if (_busy)
            const Padding(
              padding: EdgeInsets.only(top: 20),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}
