import 'package:flutter/material.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../widgets/screen_body.dart';
import '../widgets/section_title.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _focus = 25;
  int _break = 5;
  bool _notifications = true;
  bool _journalLock = true;

  Widget _picker(int value, List<int> options, ValueChanged<int> onChanged) =>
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

  Widget _group(List<Widget> children) {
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
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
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
            _group([
              ListTile(
                leading: _icon(Icons.timer_rounded, s.primary),
                title: Text('Focus time', style: titleStyle),
                trailing: _picker(_focus, const [15, 20, 25, 30, 45],
                    (v) => setState(() => _focus = v)),
              ),
              divider,
              ListTile(
                leading: _icon(Icons.free_breakfast_rounded, s.tertiary),
                title: Text('Break time', style: titleStyle),
                trailing: _picker(
                    _break, const [3, 5, 10, 15], (v) => setState(() => _break = v)),
              ),
            ]),
            const SectionTitle('Preferences'),
            _group([
              SwitchListTile(
                secondary: _icon(Icons.notifications_rounded, s.secondary),
                title: Text('Notifications', style: titleStyle),
                value: _notifications,
                onChanged: (v) => setState(() => _notifications = v),
              ),
              divider,
              SwitchListTile(
                secondary: _icon(Icons.lock_rounded, s.primary),
                title: Text('Journal lock', style: titleStyle),
                value: _journalLock,
                onChanged: (v) => setState(() => _journalLock = v),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
