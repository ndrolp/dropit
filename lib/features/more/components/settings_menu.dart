import 'package:dropit/features/more/more_section_pages.dart';
import 'package:dropit/features/more/data_management_page.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'settings_tile.dart';

class SettingsMenu extends ConsumerStatefulWidget {
  const SettingsMenu({super.key});

  @override
  ConsumerState<SettingsMenu> createState() => _SettingsMenuState();
}

class _SettingsMenuState extends ConsumerState<SettingsMenu> {
  void _open(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        Text(
          'Configura tu experiencia',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 20),
        _SettingsSection(
          title: 'Tu plan',
          icon: Icons.track_changes_outlined,
          children: [
            SettingsTile(
              title: 'Perfil',
              subtitle: 'Consumo, precio y hábitos',
              onTap: () => _open(const ProfileSettingsPage(title: 'Perfil')),
            ),
            SettingsTile(
              title: 'Objetivos',
              subtitle: 'Tu fecha objetivo',
              onTap: () => _open(const GoalsSettingsPage()),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _SettingsSection(
          title: 'Preferencias',
          icon: Icons.tune_outlined,
          children: [
            SettingsTile(
              title: 'Recordatorios y notificaciones',
              subtitle: 'Elige cuándo recibir avisos',
              onTap: () => _open(const PreferencesSettingsPage()),
            ),
            SettingsTile(
              title: 'Apariencia',
              subtitle: 'Modo claro u oscuro',
              onTap: () => _open(const ThemeSettingsPage()),
            ),
            SettingsTile(
              title: l10n.dataManagement,
              subtitle: l10n.dataManagementDescription,
              onTap: () => _open(const DataManagementPage()),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _SettingsSection(
          title: 'Soporte e información',
          icon: Icons.support_agent_outlined,
          children: [
            SettingsTile(
              title: 'Seguridad',
              subtitle: 'Protección de tus datos',
              onTap: () => _open(
                const MoreInformationPage(kind: MoreInformationKind.security),
              ),
            ),
            SettingsTile(
              title: 'Ayuda y soporte',
              subtitle: 'Resuelve tus dudas',
              onTap: () => _open(
                const MoreInformationPage(kind: MoreInformationKind.help),
              ),
            ),
            SettingsTile(
              title: 'Acerca de',
              subtitle: 'Información de Dropit',
              onTap: () => _open(
                const MoreInformationPage(kind: MoreInformationKind.about),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 18,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: 10),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(children: children),
          ),
        ),
      ],
    );
  }
}
