import 'package:flutter/material.dart';

/// "Calm Lagoon" palette: soft teal (focus), lavender (calm), peach (warmth).
/// Chosen to feel relaxed and encouraging for students, with good contrast
/// in both light and dark mode.
const _seed = Color(0xFF237D73);

const kRadius = 20.0;

final _lightScheme = ColorScheme.fromSeed(seedColor: _seed).copyWith(
  primary: const Color(0xFF237D73),
  onPrimary: Colors.white,
  primaryContainer: const Color(0xFFD3F0EA),
  onPrimaryContainer: const Color(0xFF083B35),
  secondary: const Color(0xFF6B5FC7),
  onSecondary: Colors.white,
  secondaryContainer: const Color(0xFFE6E2FA),
  onSecondaryContainer: const Color(0xFF2A2366),
  tertiary: const Color(0xFFB9532E),
  onTertiary: Colors.white,
  tertiaryContainer: const Color(0xFFFFE3D6),
  onTertiaryContainer: const Color(0xFF4A1C0B),
  error: const Color(0xFFBA3B3B),
  onError: Colors.white,
  errorContainer: const Color(0xFFFCDAD7),
  onErrorContainer: const Color(0xFF4A1111),
  surface: const Color(0xFFF4FAF8),
  onSurface: const Color(0xFF16302D),
  onSurfaceVariant: const Color(0xFF4A5F5B),
  surfaceContainerHighest: const Color(0xFFDCEBE7),
  outline: const Color(0xFF6F7F7C),
  outlineVariant: const Color(0xFFD5E3DF),
);

final _darkScheme =
    ColorScheme.fromSeed(seedColor: _seed, brightness: Brightness.dark).copyWith(
  primary: const Color(0xFF7FD6C8),
  onPrimary: const Color(0xFF00332D),
  primaryContainer: const Color(0xFF1B5A52),
  onPrimaryContainer: const Color(0xFFBDF2E9),
  secondary: const Color(0xFFC4BBFF),
  onSecondary: const Color(0xFF2A2366),
  secondaryContainer: const Color(0xFF433A8F),
  onSecondaryContainer: const Color(0xFFE6E2FA),
  tertiary: const Color(0xFFFFB59A),
  onTertiary: const Color(0xFF4A1C0B),
  tertiaryContainer: const Color(0xFF7A3418),
  onTertiaryContainer: const Color(0xFFFFE3D6),
  error: const Color(0xFFFFB4AB),
  onError: const Color(0xFF4A1111),
  errorContainer: const Color(0xFF7A2A2A),
  onErrorContainer: const Color(0xFFFCDAD7),
  surface: const Color(0xFF0E1A19),
  onSurface: const Color(0xFFDDEBE8),
  onSurfaceVariant: const Color(0xFFA9C0BB),
  surfaceContainerHighest: const Color(0xFF2A3F3D),
  outline: const Color(0xFF7F9692),
  outlineVariant: const Color(0xFF2C4340),
);

/// Background colour for cards, inputs and the bottom bar.
Color appCardColor(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF152524)
        : Colors.white;

/// Soft brand gradient (teal -> lavender) used for hero areas and buttons.
LinearGradient brandGradient(ColorScheme s) => LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [s.primary, Color.lerp(s.primary, s.secondary, 0.75)!],
    );

/// Rounded, filled text field style shared by every form in the app.
InputDecoration appField(
  BuildContext context, {
  required String label,
  IconData? icon,
  Widget? suffix,
  bool alignHint = false,
}) {
  final s = Theme.of(context).colorScheme;
  OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: c, width: w),
      );
  return InputDecoration(
    labelText: label,
    alignLabelWithHint: alignHint,
    prefixIcon: icon == null ? null : Icon(icon),
    suffixIcon: suffix,
    filled: true,
    fillColor: appCardColor(context),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: border(s.outlineVariant),
    enabledBorder: border(s.outlineVariant),
    focusedBorder: border(s.primary, 2),
  );
}

ThemeData _build(ColorScheme s) {
  final dark = s.brightness == Brightness.dark;
  final card = dark ? const Color(0xFF152524) : Colors.white;
  final buttonShape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(16));

  return ThemeData(
    useMaterial3: true,
    colorScheme: s,
    scaffoldBackgroundColor: s.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: s.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: s.onSurface),
      titleTextStyle: TextStyle(
        color: s.onSurface,
        fontSize: 24,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 72,
      backgroundColor: card,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      indicatorColor: s.primaryContainer,
      indicatorShape: const StadiumBorder(),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? s.onPrimaryContainer
              : s.onSurfaceVariant,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontSize: 12,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w500,
          color: states.contains(WidgetState.selected)
              ? s.primary
              : s.onSurfaceVariant,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 54),
        shape: buttonShape,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(64, 54),
        shape: buttonShape,
        foregroundColor: s.primary,
        side: BorderSide(color: s.primary.withAlpha(130), width: 1.5),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: s.primary,
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: s.primary,
      foregroundColor: s.onPrimary,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: card,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
    ),
  );
}

final appTheme = _build(_lightScheme);
final appDarkTheme = _build(_darkScheme);
