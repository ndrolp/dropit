import 'package:dropit/app/navigation/app_bottom_navigation.dart';
import 'package:dropit/app/router_destinations.dart';
import 'package:flutter/material.dart';

/// The main screens a horizontal swipe moves between, in navigation order.
/// The add slot opens a sheet, so it isn't one of them.
final _mainScreens = [
  for (var i = 0; i < destinations.length; i++)
    if (i != AppBottomNavigation.addIndex) i,
];

/// The main screen a swipe from [current] lands on, or null at either end
/// or when [current] isn't a main screen (a registration form).
int? swipeTarget(int current, {required bool forward}) {
  final position = _mainScreens.indexOf(current);
  if (position == -1) return null;
  final next = position + (forward ? 1 : -1);
  return next < 0 || next >= _mainScreens.length ? null : _mainScreens[next];
}

/// Hosts the shell's branch navigators: keeps every branch alive like an
/// indexed stack, switches main screens on a horizontal swipe and slides
/// between branches in the direction of travel.
class SwipeableBranches extends StatefulWidget {
  const SwipeableBranches({
    super.key,
    required this.currentIndex,
    required this.onSelect,
    required this.children,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;
  final List<Widget> children;

  @override
  State<SwipeableBranches> createState() => _SwipeableBranchesState();
}

class _SwipeableBranchesState extends State<SwipeableBranches>
    with SingleTickerProviderStateMixin {
  static const _minDistance = 80.0;
  static const _minVelocity = 400.0;

  late final _slide = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
    value: 1,
  );
  late final _curve = CurvedAnimation(
    parent: _slide,
    curve: Curves.easeOutCubic,
  );
  int? _leaving;
  bool _forward = true;
  double _dragged = 0;

  @override
  void didUpdateWidget(SwipeableBranches old) {
    super.didUpdateWidget(old);
    if (old.currentIndex != widget.currentIndex) {
      _leaving = old.currentIndex;
      _forward = widget.currentIndex > old.currentIndex;
      _slide.forward(from: 0).whenComplete(() {
        if (mounted) setState(() => _leaving = null);
      });
    }
  }

  @override
  void dispose() {
    _curve.dispose();
    _slide.dispose();
    super.dispose();
  }

  void _onDragEnd(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    final dragged = _dragged;
    _dragged = 0;
    // Swiping left (finger moving left) goes forward.
    final towards = velocity.abs() >= _minVelocity ? velocity : dragged;
    if (dragged.abs() < _minDistance && velocity.abs() < _minVelocity) return;
    final target = swipeTarget(widget.currentIndex, forward: towards < 0);
    if (target != null) widget.onSelect(target);
  }

  /// The same widget chain for every branch, visible or not, so a
  /// branch's state survives switching.
  Widget _branch(int index) {
    final isCurrent = index == widget.currentIndex;
    final isLeaving = index == _leaving;
    final shown = isCurrent || isLeaving;
    // The current branch slides in from the side it's travelling from; the
    // leaving one slides out the other way.
    final direction = _forward ? 1.0 : -1.0;
    final offset = !shown
        ? Tween(begin: Offset.zero, end: Offset.zero)
        : isCurrent
        ? Tween(begin: Offset(direction, 0), end: Offset.zero)
        : Tween(begin: Offset.zero, end: Offset(-direction, 0));
    return KeyedSubtree(
      key: ValueKey(index),
      child: IgnorePointer(
        ignoring: !isCurrent,
        child: SlideTransition(
          position: _curve.drive(offset),
          child: Offstage(
            offstage: !shown,
            child: TickerMode(enabled: shown, child: widget.children[index]),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragStart: (_) => _dragged = 0,
      onHorizontalDragUpdate: (details) => _dragged += details.delta.dx,
      onHorizontalDragEnd: _onDragEnd,
      child: ClipRect(
        child: Stack(
          fit: StackFit.expand,
          children: [
            for (var i = 0; i < widget.children.length; i++) _branch(i),
          ],
        ),
      ),
    );
  }
}
