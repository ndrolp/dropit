import 'package:dropit/database/database.dart';
import 'package:dropit/domain/clock.dart';
import 'package:dropit/domain/progress_ledger.dart';
import 'package:dropit/domain/watch_database.dart';
import 'package:dropit/features/statistic/components/records_daily_chart.dart';
import 'package:dropit/features/statistic/components/records_achievements_card.dart';
import 'package:dropit/features/statistic/components/records_insight_card.dart';
import 'package:dropit/features/statistic/components/records_loading_view.dart';
import 'package:dropit/features/statistic/components/records_summary.dart';
import 'package:dropit/features/statistic/components/records_savings_chart.dart';
import 'package:dropit/features/statistic/components/weekly_review_card.dart';
import 'package:dropit/features/statistic/weekly_review.dart';
import 'package:dropit/features/statistic/records_analytics.dart';
import 'package:dropit/features/statistic/records_achievements.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dropit/l10n/app_localizations.dart';

/// Everything the Records screen shows, read at one instant.
typedef RecordsData = ({
  ProgressLedger ledger,
  RecordsAnalytics analytics,
  List<Achievement> achievements,
  SkippedCigaretteProgress skippedCigaretteProgress,
  WeeklyReview weeklyReview,
  String currencyCode,
});

/// Rebuilds the Records screen after every write.
final recordsDataProvider = StreamProvider<RecordsData>((ref) {
  final db = ref.watch(databaseProvider);
  return watchDatabase(db, () async {
    final ledger = await loadProgressLedger(db, ref.read(clockProvider)());
    final plannedCigarettes = await db.plannedCigaretteDao
        .getAllPlannedCigarettes();
    final smokingEvents = await db.smokingEventDao.getAllSmokingEvents();
    final achievements = buildRecordsAchievements(
      ledger: ledger,
      plannedCigarettes: plannedCigarettes,
      smokingEvents: smokingEvents,
      cravings: await db.cravingEventsDao.getAllCravingEvents(),
    );
    return (
      ledger: ledger,
      analytics: buildRecordsAnalytics(
        ledger: ledger,
        smokingEvents: smokingEvents,
      ),
      achievements: achievements,
      skippedCigaretteProgress: buildSkippedCigaretteProgress(
        plannedCigarettes,
      ),
      weeklyReview: buildWeeklyReview(
        ledger: ledger,
        smokingEvents: smokingEvents,
        achievements: achievements,
      ),
      currencyCode:
          (await db.userProfileDao.getLastUserProfile())?.currencyCode ?? 'EUR',
    );
  });
});

class RecordsPage extends ConsumerWidget {
  const RecordsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return switch (ref.watch(recordsDataProvider)) {
      AsyncValue(:final value?) => _content(context, ref, l10n, value),
      AsyncValue(:final error?) => _error(l10n, error),
      _ => const RecordsLoadingView(),
    };
  }

  Widget _error(AppLocalizations l10n, Object error) {
    debugPrint('Error loading records: $error');
    return Center(child: Text(l10n.recordsLoadError));
  }

  Widget _content(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    RecordsData data,
  ) {
    final analytics = data.analytics;
    return RefreshIndicator(
      onRefresh: () => ref.refresh(recordsDataProvider.future),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        children: [
          Text(
            l10n.yourRecords,
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 4),
          Text(
            l10n.recordsDescription,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          RecordsSummary(analytics: analytics),
          const SizedBox(height: 20),
          WeeklyReviewCard(review: data.weeklyReview),
          const SizedBox(height: 12),
          RecordsDailyChart(records: analytics.records),
          const SizedBox(height: 20),
          RecordsSavingsChart(
            records: analytics.records,
            pricePerCigarette: data.ledger.pricePerCigarette,
            currencyCode: data.currencyCode,
          ),
          const SizedBox(height: 20),
          RecordsInsightCard(analytics: analytics),
          const SizedBox(height: 20),
          RecordsAchievementsCard(
            achievements: data.achievements,
            skippedCigaretteProgress: data.skippedCigaretteProgress,
          ),
        ],
      ),
    );
  }
}
