import 'dart:async';

import 'package:dropit/app/theme.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One stop of the first-run guided tour: the bottom-navigation destination
/// it points at, and what it says about it.
class GuidedTourStep {
  const GuidedTourStep({
    required this.destination,
    required this.icon,
    required this.tone,
    required this.title,
    required this.body,
  });

  /// Index of the bottom-navigation destination this step highlights.
  final int destination;
  final IconData icon;
  final StatusTone Function(Pastels pastels) tone;
  final String Function(AppLocalizations l10n) title;
  final String Function(AppLocalizations l10n) body;
}

final guidedTourSteps = <GuidedTourStep>[
  GuidedTourStep(
    destination: 0,
    icon: Icons.home_outlined,
    tone: (p) => p.mint,
    title: (l10n) => l10n.tourTodayTitle,
    body: (l10n) => l10n.tourTodayBody,
  ),
  GuidedTourStep(
    destination: 1,
    icon: Icons.calendar_month_outlined,
    tone: (p) => p.lavender,
    title: (l10n) => l10n.tourPlanTitle,
    body: (l10n) => l10n.tourPlanBody,
  ),
  GuidedTourStep(
    destination: 2,
    icon: Icons.add_rounded,
    tone: (p) => p.peach,
    title: (l10n) => l10n.tourAddTitle,
    body: (l10n) => l10n.tourAddBody,
  ),
  GuidedTourStep(
    destination: 3,
    icon: Icons.bar_chart_rounded,
    tone: (p) => p.sky,
    title: (l10n) => l10n.tourRecordsTitle,
    body: (l10n) => l10n.tourRecordsBody,
  ),
  GuidedTourStep(
    destination: 4,
    icon: Icons.tune_rounded,
    tone: (p) => p.butter,
    title: (l10n) => l10n.tourMoreTitle,
    body: (l10n) => l10n.tourMoreBody,
  ),
];

/// The guided tour's current step index, or null when it isn't showing.
final guidedTourProvider = NotifierProvider<GuidedTourController, int?>(
  GuidedTourController.new,
);

class GuidedTourController extends Notifier<int?> {
  @override
  int? build() => null;

  /// Shows the tour once: on first landing in the app, until the user
  /// finishes or skips it.
  Future<void> startIfUnseen() async {
    final seen = await ref
        .read(databaseProvider)
        .appSettingsDao
        .isGuidedTourSeen();
    if (!seen && state == null) state = 0;
  }

  void start() => state = 0;

  /// Moves to the next step; past the last one the tour is finished.
  void next() {
    final current = state;
    if (current == null) return;
    if (current >= guidedTourSteps.length - 1) {
      unawaited(finish());
      return;
    }
    state = current + 1;
  }

  void back() {
    final current = state;
    if (current == null || current == 0) return;
    state = current - 1;
  }

  /// Closes the tour (finished or skipped) and remembers it was seen.
  Future<void> finish() async {
    state = null;
    await ref.read(databaseProvider).appSettingsDao.saveGuidedTourSeen(true);
  }
}
