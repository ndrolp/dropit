import 'package:dropit/app/route_activation.dart';
import 'package:dropit/database/database.dart';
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

class RecordsPage extends ConsumerStatefulWidget {
  const RecordsPage({super.key});

  @override
  ConsumerState<RecordsPage> createState() => _RecordsPageState();
}

class _RecordsPageState extends ConsumerState<RecordsPage> {
  RecordsAnalytics? _analytics;
  List<Achievement> _achievements = [];
  SkippedCigaretteProgress? _skippedCigaretteProgress;
  WeeklyReview? _weeklyReview;
  double _pricePerCigarette = 0;
  String _currencyCode = 'EUR';
  bool _loading = true;
  bool _loadingRecords = false;

  @override
  void initState() {
    super.initState();
    ref.listenManual(routeActivationProvider, (_, activation) {
      if (activation?.branchIndex == 3) {
        _loadRecords();
      }
    });
    _loadRecords();
  }

  Future<void> _loadRecords() async {
    if (_loadingRecords) {
      return;
    }
    _loadingRecords = true;
    final database = ref.read(databaseProvider);
    try {
      final plans = await database.dailyPlanDao.getAllDailyPlans();
      final plannedCigarettes = await database.plannedCigaretteDao
          .getAllPlannedCigarettes();
      final smokingEvents = await database.smokingEventDao
          .getAllSmokingEvents();
      final cravings = await database.cravingEventsDao.getAllCravingEvents();
      final analytics = buildRecordsAnalytics(
        now: DateTime.now(),
        plans: plans,
        plannedCigarettes: plannedCigarettes,
        smokingEvents: smokingEvents,
      );
      final profile = await database.userProfileDao.getLastUserProfile();
      final achievements = buildRecordsAchievements(
        now: DateTime.now(),
        plans: plans,
        plannedCigarettes: plannedCigarettes,
        smokingEvents: smokingEvents,
        cravings: cravings,
      );
      final skippedCigaretteProgress = buildSkippedCigaretteProgress(
        plannedCigarettes,
      );
      final weeklyReview = buildWeeklyReview(
        analytics: analytics,
        baselineCigarettesPerDay: profile?.cigarettesPerDay ?? 0,
        smokingEvents: smokingEvents,
        achievements: achievements,
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _analytics = analytics;
        _achievements = achievements;
        _skippedCigaretteProgress = skippedCigaretteProgress;
        _weeklyReview = weeklyReview;
        _pricePerCigarette = profile == null || profile.cigarettesPerPack == 0
            ? 0
            : profile.pricePerPack / profile.cigarettesPerPack;
        _currencyCode = profile?.currencyCode ?? 'EUR';
        _loading = false;
      });
    } on Exception catch (error, stackTrace) {
      debugPrint('Error loading records: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    } finally {
      _loadingRecords = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final analytics = _analytics;
    if (_loading) {
      return const RecordsLoadingView();
    }
    if (analytics == null) {
      return Center(child: Text(l10n.recordsLoadError));
    }

    return RefreshIndicator(
      onRefresh: _loadRecords,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        children: [
          Text(
            l10n.yourRecords,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.recordsDescription,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          RecordsSummary(analytics: analytics),
          const SizedBox(height: 20),
          if (_weeklyReview != null) ...[
            WeeklyReviewCard(review: _weeklyReview!),
            const SizedBox(height: 20),
          ],
          RecordsDailyChart(records: analytics.records),
          const SizedBox(height: 20),
          RecordsSavingsChart(
            records: analytics.records,
            pricePerCigarette: _pricePerCigarette,
            currencyCode: _currencyCode,
          ),
          const SizedBox(height: 20),
          RecordsInsightCard(analytics: analytics),
          const SizedBox(height: 20),
          RecordsAchievementsCard(
            achievements: _achievements,
            skippedCigaretteProgress: _skippedCigaretteProgress!,
          ),
        ],
      ),
    );
  }
}
