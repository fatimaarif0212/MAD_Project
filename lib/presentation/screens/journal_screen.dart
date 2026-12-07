import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/spacing.dart';
import '../../data/journal_notifier.dart';
import '../../data/settings_notifier.dart';
import '../widgets/app_card.dart';
import '../widgets/screen_body.dart';
import '../widgets/text_prompt_dialog.dart';

/// Ek screen, do hisse: LOCKED aur UNLOCKED.
/// Abhi button dabane se seedha unlock hota hai; fingerprint (local_auth) baad mein lagega.
/// If "Journal lock" is switched off in Settings, the journal opens unlocked.
class JournalScreen extends ConsumerStatefulWidget {
  const JournalScreen({super.key});

  @override
  ConsumerState<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends ConsumerState<JournalScreen> {
  late bool _unlocked;

  @override
  void initState() {
    super.initState();
    _unlocked = !ref.read(settingsProvider).journalLock;
  }

  Future<void> _newEntry() async {
    final notifier = ref.read(journalProvider.notifier);
    final title = await promptText(
      context,
      title: 'New entry',
      label: 'How was your day?',
      confirmLabel: 'Save',
      emptyMessage: 'Please write something',
    );
    if (title != null) notifier.add(title);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Journal'),
          actions: [
            if (_unlocked)
              IconButton(
                tooltip: 'New entry',
                icon: const Icon(Icons.add_circle_outline_rounded),
                onPressed: _newEntry,
              ),
            const SizedBox(width: Gap.s),
          ],
        ),
        body: ScreenBody(child: _unlocked ? _entries(context) : _locked(context)),
      );

  Widget _locked(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Gap.l),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: s.secondary.withAlpha(30),
              ),
              child: Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: s.secondaryContainer,
                    boxShadow: [
                      BoxShadow(
                        color: s.secondary.withAlpha(60),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Icon(Icons.lock_rounded,
                      size: 48, color: s.onSecondaryContainer),
                ),
              ),
            ),
            const SizedBox(height: Gap.l),
            Text('Unlock to open',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: Gap.l),
            FilledButton.icon(
              onPressed: () => setState(() => _unlocked = true),
              icon: const Icon(Icons.fingerprint_rounded),
              label: const Text('Use fingerprint'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _entries(BuildContext context) {
    final entries = ref.watch(journalProvider);
    if (entries.isEmpty) {
      return Center(
        child: Text('No entries yet. Tap + to write one.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant)),
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.m, Gap.m),
      children: [
        for (final e in entries)
          AppCard(
            title: '${e.$1} - "${e.$2}"',
            icon: Icons.book_rounded,
            accent: Theme.of(context).colorScheme.secondary,
          ),
      ],
    );
  }
}
