import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/tone_badge.dart';
import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void showAddActionSheet(
  BuildContext context,
  StatefulNavigationShell routerShell,
) {
  // Registration returns to wherever the user opened the sheet from.
  final returnTo = GoRouterState.of(context).uri.path;
  showModalBottomSheet(
    context: context,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (context) {
      return AddActionSheet(returnTo: returnTo);
    },
  );
}

class AddActionSheet extends StatelessWidget {
  const AddActionSheet({super.key, required this.returnTo});

  /// Location to go back to after registering.
  final String returnTo;

  String _registrationRoute(String path) {
    return Uri(path: path, queryParameters: {'returnTo': returnTo}).toString();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.addActionTitle,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          _AddActionTile(
            icon: Icons.smoking_rooms_rounded,
            tone: StatusColors.of(context).smoked,
            title: l10n.addCigarette,
            subtitle: l10n.addCigaretteSubtitle,
            onTap: () {
              Navigator.pop(context);
              context.go(_registrationRoute(Routes.nestedRegisterCigarette));
            },
          ),

          _AddActionTile(
            icon: Icons.local_fire_department_rounded,
            tone: Pastels.of(context).lavender,
            title: l10n.addCraving,
            subtitle: l10n.addCravingSubtitle,
            onTap: () {
              Navigator.pop(context);
              context.go(_registrationRoute(Routes.nestedRegisterCraving));
            },
          ),

          const SizedBox(height: 4),

          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.close),
              label: Text(l10n.cancel),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddActionTile extends StatelessWidget {
  const _AddActionTile({
    required this.icon,
    required this.tone,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final StatusTone tone;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 6,
          ),

          leading: ToneBadge(icon: icon, tone: tone, size: 46),

          title: Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),

          subtitle: Text(subtitle, style: theme.textTheme.bodySmall),

          trailing: const Icon(Icons.chevron_right_rounded),

          onTap: onTap,
        ),
      ),
    );
  }
}
