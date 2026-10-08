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
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      children: [
        Text(
          l10n.settingsExperience,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 16),
        _SettingsSection(
          title: l10n.yourPlan,
          icon: Icons.track_changes_outlined,
          children: [
            SettingsTile(
              title: l10n.profile,
              subtitle: l10n.profileMenuDescription,
              onTap: () => _open(const ProfileSettingsPage()),
            ),
            SettingsTile(
              title: l10n.goals,
              subtitle: l10n.goalsDescription,
              onTap: () => _open(const GoalsSettingsPage()),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _SettingsSection(
          title: l10n.preferences,
          icon: Icons.tune_outlined,
          children: [
            SettingsTile(
              title: l10n.remindersNotifications,
              subtitle: l10n.remindersDescription,
              onTap: () => _open(const PreferencesSettingsPage()),
            ),
            SettingsTile(
              title: l10n.appearance,
              subtitle: l10n.appearanceDescriptionShort,
              onTap: () => _open(const ThemeSettingsPage()),
            ),
            SettingsTile(
              title: l10n.language,
              subtitle: l10n.systemLanguage,
              onTap: () => _open(const LanguageSettingsPage()),
            ),
            SettingsTile(
              title: l10n.dataManagement,
              subtitle: l10n.dataManagementDescription,
              onTap: () => _open(const DataManagementPage()),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _SettingsSection(
          title: l10n.supportInformation,
          icon: Icons.support_agent_outlined,
          children: [
            SettingsTile(
              title: l10n.security,
              subtitle: l10n.securityDescription,
              onTap: () => _open(
                const MoreInformationPage(kind: MoreInformationKind.security),
              ),
            ),
            SettingsTile(
              title: l10n.helpSupport,
              subtitle: l10n.helpDescription,
              onTap: () => _open(
                const MoreInformationPage(kind: MoreInformationKind.help),
              ),
            ),
            SettingsTile(
              title: l10n.about,
              subtitle: l10n.aboutDescription,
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
                color: Theme.of(context).colorScheme.primaryContainer
                    .withValues(alpha: 0.65),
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
