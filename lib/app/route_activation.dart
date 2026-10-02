import 'package:flutter_riverpod/flutter_riverpod.dart';

class RouteActivation {
  const RouteActivation({required this.branchIndex, required this.sequence});

  final int branchIndex;
  final int sequence;
}

class RouteActivationNotifier extends Notifier<RouteActivation?> {
  @override
  RouteActivation? build() => null;

  void activate({required int branchIndex, required int sequence}) {
    state = RouteActivation(branchIndex: branchIndex, sequence: sequence);
  }
}

final routeActivationProvider =
    NotifierProvider<RouteActivationNotifier, RouteActivation?>(
      RouteActivationNotifier.new,
    );
