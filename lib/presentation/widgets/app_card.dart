import 'package:flutter/material.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';

/// Rounded list card with a tinted icon tile.
/// [accent] tints the icon tile and the trailing pill; [done] softens the
/// title with a strike-through; [onIconTap] makes the icon tile its own
/// button (used to tick a task done from the list).
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.title,
    this.subtitle,
    this.icon = Icons.circle,
    this.trailingText,
    this.onTap,
    this.accent,
    this.done = false,
    this.onIconTap,
    this.iconTapLabel,
  });

  final String title;
  final String? subtitle;
  final IconData icon;

  /// Agar diya ho to chevron ki jagah ye text dikhta hai (jaise "Due: Mon").
  final String? trailingText;
  final VoidCallback? onTap;

  final Color? accent;
  final bool done;
  final VoidCallback? onIconTap;
  final String? iconTapLabel;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final color = accent ?? s.primary;
    final dark = Theme.of(context).brightness == Brightness.dark;

    Widget iconTile = Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: color.withAlpha(dark ? 50 : 36),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: color),
    );
    if (onIconTap != null) {
      iconTile = Tooltip(
        message: iconTapLabel ?? 'Tap',
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onIconTap,
          child: iconTile,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: Gap.s),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(kRadius),
          boxShadow: dark
              ? null
              : [
                  BoxShadow(
                    color: s.primary.withAlpha(20),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
        ),
        child: Material(
          color: appCardColor(context),
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadius),
            side: BorderSide(color: s.outlineVariant.withAlpha(150)),
          ),
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(Gap.m),
              child: Row(
                children: [
                  iconTile,
                  const SizedBox(width: Gap.m),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: text.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            decoration:
                                done ? TextDecoration.lineThrough : null,
                            color: done ? s.onSurfaceVariant : s.onSurface,
                          ),
                        ),
                        if (subtitle != null)
                          Text(
                            subtitle!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: text.bodyMedium
                                ?.copyWith(color: s.onSurfaceVariant),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: Gap.s),
                  if (trailingText == null)
                    Icon(Icons.chevron_right_rounded, color: s.outline)
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: Gap.m, vertical: Gap.s),
                      decoration: BoxDecoration(
                        color: color.withAlpha(dark ? 50 : 34),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        trailingText!,
                        style: text.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: s.onSurface,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
