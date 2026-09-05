import 'package:dropit/app/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'settings_tile.dart';

class SettingsMenu extends ConsumerStatefulWidget {
  const SettingsMenu({super.key});

  @override
  ConsumerState<SettingsMenu> createState() => _SettingsMenuState();
}

class _SettingsMenuState extends ConsumerState<SettingsMenu> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SettingsTile(
          icon: Icons.person_outline,
          title: 'Perfil',
          onTap: () {
            // Navigator.push(...);
          },
        ),

        SettingsTile(
          icon: Icons.assignment_outlined,
          title: 'Mi información',
          onTap: () {
            // Navigator.push(...);
          },
        ),

        SettingsTile(
          icon: Icons.track_changes,
          title: 'Objetivos',
          onTap: () {
            // Navigator.push(...);
          },
        ),

        SettingsTile(
          icon: Icons.notifications_none,
          title: 'Recordatorios',
          onTap: () {
            // Navigator.push(...);
          },
        ),

        SettingsTile(
          icon: Icons.notifications_none,
          title: 'Notificaciones',
          onTap: () {
            // Navigator.push(...);
          },
        ),

        SettingsTile(
          icon: Icons.lock_outline,
          title: 'Seguridad',
          onTap: () {
            // Navigator.push(...);
          },
        ),

        SettingsTile(
          icon: Icons.help_outline,
          title: 'Ayuda y soporte',
          onTap: () {
            // Navigator.push(...);
          },
        ),

        SettingsTile(
          icon: Icons.info_outline,
          title: 'Acerca de',
          onTap: () {
            // Navigator.push(...);
          },
        ),
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final currentTheme = ref.read(themeProvider);

                ref
                    .read(themeProvider.notifier)
                    .state = currentTheme == ThemeMode.dark
                    ? ThemeMode.light
                    : ThemeMode.dark;
              },
              child: Text(
                ref.watch(themeProvider) == ThemeMode.dark
                    ? 'Modo claro'
                    : 'Modo oscuro',
              ),
            ),
          ),
        ),
      ],
    );
  }
}
