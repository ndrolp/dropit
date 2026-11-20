import 'dart:async';

import 'package:dropit/app/app_startup.dart';
import 'package:dropit/app/router.dart';
import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/app/locale.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/core/services/home_widget_plugin_store.dart';
import 'package:dropit/core/services/home_widget_sync.dart';
import 'package:dropit/core/services/plan_notification_service.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/clock.dart';
import 'package:dropit/domain/live_providers.dart';
import 'package:dropit/features/craving/register_craving_page.dart';
import 'package:dropit/features/dashboard/dashboard_page.dart';
import 'package:dropit/features/statistic/records_page.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dropit/l10n/app_localizations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final deviceLocale = resolveDeviceLocale(
    WidgetsBinding.instance.platformDispatcher.locales,
  );
  runApp(
    ProviderScope(
      overrides: [localeProvider.overrideWith((ref) => deviceLocale)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {
  Timer? _midnight;
  StreamSubscription<Uri?>? _widgetLaunches;
  final _started = Completer<void>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Listen before anything else: a tap that reopens the app after Android
    // reclaimed it arrives while start-up is still running and would be lost.
    _widgetLaunches = HomeWidgetPluginStore.launches().listen(
      _onWidgetLaunch,
      onError: (Object error) =>
          debugPrint('Error reading a home-screen widget tap: $error'),
    );
    _initializeApp();
  }

  @override
  void dispose() {
    _midnight?.cancel();
    _widgetLaunches?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _resume();
  }

  /// Screens update on writes; after time away they also need a fresh "now"
  /// (e.g. "pending since"), so reload them once the day is open.
  Future<void> _resume() async {
    await _startDay();
    // Time has moved on, so the Next cigarette may have too.
    await ref.read(homeWidgetSyncProvider).sync(ref.read(databaseProvider));
    ref
      ..invalidate(dashboardDataProvider)
      ..invalidate(todaySnapshotProvider)
      ..invalidate(recordsDataProvider);
  }

  /// Opens the current day now and again at each local midnight while the
  /// app stays open.
  Future<void> _startDay() async {
    _midnight?.cancel();
    try {
      await ref.read(smokingTrackerProvider).startDay();
    } on Exception catch (error, stackTrace) {
      debugPrint('Error starting the day: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
    final now = ref.read(clockProvider)();
    final nextMidnight = DateTime(now.year, now.month, now.day + 1);
    _midnight = Timer(
      nextMidnight.difference(now) + const Duration(seconds: 1),
      _startDay,
    );
  }

  Future<void> _initializeApp() async {
    final database = ref.read(databaseProvider);
    // Each step runs even if an earlier one failed, so a widget tap that
    // launched the app is still handled, after the day was opened if it
    // could be.
    await runStartupSteps([
      StartupStep('settings', () async {
        final settings = await database.appSettingsDao.getSettings();
        final localeCode = settings?.localeCode;
        if (localeCode != null) {
          ref.read(localeProvider.notifier).state = Locale(localeCode);
        }
        final themeMode = ThemeMode.values
            .where((mode) => mode.name == settings?.themeMode)
            .firstOrNull;
        if (themeMode != null) {
          ref.read(themeProvider.notifier).state = themeMode;
        }
      }),
      StartupStep(
        'notifications',
        () => PlanNotificationService.instance.initializeAndRequestPermissions(
          database,
          tracker: ref.read(smokingTrackerProvider),
          onLogCraving: () => _openCraving(),
        ),
      ),
      StartupStep('start day', _startDay),
      StartupStep(
        'plan sync',
        () => ref.read(planSyncsProvider).sync(database),
      ),
    ]);
    _started.complete();
  }

  /// From the home-screen widget, [withPause] starts the Craving pause.
  void _openCraving({bool withPause = false}) => router.go(
    RegisterCravingPage.location(withPause: withPause, returnTo: Routes.plan),
  );

  /// Handled once start-up is done, so the day is open first.
  Future<void> _onWidgetLaunch(Uri? uri) async {
    await _started.future;
    try {
      await handleHomeWidgetLaunch(
        uri,
        tracker: ref.read(smokingTrackerProvider),
        openCraving: () => _openCraving(withPause: true),
      );
    } on Exception catch (error, stackTrace) {
      debugPrint('Error handling a home-screen widget tap: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      locale: ref.watch(localeProvider),
      supportedLocales: supportedLocales,
      localeListResolutionCallback: (deviceLocales, supportedLocales) =>
          resolveDeviceLocale(deviceLocales),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ref.watch(themeProvider),
      routerConfig: router,
    );
  }
}
