import 'package:flutter/foundation.dart';

/// One step of opening the app, named for the log when it fails.
class StartupStep {
  const StartupStep(this.name, this.run);

  final String name;
  final Future<void> Function() run;
}

/// Runs [steps] in order. A step that throws is logged and the later ones
/// still run, so e.g. failed notification setup never drops the
/// home-screen widget tap that launched the app.
Future<void> runStartupSteps(List<StartupStep> steps) async {
  for (final step in steps) {
    try {
      await step.run();
    } on Object catch (error, stackTrace) {
      debugPrint('Error during start-up (${step.name}): $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
