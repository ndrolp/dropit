import 'package:dropit/app/navigation/swipeable_branches.dart';
import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/app/scaffold_with_nav_bar.dart';
import 'package:dropit/features/dashboard/dashboard_page.dart';
import 'package:dropit/features/dashboard/pending_confirmations_page.dart';
import 'package:dropit/features/craving/register_craving_page.dart';
import 'package:dropit/features/more/more_page.dart';
import 'package:dropit/features/onboarding/onboarding_page.dart';
import 'package:dropit/features/plan/plan_page.dart';
import 'package:dropit/features/smoking/register_cigarette_page.dart';
import 'package:dropit/features/smoking/register_page.dart';
import 'package:dropit/features/statistic/records_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: Routes.onboarding,
  routes: [
    GoRoute(
      path: Routes.onboarding,
      builder: (context, state) => const OnboardingPage(),
    ),
    StatefulShellRoute(
      builder: (context, state, navigationShell) {
        return ScaffoldWithNavBar(navigationShell: navigationShell);
      },
      navigatorContainerBuilder: (context, navigationShell, children) =>
          SwipeableBranches(
            currentIndex: navigationShell.currentIndex,
            onSelect: navigationShell.goBranch,
            children: children,
          ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.dashboard,
              builder: (context, state) => const DashboardPage(),
              routes: [
                GoRoute(
                  path: Routes.pendingConfirmations,
                  builder: (context, state) => const PendingConfirmationsPage(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.plan,
              builder: (context, state) => const PlanPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.register,
              builder: (context, state) => const RegisterPage(),
              routes: [
                GoRoute(
                  path: Routes.registerCigarette,
                  builder: (context, state) =>
                      RegisterCigarettePage.fromUri(state.uri),
                ),
                GoRoute(
                  path: Routes.registerCraving,
                  builder: (context, state) => RegisterCravingPage(
                    startWithPause: state.uri.queryParameters['pause'] == '1',
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.records,
              builder: (context, state) => const RecordsPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.more,
              builder: (context, state) => const MorePage(),
            ),
          ],
        ),
      ],
    ),
  ],
);
