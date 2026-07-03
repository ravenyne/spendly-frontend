import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SettingsState extends Equatable {
  final bool darkMode;
  final bool dailyReminder;
  final TimeOfDay reminderTime;
  final String language;
  final String currency;

  const SettingsState({
    this.darkMode = false,
    this.dailyReminder = true,
    this.reminderTime = const TimeOfDay(hour: 20, minute: 0),
    this.language = 'English',
    this.currency = 'IDR',
  });

  SettingsState copyWith({
    bool? darkMode,
    bool? dailyReminder,
    TimeOfDay? reminderTime,
    String? language,
    String? currency,
  }) {
    return SettingsState(
      darkMode: darkMode ?? this.darkMode,
      dailyReminder: dailyReminder ?? this.dailyReminder,
      reminderTime: reminderTime ?? this.reminderTime,
      language: language ?? this.language,
      currency: currency ?? this.currency,
    );
  }

  @override
  List<Object?> get props => [
        darkMode,
        dailyReminder,
        reminderTime,
        language,
        currency,
      ];
}
