import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../widgets/app_card.dart';
import '../widgets/screen_body.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('More')),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.m, Gap.m),
          children: [
            AppCard(
              title: 'Streak',
              icon: Icons.local_fire_department_rounded,
              accent: s.tertiary,
              onTap: () => context.push('/streak'),
            ),
            AppCard(
              title: 'Private Journal',
              icon: Icons.lock_rounded,
              accent: s.secondary,
              onTap: () => context.push('/journal'),
            ),
            AppCard(
              title: 'Settings',
              icon: Icons.settings_rounded,
              accent: s.primary,
              onTap: () => context.push('/settings'),
            ),
            AppCard(
              title: 'Log out',
              icon: Icons.logout_rounded,
              accent: s.error,
              onTap: () => context.go('/welcome'),
            ),
          ],
        ),
      ),
    );
  }
}
