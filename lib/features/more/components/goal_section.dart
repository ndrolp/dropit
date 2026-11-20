import 'package:dropit/core/components/goal_picker.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Lets the user change their Goal; a choice is saved right away and
/// applies from the next Daily plan on, never raising a target.
class GoalSection extends ConsumerStatefulWidget {
  const GoalSection({super.key});

  @override
  ConsumerState<GoalSection> createState() => _GoalSectionState();
}

class _GoalSectionState extends ConsumerState<GoalSection> {
  Goal? _goal;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final profile = await ref
        .read(databaseProvider)
        .userProfileDao
        .getLastUserProfile();
    if (mounted && profile != null) {
      setState(() => _goal = Goal.fromCigarettes(profile.goalCigarettes));
    }
  }

  Future<void> _choose(Goal goal) async {
    setState(() => _goal = goal);
    await ref.read(smokingTrackerProvider).changeGoal(goal);
  }

  @override
  Widget build(BuildContext context) {
    final goal = _goal;
    if (goal == null) return const SizedBox.shrink();
    return GoalPicker(goal: goal, onChanged: _choose);
  }
}
