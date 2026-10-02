import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/core/services/plan_notification_service.dart';
import 'package:dropit/core/services/smoke_free_recovery_service.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/smoking/planned_cigarette_selection.dart';
import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:dropit/l10n/app_localizations.dart';

class RegisterCigarettePage extends ConsumerStatefulWidget {
  const RegisterCigarettePage({super.key});

  @override
  ConsumerState<RegisterCigarettePage> createState() =>
      _RegisterCigarettePageState();
}

class _RegisterCigarettePageState extends ConsumerState<RegisterCigarettePage> {
  DateTime _selectedDateTime = DateTime.now();
  bool _planned = true;
  bool _saving = false;
  bool _loadingPlannedCigarettes = true;
  String? _selectedTrigger;
  List<PlanedCigarreteData> _pendingCigarettes = [];
  PlanedCigarreteData? _selectedPlannedCigarette;

  final TextEditingController _notesController = TextEditingController();

  final List<String> _triggers = [
    'After a meal',
    'Stress',
    'Boredom',
    'Social situation',
    'Coffee',
    'Alcohol',
    'Work',
    'Habit',
    'Craving',
    'Other',
  ];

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

    final database = ref.read(databaseProvider);
    final plan = await database.dailyPlanDao.getTodayPlan();
    final cigarettes = plan == null
        ? <PlanedCigarreteData>[]
        : await database.planedCigarreteDao.getForPlanId(plan.id);
    final pending = cigarettes
        .where((cigarette) => cigarette.status == CigarreteStatus.planed)
        .toList();

    if (!mounted) {
      return;
    }

    setState(() {
      _loadingPlannedCigarettes = false;
      _pendingCigarettes = pending;
      _selectedPlannedCigarette = nearestPendingCigarette(
        pending,
        selectionTime,
      );
    });
  }

  Future<void> _selectPlannedCigarette() async {
    final l10n = AppLocalizations.of(context)!;
    final selected = await showModalBottomSheet<PlanedCigarreteData>(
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
                    '${l10n.cigaretteNumber(index + 1)} · ${_formatTime(_pendingCigarettes[index].planedTime)}',
                  ),
                  subtitle:
                      _pendingCigarettes[index].notes?.trim().isNotEmpty ??
                          false
                      ? Text(
                          PlannerAdvice.localize(
                            l10n,
                            _pendingCigarettes[index].notes,
                          ),
                        )
                      : null,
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
      final database = ref.read(databaseProvider);
      final shouldOfferRecovery =
          !_planned &&
          _isToday(_selectedDateTime) &&
          await SmokeFreeRecoveryService(database).isTodaySmokeFreePlan();
      await database.transaction(() async {
        await database.smokingEventDao.insertSmokingEvent(
          SmokingEventCompanion(
            timestampt: drift.Value(_selectedDateTime),
            planned: drift.Value(_planned),
            trigger: drift.Value(_selectedTrigger ?? ''),
            notes: drift.Value(_notesController.text.trim()),
          ),
        );
        if (selectedPlannedCigarette != null) {
          await database.planedCigarreteDao.updatePlanedCigarrete(
            selectedPlannedCigarette.copyWith(
              status: CigarreteStatus.smoked,
              actualTime: drift.Value(_selectedDateTime),
            ),
          );
        }
      });
      await PlanNotificationService.instance.syncPlanNotifications(database);

      if (mounted) {
        if (shouldOfferRecovery) {
          final createRecovery = await _askAboutRecovery();
          if (createRecovery == true) {
            await SmokeFreeRecoveryService(database).createTemporaryPlan();
            await PlanNotificationService.instance.syncPlanNotifications(
              database,
            );
          }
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
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.smoking_rooms_outlined,
                    color: colorScheme.primary,
                  ),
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
                        _formatTime(_selectedPlannedCigarette!.planedTime),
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

                DropdownButtonFormField<String>(
                  initialValue: _selectedTrigger,
                  decoration: InputDecoration(
                    hintText: l10n.selectTrigger,
                    prefixIcon: const Icon(
                      Icons.local_fire_department_outlined,
                    ),
                  ),
                  items: _triggers.map((trigger) {
                    return DropdownMenuItem(
                      value: trigger,
                      child: Text(_localizedTrigger(l10n, trigger)),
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

  String _localizedTrigger(AppLocalizations l10n, String trigger) =>
      switch (trigger) {
        'After a meal' => l10n.afterMeal,
        'Stress' => l10n.stress,
        'Boredom' => l10n.boredom,
        'Social situation' => l10n.socialSituation,
        'Coffee' => l10n.coffee,
        'Alcohol' => l10n.alcohol,
        'Work' => l10n.work,
        'Habit' => l10n.habit,
        'Craving' => l10n.craving,
        _ => l10n.other,
      };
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
      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: colorScheme.primary),
              ),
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

    return Material(
      color: selected
          ? colorScheme.primary
          : colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: 52,
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: selected ? colorScheme.onPrimary : colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
