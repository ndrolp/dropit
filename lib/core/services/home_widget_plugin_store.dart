import 'dart:io';

import 'package:dropit/core/services/home_widget_sync.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:home_widget/home_widget.dart';

/// The home_widget adapter: saves the texts where the Android widget
/// (android/.../NextCigaretteWidgetProvider.kt) reads them and redraws it.
/// Does nothing on other platforms.
class HomeWidgetPluginStore implements HomeWidgetStore {
  const HomeWidgetPluginStore();

  static const _provider = 'dropit.ndrolp.tech.NextCigaretteWidgetProvider';

  @override
  Future<void> show(Map<String, String> data) async {
    if (!Platform.isAndroid) return;
    try {
      for (final MapEntry(:key, :value) in data.entries) {
        await HomeWidget.saveWidgetData<String>(key, value);
      }
      await HomeWidget.updateWidget(qualifiedAndroidName: _provider);
    } on PlatformException catch (error) {
      // A stale widget must never fail the write that triggered the refresh.
      debugPrint('Home-screen widget not updated: $error');
    }
  }

  /// The widget taps that open the app: the one it was started with, if
  /// any, then each later tap while it runs. See [handleHomeWidgetLaunch].
  static Stream<Uri?> launches() async* {
    if (!Platform.isAndroid) return;
    yield await HomeWidget.initiallyLaunchedFromHomeWidget();
    yield* HomeWidget.widgetClicked;
  }
}
