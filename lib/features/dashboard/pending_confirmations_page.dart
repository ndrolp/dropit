import 'package:dropit/core/components/page_loading_placeholder.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PendingConfirmationsPage extends ConsumerStatefulWidget {
  const PendingConfirmationsPage({super.key});

  @override
  ConsumerState<PendingConfirmationsPage> createState() =>
      _PendingConfirmationsPageState();
}

class _PendingConfirmationsPageState
    extends ConsumerState<PendingConfirmationsPage> {
  List<PlannedCigaretteData> _cigarettes = [];
  bool _loading = true;
  bool _resolving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final cigarettes = await ref
        .read(databaseProvider)
        .plannedCigaretteDao
        .getPendingConfirmations();
    if (!mounted) {
      return;
    }
    setState(() {
      _cigarettes = cigarettes;
      _loading = false;
    });
  }

  Future<void> _resolve(
    Iterable<PlannedCigaretteData> cigarettes,
    CigaretteStatus status,
  ) async {
    if (_resolving) {
      return;
    }
    setState(() => _resolving = true);
    try {
      await ref
          .read(smokingTrackerProvider)
          .resolveAll(
            cigarettes.map((cigarette) => cigarette.id),
            status == CigaretteStatus.smoked ? const Smoked() : const Skipped(),
          );
      await _load();
    } on Exception catch (error, stackTrace) {
      debugPrint('Error resolving pending cigarette confirmations: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.reviewSaveError),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _resolving = false);
      }
    }
  }

  Future<void> _confirmBulk(CigaretteStatus status) async {
    final l10n = AppLocalizations.of(context)!;
    final action = status == CigaretteStatus.smoked
        ? l10n.cigaretteSmoked
        : l10n.cigaretteSkipped;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.confirmAll),
        content: Text(l10n.bulkConfirm(_cigarettes.length, action)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _resolve(_cigarettes, status);
    }
  }

  String _formatDateTime(DateTime value) {
    final day = value.day.toString().padLeft(2, '0');
    final month = value.month.toString().padLeft(2, '0');
    final hour = value.hour.toString().padLeft(2, '0');
    final minute = value.minute.toString().padLeft(2, '0');
    return '$day/$month · $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_loading) {
      return const Scaffold(body: PageLoadingPlaceholder());
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reviewPastDays)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.history_toggle_off_outlined,
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.completeHistory,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.completeHistoryDescription,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (_cigarettes.isEmpty) ...[
            const SizedBox(height: 48),
            Center(child: Text(l10n.noneToReview)),
          ] else ...[
            const SizedBox(height: 24),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: _resolving
                      ? null
                      : () => _confirmBulk(CigaretteStatus.smoked),
                  icon: const Icon(Icons.smoking_rooms_outlined, size: 18),
                  label: Text(l10n.markAllSmoked),
                ),
                OutlinedButton.icon(
                  onPressed: _resolving
                      ? null
                      : () => _confirmBulk(CigaretteStatus.skipped),
                  icon: const Icon(Icons.check_outlined, size: 18),
                  label: Text(l10n.markAllSkipped),
                ),
              ],
            ),
            const SizedBox(height: 20),
            for (final cigarette in _cigarettes)
              _ConfirmationItem(
                cigarette: cigarette,
                formatDateTime: _formatDateTime,
                resolving: _resolving,
                onSmoked: () => _resolve([cigarette], CigaretteStatus.smoked),
                onMissed: () => _resolve([cigarette], CigaretteStatus.skipped),
              ),
          ],
        ],
      ),
    );
  }
}

class _ConfirmationItem extends StatelessWidget {
  const _ConfirmationItem({
    required this.cigarette,
    required this.formatDateTime,
    required this.resolving,
    required this.onSmoked,
    required this.onMissed,
  });

  final PlannedCigaretteData cigarette;
  final String Function(DateTime) formatDateTime;
  final bool resolving;
  final VoidCallback onSmoked;
  final VoidCallback onMissed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              formatDateTime(cigarette.plannedTime),
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                TextButton(
                  onPressed: resolving ? null : onSmoked,
                  child: Text(l10n.smokedIt),
                ),
                FilledButton(
                  onPressed: resolving ? null : onMissed,
                  child: Text(l10n.didNotSmoke),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
