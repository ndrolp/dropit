import 'package:dropit/app/navigation/app_bottom_navigation.dart';
import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/features/tour/guided_tour.dart';
import 'package:dropit/features/tour/guided_tour_overlay.dart';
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
  final _stackKey = GlobalKey();
  final _navigationKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    // First landing in the app (after onboarding, or after an update).
    Future.microtask(
      () => ref.read(guidedTourProvider.notifier).startIfUnseen(),
    );
  }

  /// The highlighted destination's slot in the bottom navigation, in the
  /// stack's coordinates; null until both are laid out.
  Rect? _destinationRect(int destination) {
    final stack = _stackKey.currentContext?.findRenderObject() as RenderBox?;
    final bar = _navigationKey.currentContext?.findRenderObject() as RenderBox?;
    if (stack == null || bar == null || !bar.hasSize) return null;
    final origin = bar.localToGlobal(Offset.zero, ancestor: stack);
    final slot = bar.size.width / destinations.length;
    // The bar's height includes the system inset below the destinations.
    final height = bar.size.height.clamp(0, 80).toDouble();
    // The add button is raised above the bar.
    final raise = destination == AppBottomNavigation.addIndex ? 20.0 : 0.0;
    return Rect.fromLTWH(
      origin.dx + slot * destination,
      origin.dy - raise,
      slot,
      height + raise,
    ).deflate(4);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int?>(guidedTourProvider, (_, step) {
      if (step == null) return;
      final destination = guidedTourSteps[step].destination;
      // The add button opens a sheet rather than a screen.
      if (destination != AppBottomNavigation.addIndex) {
        widget.navigationShell.goBranch(destination);
      }
    });
    final step = ref.watch(guidedTourProvider);
    final tour = ref.read(guidedTourProvider.notifier);

    return Stack(
      key: _stackKey,
      children: [
        Scaffold(
          body: SafeArea(child: widget.navigationShell),
          bottomNavigationBar: KeyedSubtree(
            key: _navigationKey,
            child: AppBottomNavigation(navigationShell: widget.navigationShell),
          ),
        ),
        if (step != null)
          Positioned.fill(
            child: _TourLayer(
              step: step,
              target: () => _destinationRect(guidedTourSteps[step].destination),
              onNext: tour.next,
              onBack: tour.back,
              onFinish: tour.finish,
            ),
          ),
      ],
    );
  }
}

/// Measures the spotlight after the frame lays out, so the overlay can
/// point at the real navigation destination.
class _TourLayer extends StatefulWidget {
  const _TourLayer({
    required this.step,
    required this.target,
    required this.onNext,
    required this.onBack,
    required this.onFinish,
  });

  final int step;
  final Rect? Function() target;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onFinish;

  @override
  State<_TourLayer> createState() => _TourLayerState();
}

class _TourLayerState extends State<_TourLayer> {
  Rect? _target;

  @override
  void initState() {
    super.initState();
    _measure();
  }

  @override
  void didUpdateWidget(_TourLayer old) {
    super.didUpdateWidget(old);
    if (old.step != widget.step) _measure();
  }

  void _measure() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final target = widget.target();
      if (target != _target) setState(() => _target = target);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GuidedTourOverlay(
      step: widget.step,
      target: _target,
      onNext: widget.onNext,
      onBack: widget.onBack,
      onFinish: widget.onFinish,
    );
  }
}
