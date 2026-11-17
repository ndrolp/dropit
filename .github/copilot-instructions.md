# DropIt Copilot Instructions

## Commands

Run these from the repository root:

```sh
flutter pub get
flutter analyze
flutter test
```

Run the current widget test file alone with:

```sh
flutter test test/widget_test.dart
```

The app uses Drift code generation. After changing table, DAO, or database declarations, regenerate generated sources with:

```sh
dart run build_runner build --delete-conflicting-outputs
```

`lib/database/database.g.dart` and `lib/database/daos/*_dao.g.dart` are generated outputs; modify their source declarations instead.

## Architecture

- `lib/main.dart` creates the Riverpod `ProviderScope` and configures `MaterialApp.router`. App-wide theme selection comes from `themeProvider` in `lib/app/theme.dart`, while `databaseProvider` in `lib/database/database.dart` provides the shared Drift database.
- `lib/app/router.dart` owns the `GoRouter`. After onboarding, the app runs within a `StatefulShellRoute.indexedStack` whose five state-preserving branches are dashboard, plan, register, records, and more. Define route paths in `lib/app/router_destinations.dart`.
- `lib/app/scaffold_with_nav_bar.dart` hosts the shell and `lib/app/navigation/app_bottom_navigation.dart` renders it. The middle destination (`AppBottomNavigation.addIndex`, currently index 2) opens the add-action sheet rather than selecting a branch; keep destination ordering, shell-branch ordering, and this index aligned.
- Product work is grouped under `lib/features/`. Pages compose feature-local `components/`, while cross-feature controls live in `lib/core/components/`. Reuse `lib/app/theme.dart` (`AppColors`, `lightTheme`, and `darkTheme`) and the shared SVG/text/date/time controls instead of recreating visual primitives.
- Persistence flows directly from consumer widgets through `ref.read(databaseProvider)` to Drift DAOs. Most screen state is maintained with local state and explicit refresh methods rather than feature-level Riverpod notifiers or database streams.
- Tables are declared in `lib/database/tables/`, DAOs in `lib/database/daos/`, and all tables/DAOs are registered in `AppDatabase` in `lib/database/database.dart`. Keep these three surfaces in sync whenever adding or changing persisted data.
- Smoking records are persisted independently in `SmokingEvent`. The plan page merges today’s `planned == false` events with planned-cigarette rows through `buildPlanTimelineEntries`, so preserve the chronological timeline and visually distinct treatment for unplanned cigarettes.
- A planned smoking log must select a pending cigarette from today’s plan. `RegisterCigarettePage` defaults to the nearest pending time, records the `SmokingEvent`, and updates the selected `PlanedCigarrete` to `smoked` in one database transaction; planned logs must not count as extras.
- At app startup and before a plan is read, planned-cigarette rows from days before today that are still `planed` are changed to `pendingConfirmation`. Preserve this status transition: never overwrite rows already marked `smoked`, `missed`, or `pendingConfirmation`, and do not change earlier cigarettes from today. Unconfirmed rows must not count as omissions, savings, or adherence until the user validates them.
- The Add action sheet opens cigarette and craving registration as nested `/register/...` routes. `RegisterCravingPage` persists timestamp, 1–10 intensity, trigger, and resolution state through `CravingEventsDao`; these events feed later adaptive plan generation.
- The More menu opens editable profile/goal pages, local reminder/notification preferences, and informational security/help/about pages. Local preferences are stored in `AppSettings` through `AppSettingsDao`; schema version 2 creates this table for existing databases. `PlanNotificationService` requests notification/exact-alarm permissions at startup and syncs future pending planned cigarettes after plan creation or resolution; an explicit notification opt-out cancels all scheduled plan reminders.
- `RecordsPage` presents a seven-day dashboard from `RecordsAnalytics`: daily plan targets versus actual smoking, adherence, unplanned totals, and trigger/best-day insights. Count actual smoking as planned-cigarette rows marked `smoked` plus only `SmokingEvent.planned == false`; planned event logs are audit records and must not be double-counted.
- `DashboardPage` initializes today’s plan when absent and shows daily progress plus confirmed cumulative savings. Its `DashboardMetrics` gives five minutes and one cigarette’s profile-derived price only for all-time net skips (all `missed - all unplanned`, never negative); do not count pending plan entries as savings.
- `DashboardInsights` feeds the dashboard’s next pending plan item, most frequent unplanned trigger, total unplanned events, and target-date countdown. It considers only unplanned `SmokingEvent` rows for behavior patterns and retains the scheduling advice stored on the pending planned-cigarette row.
- Onboarding writes user, meal, and Fagerstrom data, and treats an existing persisted Fagerstrom result as completion. It renders `OnboardingLoadingView` while checking that state, then redirects completed users to the dashboard or shows onboarding. `PlanManager` and `current_smokes.dart` in `lib/core/models/` hold cross-feature plan and smoking-summary calculations; supply them the related DAOs/data rather than duplicating their logic in a page. `AdaptivePlanScheduler` is the pure plan-generation rule set: preserve its 30-minute meal buffer, the Smoking window (Planned cigarettes only between the user's first and last cigarette time, on the same calendar day; see `docs/adr/0003-smoking-window-within-one-calendar-day.md`), and actionable per-cigarette Advice when changing scheduling behavior.

## Repository Conventions

- The existing persistence vocabulary includes legacy spellings such as `PlanedCigarrete` and `CigarreteStatus`. Preserve these names when working with the current schema, DAOs, models, and call sites unless doing a coordinated migration.
- Add new assets under `assets/svg/`; that directory is registered wholesale in `pubspec.yaml`, and SVGs are rendered through the shared `AppSvg` component.
- `analysis_options.yaml` uses `flutter_lints` and excludes generated/platform build directories from analysis. Run `flutter analyze` for the lint/type-check command.
