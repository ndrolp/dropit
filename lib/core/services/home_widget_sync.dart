import 'package:dropit/app/locale.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

/// Port for the home-screen widget: shows the given texts on it.
/// Adapters: the home_widget one in the app, a fake in tests.
abstract interface class HomeWidgetStore {
  Future<void> show(Map<String, String> data);
}

/// Keeps the home-screen widget showing today's Next cigarette. Runs
/// wherever notifications resync, so it follows every Resolution, smoke and
/// plan change.
class HomeWidgetSync implements PlanNotifications {
  HomeWidgetSync(this._store, {this._clock = DateTime.now});

  final HomeWidgetStore _store;
  final DateTime Function() _clock;

  @override
  Future<void> sync(AppDatabase database) async {
    final settings = await database.appSettingsDao.getSettings();
    final l10n = await loadAppLocalizations(settings?.localeCode);
    // Outside the widget tree nothing has loaded the date symbols yet.
    await initializeDateFormatting(l10n.localeName);
    final today = await loadTodaySnapshot(database, _clock());
    final next = today.nextCigarette;
    final (headline, caption) = switch (today) {
      _ when next != null => (
        DateFormat.Hm(l10n.localeName).format(next.plannedTime),
        l10n.widgetLeftToday(today.scheduled.length),
      ),
      TodaySnapshot(plan: null) => (
        l10n.widgetNoPlan,
        l10n.widgetNoPlanCaption,
      ),
      TodaySnapshot(target: 0, planned: 0) => (
        l10n.widgetZeroTarget,
        l10n.widgetZeroTargetCaption,
      ),
      _ => (l10n.widgetDayDone, l10n.widgetDayDoneCaption),
    };
    await _store.show({
      'title': l10n.widgetNextCigarette,
      'headline': headline,
      'caption': caption,
      'smoked': l10n.widgetSmoked,
      'craving': l10n.widgetCraving,
    });
  }
}

/// What a tap on the home-screen widget asks for. Each button launches the
/// app with its [uri], so database work runs in the app's own isolate, as
/// notification actions do.
enum HomeWidgetAction {
  smoked('smoked'),
  craving('craving');

  const HomeWidgetAction(this.path);

  final String path;

  Uri get uri => Uri(scheme: 'dropit', host: 'widget', path: path);

  static HomeWidgetAction? fromUri(Uri? uri) {
    if (uri == null || uri.scheme != 'dropit' || uri.host != 'widget') {
      return null;
    }
    final path = uri.pathSegments.firstOrNull;
    return values.where((action) => action.path == path).firstOrNull;
  }
}

/// Handles the app being opened from the home-screen widget: Smoked goes
/// through [SmokingTracker.smokeNow], the shared quick-smoke rule; Craving
/// opens the Craving flow. Any other tap just opens the app.
Future<void> handleHomeWidgetLaunch(
  Uri? uri, {
  required SmokingTracker tracker,
  required void Function() openCraving,
}) async {
  switch (HomeWidgetAction.fromUri(uri)) {
    case HomeWidgetAction.smoked:
      await tracker.smokeNow();
    case HomeWidgetAction.craving:
      openCraving();
    case null:
      break;
  }
}
