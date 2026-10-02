import 'package:dropit/app/navigation/app_bottom_navigation.dart';
import 'package:dropit/app/route_activation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWithNavBar extends ConsumerStatefulWidget {
  const ScaffoldWithNavBar({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<ScaffoldWithNavBar> createState() => _ScaffoldWithNavBarState();
}

class _ScaffoldWithNavBarState extends ConsumerState<ScaffoldWithNavBar> {
  String? _lastLocation;
  int _activationSequence = 0;

  int _branchForLocation(String location) {
    final branchIndex = widget.navigationShell.currentIndex;
    return branchIndex;
  }

  void _activateCurrentRoute(String location) {
    if (_lastLocation == location) {
      return;
    }
    _lastLocation = location;
    final branchIndex = _branchForLocation(location);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      ref
          .read(routeActivationProvider.notifier)
          .activate(branchIndex: branchIndex, sequence: ++_activationSequence);
    });
  }

  @override
  Widget build(BuildContext context) {
    _activateCurrentRoute(GoRouterState.of(context).uri.path);

    return Scaffold(
      body: SafeArea(child: widget.navigationShell),
      bottomNavigationBar: AppBottomNavigation(
        navigationShell: widget.navigationShell,
      ),
    );
  }
}
