import 'package:dropit/core/components/tone_badge.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:dropit/domain/clock.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:dropit/l10n/app_localizations.dart';

class RegisterCigarettePage extends ConsumerStatefulWidget {
  const RegisterCigarettePage({super.key, this.at, this.trigger});

  /// Reads a prefill written by [location] (e.g. from a Craving that was
  /// not Resisted); unknown or malformed values are ignored.
  factory RegisterCigarettePage.fromUri(Uri uri) {
    final params = uri.queryParameters;
    return RegisterCigarettePage(
      at: DateTime.tryParse(params['at'] ?? ''),
      trigger: Trigger.fromKey(params['trigger'] ?? ''),
    );
  }

  /// Where to record a Smoking event prefilled with [at] and [trigger].
  static String location({
    required DateTime at,
    Trigger? trigger,
    String? returnTo,
  }) => Uri(
    path: Routes.nestedRegisterCigarette,
    queryParameters: {
      'at': at.toIso8601String(),
      'trigger': ?trigger?.key,
      'returnTo': ?returnTo,
    },
  ).toString();

  /// When the cigarette was smoked; now when null.
  final DateTime? at;
  final Trigger? trigger;

  @override
  ConsumerState<RegisterCigarettePage> createState() =>
      _RegisterCigarettePageState();
}

class _RegisterCigarettePageState extends ConsumerState<RegisterCigarettePage> {
  late DateTime _selectedDateTime = widget.at ?? DateTime.now();
  bool _planned = true;
  bool _saving = false;
  bool _loadingPlannedCigarettes = true;
  late Trigger? _selectedTrigger = widget.trigger;
  List<PlannedCigaretteData> _pendingCigarettes = [];
  PlannedCigaretteData? _selectedPlannedCigarette;

  final TextEditingController _notesController = TextEditingController();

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

  @override
  void initState() {
    super.initState();
    _loadPendingCigarettes();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
    );

    if (time == null || !mounted) return;

    final selectedDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    setState(() {
      _selectedDateTime = selectedDateTime;
    });
    await _loadPendingCigarettes(selectedDateTime);
  }

  bool _isToday(DateTime dateTime) {
    final today = DateTime.now();
    return dateTime.year == today.year &&
        dateTime.month == today.month &&
        dateTime.day == today.day;
  }

  Future<void> _loadPendingCigarettes([DateTime? selectedTime]) async {
    final selectionTime = selectedTime ?? _selectedDateTime;
    if (!_isToday(selectionTime)) {
      if (mounted) {
        setState(() {
          _loadingPlannedCigarettes = false;
          _pendingCigarettes = [];
          _selectedPlannedCigarette = null;
        });
      }
      return;
    }

    setState(() {
      _loadingPlannedCigarettes = true;
    });

    final today = await loadTodaySnapshot(
      ref.read(databaseProvider),
      ref.read(clockProvider)(),
    );
    final pending = today.scheduled;

    if (!mounted) {
      return;
    }

    final selected = plannedCigaretteForSmoke(pending, selectionTime);
    setState(() {
      _loadingPlannedCigarettes = false;
      _pendingCigarettes = pending;
      _selectedPlannedCigarette = selected;
      _planned = selected != null;
    });
  }

  Future<void> _selectPlannedCigarette() async {
    final l10n = AppLocalizations.of(context)!;
    final selected = await showModalBottomSheet<PlannedCigaretteData>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            children: [
              Text(
                l10n.selectPlanned,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              for (var index = 0; index < _pendingCigarettes.length; index++)
                ListTile(
                  leading: const Icon(Icons.schedule),
                  title: Text(
                    '${l10n.cigaretteNumber(index + 1)} · ${_formatTime(_pendingCigarettes[index].plannedTime)}',
                  ),
                  subtitle: switch (PlannerAdvice.localize(
                    l10n,
                    _pendingCigarettes[index].notes,
                  )) {
                    '' => null,
                    final advice => Text(advice),
                  },
                  selected:
                      _selectedPlannedCigarette?.id ==
                      _pendingCigarettes[index].id,
                  onTap: () {
                    Navigator.of(context).pop(_pendingCigarettes[index]);
                  },
                ),
            ],
          ),
        );
      },
    );

    if (selected != null && mounted) {
      setState(() {
        _selectedPlannedCigarette = selected;
      });
    }
  }

  Future<void> _save() async {
    if (_saving) {
      return;
    }
    if (_selectedDateTime.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.futureCigaretteError),
        ),
      );
      return;
    }
    final selectedPlannedCigarette = _selectedPlannedCigarette;
    if (_planned && selectedPlannedCigarette == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.selectPlannedFirst),
        ),
      );
      return;
    }

    setState(() {
      _saving = true;
    });

    try {
      final tracker = ref.read(smokingTrackerProvider);
      final trigger = _selectedTrigger;
      final notes = _notesController.text.trim();
      var offerRecovery = false;
      if (selectedPlannedCigarette != null) {
        await tracker.resolve(
          selectedPlannedCigarette.id,
          Smoked(at: _selectedDateTime, trigger: trigger, notes: notes),
        );
      } else {
        final recorded = await tracker.recordSmoke(
          at: _selectedDateTime,
          trigger: trigger,
          notes: notes,
        );
        offerRecovery = recorded.offerRecovery;
      }

      if (mounted) {
        if (offerRecovery && await _askAboutRecovery() == true) {
          await tracker.addRecoveryAllowance();
        }
        _leaveRegistration();
      }
    } on Exception catch (error, stackTrace) {
      debugPrint('Error saving smoking event: $error');
      debugPrintStack(stackTrace: stackTrace);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.saveCigaretteError),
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

  String _formatTime(DateTime dateTime) =>
      MaterialLocalizations.of(context)
          .formatTimeOfDay(TimeOfDay.fromDateTime(dateTime));

  Future<bool?> _askAboutRecovery() {
    final l10n = AppLocalizations.of(context)!;
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.smokeFreeLapseTitle),
        content: Text(l10n.smokeFreeLapseDescription),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.remainSmokeFree),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.createRecoveryPlan),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _leaveRegistration();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.registerCigarette)),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ToneBadge(
                  icon: Icons.smoking_rooms_outlined,
                  tone: StatusColors.of(context).smoked,
                  size: 52,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.registerCigaretteHeading,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.registerCigaretteDescription,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.whenDidYouSmoke,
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
                  l10n.wasPlanned,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: _ChoiceButton(
                        label: l10n.yes,
                        selected: _planned,
                        onTap: () {
                          setState(() {
                            _planned = true;
                          });
                          _loadPendingCigarettes();
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ChoiceButton(
                        label: l10n.no,
                        selected: !_planned,
                        onTap: () {
                          setState(() {
                            _planned = false;
                            _selectedPlannedCigarette = null;
                          });
                        },
                      ),
                    ),
                  ],
                ),

                if (_planned) ...[
                  const SizedBox(height: 28),
                  Text(
                    l10n.whichPlannedCigarette,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (!_isToday(_selectedDateTime))
                    Text(l10n.onlyTodayAssociation)
                  else if (_loadingPlannedCigarettes)
                    const Center(child: CircularProgressIndicator())
                  else if (_selectedPlannedCigarette == null)
                    Text(l10n.noPendingToday)
                  else
                    _SettingsTile(
                      icon: Icons.schedule_rounded,
                      title: l10n.scheduledFor(
                        _formatTime(_selectedPlannedCigarette!.plannedTime),
                      ),
                      subtitle: l10n.tapToChange,
                      onTap: _selectPlannedCigarette,
                    ),
                ],

                const SizedBox(height: 28),

                Text(
                  l10n.whatTriggeredIt,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 10),

                DropdownButtonFormField<Trigger>(
                  initialValue: _selectedTrigger,
                  decoration: InputDecoration(
                    hintText: l10n.selectTrigger,
                    prefixIcon: const Icon(
                      Icons.local_fire_department_outlined,
                    ),
                  ),
                  items: Trigger.forSmokes.map((trigger) {
                    return DropdownMenuItem(
                      value: trigger,
                      child: Text(trigger.label(l10n)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedTrigger = value;
                    });
                  },
                ),

                const SizedBox(height: 28),

                Text(
                  l10n.notes,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: _notesController,
                  maxLines: 4,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: l10n.howDidYouFeel,
                    prefixIcon: const Padding(
                      padding: EdgeInsets.only(bottom: 56),
                      child: Icon(Icons.notes_rounded),
                    ),
                    alignLabelWithHint: true,
                  ),
                ),

                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: FilledButton.icon(
                    onPressed:
                        _saving ||
                            (_planned && _selectedPlannedCigarette == null)
                        ? null
                        : _save,
                    icon: _saving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check_rounded),
                    label: Text(
                      _saving ? l10n.saving : l10n.saveCigarette,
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

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final mint = Pastels.of(context).mint;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: selected ? mint.fill : colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? mint.solid : colorScheme.outlineVariant,
          width: selected ? 1.5 : 1,
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            height: 52,
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  color: selected ? mint.ink : colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
