import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/settings_notifier.dart';
import '../widgets/screen_body.dart';
import '../widgets/section_title.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Widget _picker(BuildContext context, int value, List<int> options,
          ValueChanged<int> onChanged) =>
      DropdownButton<int>(
        value: value,
        underline: const SizedBox.shrink(),
        borderRadius: BorderRadius.circular(16),
        dropdownColor: appCardColor(context),
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: Theme.of(context).colorScheme.primary),
        items: [
          for (final m in options) DropdownMenuItem(value: m, child: Text('$m min')),
        ],
        onChanged: (v) {
          if (v != null) onChanged(v);
        },
      );

  Widget _icon(IconData icon, Color color) => Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color.withAlpha(36),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: color, size: 22),
      );

  Widget _group(BuildContext context, List<Widget> children) {
    final s = Theme.of(context).colorScheme;
    return Material(
      color: appCardColor(context),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kRadius),
        side: BorderSide(color: s.outlineVariant.withAlpha(150)),
      ),
      child: Column(children: children),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = Theme.of(context).colorScheme;
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleStyle = Theme.of(context)
        .textTheme
        .bodyLarge
        ?.copyWith(fontWeight: FontWeight.w600);
    final divider = Divider(height: 1, indent: Gap.l * 3, color: s.outlineVariant);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.m, Gap.l),
          children: [
            const SectionTitle('Timer'),
            _group(context, [
              ListTile(
                leading: _icon(Icons.timer_rounded, s.primary),
                title: Text('Focus time', style: titleStyle),
                trailing: _picker(context, settings.focusMinutes,
                    const [15, 20, 25, 30, 45], notifier.setFocus),
              ),
              divider,
              ListTile(
                leading: _icon(Icons.free_breakfast_rounded, s.tertiary),
                title: Text('Break time', style: titleStyle),
                trailing: _picker(context, settings.breakMinutes,
                    const [3, 5, 10, 15], notifier.setBreak),
              ),
            ]),
            const SectionTitle('Preferences'),
            _group(context, [
              SwitchListTile(
                secondary: _icon(Icons.notifications_rounded, s.secondary),
                title: Text('Notifications', style: titleStyle),
                value: settings.notifications,
                onChanged: notifier.setNotifications,
              ),
              divider,
              SwitchListTile(
                secondary: _icon(Icons.lock_rounded, s.primary),
                title: Text('Journal lock', style: titleStyle),
                value: settings.journalLock,
                onChanged: notifier.setJournalLock,
              ),
              divider,
              SwitchListTile(
                secondary: _icon(Icons.dark_mode_rounded, s.tertiary),
                title: Text('Dark mode', style: titleStyle),
                value: isDark,
                onChanged: notifier.setDark,
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
