import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SharedPreferences sharedPreferences;

  static const _darkModeKey = 'settings_dark_mode';
  static const _dailyReminderKey = 'settings_daily_reminder';
  static const _reminderHourKey = 'settings_reminder_hour';
  static const _reminderMinuteKey = 'settings_reminder_minute';
  static const _languageKey = 'settings_language';
  static const _currencyKey = 'settings_currency';

  SettingsBloc({required this.sharedPreferences})
      : super(const SettingsState()) {
    on<LoadSettings>(_onLoadSettings);
    on<UpdateSettings>(_onUpdateSettings);
  }

  void _onLoadSettings(LoadSettings event, Emitter<SettingsState> emit) {
    final darkMode = sharedPreferences.getBool(_darkModeKey) ?? false;
    final dailyReminder = sharedPreferences.getBool(_dailyReminderKey) ?? true;
    final reminderHour = sharedPreferences.getInt(_reminderHourKey) ?? 20;
    final reminderMinute = sharedPreferences.getInt(_reminderMinuteKey) ?? 0;
    final language = sharedPreferences.getString(_languageKey) ?? 'English';
    final currency = sharedPreferences.getString(_currencyKey) ?? 'IDR';

    emit(
      SettingsState(
        darkMode: darkMode,
        dailyReminder: dailyReminder,
        reminderTime: TimeOfDay(hour: reminderHour, minute: reminderMinute),
        language: language,
        currency: currency,
      ),
    );
  }

  void _onUpdateSettings(UpdateSettings event, Emitter<SettingsState> emit) {
    final newState = state.copyWith(
      darkMode: event.darkMode,
      dailyReminder: event.dailyReminder,
      reminderTime: event.reminderTime,
      language: event.language,
      currency: event.currency,
    );

    if (event.darkMode != null) {
      sharedPreferences.setBool(_darkModeKey, event.darkMode!);
    }
    if (event.dailyReminder != null) {
      sharedPreferences.setBool(_dailyReminderKey, event.dailyReminder!);
    }
    if (event.reminderTime != null) {
      sharedPreferences.setInt(_reminderHourKey, event.reminderTime!.hour);
      sharedPreferences.setInt(_reminderMinuteKey, event.reminderTime!.minute);
    }
    if (event.language != null) {
      sharedPreferences.setString(_languageKey, event.language!);
    }
    if (event.currency != null) {
      sharedPreferences.setString(_currencyKey, event.currency!);
    }

    emit(newState);
  }
}
