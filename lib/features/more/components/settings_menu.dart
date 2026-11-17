import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/tone_badge.dart';
import 'package:dropit/features/more/more_section_pages.dart';
import 'package:dropit/features/more/data_management_page.dart';
import 'package:dropit/features/tour/guided_tour.dart';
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
        Text(l10n.more, style: Theme.of(context).textTheme.displayMedium),
        const SizedBox(height: 4),
        Text(
          l10n.settingsExperience,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 20),
        _SettingsSection(
          title: l10n.yourPlan,
          icon: Icons.track_changes_outlined,
          tone: Pastels.of(context).mint,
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
          tone: Pastels.of(context).lavender,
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
          tone: Pastels.of(context).sky,
          children: [
            SettingsTile(
              title: l10n.takeTheTour,
              subtitle: l10n.takeTheTourDescription,
              onTap: () => ref.read(guidedTourProvider.notifier).start(),
            ),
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
    required this.tone,
    required this.children,
  });

  final String title;
  final IconData icon;
  final StatusTone tone;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ToneBadge(icon: icon, tone: tone, size: 32),
            const SizedBox(width: 12),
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
