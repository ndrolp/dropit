enum PlanEditAction { smoked, skipped, delay15, delay30, chooseTime }

class PlanEditResult {
  const PlanEditResult({required this.action, this.reason, this.plannedTime});

  final PlanEditAction action;
  final String? reason;
  final DateTime? plannedTime;
}
