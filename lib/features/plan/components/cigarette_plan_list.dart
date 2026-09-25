import 'package:dropit/database/database.dart';
import 'package:dropit/features/plan/components/cigarette_list_item.dart';
import 'package:flutter/material.dart';

class CigarettePlanList extends StatelessWidget {
  final List<PlanedCigarreteData> cigarettes;
  final bool loading;

  final Future<void> Function(
    PlanedCigarreteData cigarette,
    CigaretteAction action,
  )
  onAction;

  final List<GlobalKey> itemKeys;

  const CigarettePlanList({
    super.key,
    required this.cigarettes,
    required this.loading,
    required this.onAction,
    required this.itemKeys,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (cigarettes.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: Text('No hay plan disponible')),
      );
    }

    return Column(
      children: List.generate(cigarettes.length, (index) {
        final cigarette = cigarettes[index];

        final isLast = index == cigarettes.length - 1;

        return KeyedSubtree(
          key: itemKeys[index],
          child: CigaretteListItem(
            number: index + 1,
            plannedTime: cigarette.planedTime,
            status: cigarette.status,
            isLast: isLast,
            onAction: (action) {
              onAction(cigarette, action);
            },
          ),
        );
      }),
    );
  }
}
