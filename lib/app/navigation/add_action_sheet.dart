import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void showAddActionSheet(
  BuildContext context,
  StatefulNavigationShell routerShell,
) {
  showModalBottomSheet(
    context: context,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (context) {
      return AddActionSheet(navigationShell: routerShell);
    },
  );
}

class AddActionSheet extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const AddActionSheet({super.key, required this.navigationShell});

  String get _returnRoute => switch (navigationShell.currentIndex) {
    1 => Routes.plan,
    3 => Routes.records,
    4 => Routes.more,
    _ => Routes.dashboard,
  };

  String _registrationRoute(String path) {
    return Uri(
      path: path,
      queryParameters: {'returnTo': _returnRoute},
    ).toString();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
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
            icon: Icons.smoking_rooms,
            iconColor: colorScheme.primary,
            title: l10n.addCigarette,
            subtitle: l10n.addCigaretteSubtitle,
            onTap: () {
              Navigator.pop(context);
              context.go(_registrationRoute(Routes.nestedRegisterCigarette));
            },
          ),

          _AddActionTile(
            icon: Icons.local_fire_department,
            iconColor: Colors.deepOrange,
            title: l10n.addCraving,
            subtitle: l10n.addCravingSubtitle,
            onTap: () {
              Navigator.pop(context);
              context.go(_registrationRoute(Routes.nestedRegisterCraving));
            },
          ),

          const SizedBox(height: 8),

          const Divider(),

          const SizedBox(height: 8),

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
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),

      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor),
      ),

      title: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),

      subtitle: Text(subtitle, style: theme.textTheme.bodySmall),

      trailing: const Icon(Icons.chevron_right),

      onTap: onTap,
    );
  }
}
