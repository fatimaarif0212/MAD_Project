import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppSettings {
  const AppSettings({
    this.focusMinutes = 25,
    this.breakMinutes = 5,
    this.notifications = true,
    this.journalLock = true,
    this.themeMode = ThemeMode.system,
  });

  final int focusMinutes;
  final int breakMinutes;
  final bool notifications;
  final bool journalLock;
  final ThemeMode themeMode;

  AppSettings copyWith({
    int? focusMinutes,
    int? breakMinutes,
    bool? notifications,
    bool? journalLock,
    ThemeMode? themeMode,
  }) =>
      AppSettings(
        focusMinutes: focusMinutes ?? this.focusMinutes,
        breakMinutes: breakMinutes ?? this.breakMinutes,
        notifications: notifications ?? this.notifications,
        journalLock: journalLock ?? this.journalLock,
        themeMode: themeMode ?? this.themeMode,
      );
}

class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() => const AppSettings();

  void setFocus(int minutes) => state = state.copyWith(focusMinutes: minutes);
  void setBreak(int minutes) => state = state.copyWith(breakMinutes: minutes);
  void setNotifications(bool on) => state = state.copyWith(notifications: on);
  void setJournalLock(bool on) => state = state.copyWith(journalLock: on);
  void setDark(bool dark) =>
      state = state.copyWith(themeMode: dark ? ThemeMode.dark : ThemeMode.light);
}

final settingsProvider =
    NotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);
