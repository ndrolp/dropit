import 'package:dropit/core/components/tone_badge.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:dropit/features/craving/craving_pause_page.dart';
import 'package:dropit/features/smoking/register_cigarette_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:dropit/l10n/app_localizations.dart';

class RegisterCravingPage extends ConsumerStatefulWidget {
  const RegisterCravingPage({super.key, this.startWithPause = false});

  /// Reads a route written by [location]; unknown values are ignored.
  factory RegisterCravingPage.fromUri(Uri uri) =>
      RegisterCravingPage(startWithPause: uri.queryParameters['pause'] == '1');

  /// Where to record a Craving, going straight into the Craving pause when
  /// [withPause], and back to [returnTo] afterwards.
  static String location({bool withPause = false, String? returnTo}) {
    final params = {'returnTo': ?returnTo, if (withPause) 'pause': '1'};
    return Uri(
      path: Routes.nestedRegisterCraving,
      queryParameters: params.isEmpty ? null : params,
    ).toString();
  }

  /// Goes straight into the Craving pause (the home-screen widget's Craving
  /// button).
  final bool startWithPause;

  @override
  ConsumerState<RegisterCravingPage> createState() =>
      _RegisterCravingPageState();
}

class _RegisterCravingPageState extends ConsumerState<RegisterCravingPage> {
  DateTime _selectedDateTime = DateTime.now();
  double _intensity = 5;
  Trigger? _selectedTrigger;
  bool _resisted = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.startWithPause) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _startPause();
      });
    }
  }

  String get _returnRoute {
    final route = GoRouterState.of(context).uri.queryParameters['returnTo'];
    if (route == Routes.plan ||
        route == Routes.records ||
        route == Routes.more ||
        route == Routes.dashboard) {
      return route!;
    }
    return Routes.dashboard;
  }

  void _leaveRegistration() {
    context.go(_returnRoute);
  }

  Future<void> _selectDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (date == null || !mounted) {
      return;
    }

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
    );
    if (time == null || !mounted) {
      return;
    }

    setState(() {
      _selectedDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _startPause() async {
    final resisted = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => const CravingPausePage()));
    if (resisted == null || !mounted) {
      return;
    }
    setState(() {
      _resisted = resisted;
    });
    await _save(offerCigarette: !resisted);
  }

  /// After a Craving that was not Resisted: one tap records the Smoking
  /// event, prefilled with the Craving's time and Trigger.
  Future<void> _offerToRecordCigarette() async {
    final l10n = AppLocalizations.of(context)!;
    final record = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.cravingNotResistedTitle,
                style: Theme.of(sheetContext).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(l10n.cravingNotResistedDescription),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: FilledButton.icon(
                  onPressed: () => Navigator.pop(sheetContext, true),
                  icon: const Icon(Icons.smoking_rooms_outlined),
                  label: Text(l10n.recordCigaretteNow),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Navigator.pop(sheetContext, false),
                  child: Text(l10n.notNow),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (!mounted) {
      return;
    }
    if (record == true) {
      context.go(
        RegisterCigarettePage.location(
          at: _selectedDateTime,
          trigger: _selectedTrigger,
          returnTo: _returnRoute,
        ),
      );
    } else {
      _leaveRegistration();
    }
  }

  /// Records the Craving; with [offerCigarette], then offers to record the
  /// Smoking event (the user just answered that it was not Resisted).
  Future<void> _save({bool offerCigarette = false}) async {
    if (_saving) {
      return;
    }
    if (_selectedDateTime.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.futureCravingError),
        ),
      );
      return;
    }

    setState(() {
      _saving = true;
    });

    var saved = false;
    try {
      await ref
          .read(smokingTrackerProvider)
          .recordCraving(
            at: _selectedDateTime,
            intensity: _intensity.round(),
            trigger: _selectedTrigger,
            resisted: _resisted,
          );

      saved = true;
    } on Exception catch (error, stackTrace) {
      debugPrint('Error saving craving event: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.saveCravingError),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }

    if (!saved || !mounted) {
      return;
    }
    if (offerCigarette) {
      await _offerToRecordCigarette();
    } else {
      _leaveRegistration();
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final today = DateTime.now();
    final isToday =
        dateTime.year == today.year &&
        dateTime.month == today.month &&
        dateTime.day == today.day;
    final material = MaterialLocalizations.of(context);
    final time = material.formatTimeOfDay(TimeOfDay.fromDateTime(dateTime));
    return isToday
        ? AppLocalizations.of(context)!.todayAt(time)
        : '${material.formatMediumDate(dateTime)} · $time';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _leaveRegistration();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.registerCraving), centerTitle: true),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ToneBadge(
                  icon: Icons.local_fire_department_outlined,
                  tone: Pastels.of(context).lavender,
                  size: 52,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.registerCraving,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.registerCravingDescription,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.whenDidYouFeelIt,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                _SettingsTile(
                  icon: Icons.schedule_rounded,
                  title: _formatDateTime(_selectedDateTime),
                  subtitle: l10n.tapToChange,
                  onTap: _selectDateTime,
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.intensity(_intensity.round()),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Slider(
                  value: _intensity,
                  min: 1,
                  max: 10,
                  divisions: 9,
                  label: _intensity.round().toString(),
                  onChanged: (value) {
                    setState(() {
                      _intensity = value;
                    });
                  },
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.whatTriggeredIt,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<Trigger>(
                  initialValue: _selectedTrigger,
                  isExpanded: true,
                  decoration: InputDecoration(
                    hintText: l10n.selectTrigger,
                    prefixIcon: const Icon(
                      Icons.local_fire_department_outlined,
                    ),
                  ),
                  items: Trigger.forCravings
                      .map(
                        (trigger) => DropdownMenuItem(
                          value: trigger,
                          child: Text(trigger.label(l10n)),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedTrigger = value;
                    });
                  },
                ),
                const SizedBox(height: 28),
                _PauseTile(
                  title: l10n.cravingPause,
                  subtitle: l10n.cravingPauseDescription,
                  onTap: _saving ? null : _startPause,
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.resistedCraving),
                  subtitle: Text(l10n.resistedCravingDescription),
                  value: _resisted,
                  onChanged: (value) {
                    setState(() {
                      _resisted = value;
                    });
                  },
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: FilledButton.icon(
                    onPressed: _saving ? null : _save,
                    icon: _saving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check_rounded),
                    label: Text(
                      _saving ? l10n.saving : l10n.saveCraving,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              ToneBadge(icon: icon, tone: Pastels.of(context).mint, size: 42),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}

/// The entry to a Craving pause: a soft sky-toned card.
class _PauseTile extends StatelessWidget {
  const _PauseTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tone = Pastels.of(context).sky;

    return Material(
      color: tone.fill,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: tone.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              ToneBadge(
                icon: Icons.self_improvement_rounded,
                tone: tone,
                size: 42,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: tone.ink,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: tone.ink),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: tone.ink),
            ],
          ),
        ),
      ),
    );
  }
}
