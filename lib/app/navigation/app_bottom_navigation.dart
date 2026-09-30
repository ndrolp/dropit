import 'package:dropit/app/navigation/add_action_sheet.dart';
import 'package:dropit/app/navigation/add_navigation_button.dart';
import 'package:dropit/app/router_destinations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  static const int addIndex = 2;

  void _onDestinationSelected(BuildContext context, int index) {
    if (index == addIndex) {
      showAddActionSheet(context, navigationShell);
      return;
    }

    navigationShell.goBranch(index);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return NavigationBar(
      height: 72,
      elevation: 8,
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black26,

      selectedIndex: navigationShell.currentIndex,

      onDestinationSelected: (index) {
        _onDestinationSelected(context, index);
      },

      indicatorColor: colorScheme.primary.withValues(alpha: 0.12),

      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,

      destinations: List.generate(destinations.length, (index) {
        final destination = destinations[index];

        if (index == addIndex) {
          return const NavigationDestination(
            label: '',
            icon: AddNavigationButton(),
            selectedIcon: AddNavigationButton(),
          );
        }

        return NavigationDestination(
          icon: Icon(destination.icon, size: 24),
          selectedIcon: Icon(
            destination.icon,
            size: 24,
            color: colorScheme.primary,
          ),
          label: destination.label,
        );
      }),
    );
  }
}
