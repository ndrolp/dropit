import 'package:dropit/app/router_destinations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({required this.navigationShell, Key? key})
    : super(key: key ?? const ValueKey<String>("LayoutScaffold"));

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(child: navigationShell),
      bottomNavigationBar: NavigationBar(
        height: 72,
        elevation: 8,
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black26,

        selectedIndex: navigationShell.currentIndex,

        onDestinationSelected: navigationShell.goBranch,

        indicatorColor: colorScheme.primary.withValues(alpha: 0.12),

        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,

        destinations: List.generate(destinations.length, (index) {
          final destination = destinations[index];

          // Special "+" button
          if (index == 2) {
            return NavigationDestination(
              label: "",
              icon: Transform.translate(
                offset: const Offset(0, -10),
                child: Material(
                  color: colorScheme.primary,
                  shape: const CircleBorder(),
                  elevation: 4,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => navigationShell.goBranch(index),
                    child: const SizedBox(
                      width: 56,
                      height: 56,
                      child: Icon(Icons.add, color: Colors.white, size: 30),
                    ),
                  ),
                ),
              ),
              selectedIcon: Transform.translate(
                offset: const Offset(0, -10),
                child: Material(
                  color: colorScheme.primary,
                  shape: const CircleBorder(),
                  elevation: 4,
                  child: const SizedBox(
                    width: 56,
                    height: 56,
                    child: Icon(Icons.add, color: Colors.white, size: 30),
                  ),
                ),
              ),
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
      ),
    );
  }
}
