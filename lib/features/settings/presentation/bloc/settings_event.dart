import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

class LoadSettings extends SettingsEvent {}

class UpdateSettings extends SettingsEvent {
  final bool? darkMode;
  final bool? dailyReminder;
  final TimeOfDay? reminderTime;
  final String? language;
  final String? currency;

  const UpdateSettings({
    this.darkMode,
    this.dailyReminder,
    this.reminderTime,
    this.language,
    this.currency,
  });

  @override
  List<Object?> get props => [
        darkMode,
        dailyReminder,
        reminderTime,
        language,
        currency,
      ];
}
