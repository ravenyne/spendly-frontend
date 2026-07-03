import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../bloc/settings_bloc.dart';
import '../bloc/settings_event.dart';
import '../bloc/settings_state.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final List<String> _languages = ['English', 'Indonesian'];
  final List<String> _currencies = ['IDR', 'USD', 'EUR'];

  Future<void> _selectTime(BuildContext context, TimeOfDay initialTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );
    if (picked != null && picked != initialTime) {
      if (context.mounted) {
        context.read<SettingsBloc>().add(UpdateSettings(reminderTime: picked));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settingsState) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final primaryColor = Theme.of(context).colorScheme.primary;
        
        // Aesthetic Color Palette
        final scaffoldBg = isDark ? const Color(0xFF121212) : const Color(0xFFF6F6F6);
        final cardBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        final textCol = isDark ? const Color(0xFFE0E0E0) : const Color(0xFF212121);
        final textMuted = isDark ? const Color(0xFFAAAAAA) : const Color(0xFF757575);
        final borderColor = isDark ? Colors.white.withAlpha(20) : Colors.black.withAlpha(15);
        final logoutBg = isDark ? const Color(0xFFEF4444).withAlpha(30) : const Color(0xFFEF4444).withAlpha(15);
        final logoutFg = const Color(0xFFEF4444);

        return BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthUnauthenticated) {
              context.go('/login');
            }
          },
          child: Scaffold(
            backgroundColor: scaffoldBg,
            appBar: AppBar(
              backgroundColor: scaffoldBg,
              elevation: 0,
              title: Text(
                'Settings',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: textCol,
                ),
              ),
              centerTitle: false,
            ),
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      children: [
                        _buildSectionTitle('Preferences', textMuted),
                        const SizedBox(height: 8),
                        _buildSettingsCard(
                          cardBg: cardBg,
                          borderColor: borderColor,
                          children: [
                            // Dark Mode Toggle
                            _buildSettingsRow(
                              icon: Icons.dark_mode_outlined,
                              title: 'Dark Mode',
                              textCol: textCol,
                              trailing: Switch.adaptive(
                                value: settingsState.darkMode,
                                activeTrackColor: primaryColor,
                                onChanged: (value) {
                                  context.read<SettingsBloc>().add(UpdateSettings(darkMode: value));
                                },
                              ),
                            ),
                            _buildDivider(borderColor),
                            
                            // Daily Reminder Toggle
                            _buildSettingsRow(
                              icon: Icons.notifications_active_outlined,
                              title: 'Daily Reminder',
                              textCol: textCol,
                              trailing: Switch.adaptive(
                                value: settingsState.dailyReminder,
                                activeTrackColor: primaryColor,
                                onChanged: (value) {
                                  context.read<SettingsBloc>().add(UpdateSettings(dailyReminder: value));
                                },
                              ),
                            ),
                            _buildDivider(borderColor),

                            // Reminder Time Picker
                            _buildSettingsRow(
                              icon: Icons.access_time_outlined,
                              title: 'Reminder Time',
                              textCol: textCol,
                              onTap: settingsState.dailyReminder ? () => _selectTime(context, settingsState.reminderTime) : null,
                              trailing: Opacity(
                                opacity: settingsState.dailyReminder ? 1.0 : 0.5,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      settingsState.reminderTime.format(context),
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: textMuted,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(
                                      Icons.chevron_right,
                                      color: textMuted,
                                      size: 16,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            _buildDivider(borderColor),

                            // Language Dropdown
                            _buildSettingsRow(
                              icon: Icons.language_outlined,
                              title: 'Language',
                              textCol: textCol,
                              trailing: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: settingsState.language,
                                  dropdownColor: cardBg,
                                  icon: Icon(Icons.arrow_drop_down, color: textMuted),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: textMuted,
                                  ),
                                  onChanged: (String? newValue) {
                                    if (newValue != null) {
                                      context.read<SettingsBloc>().add(UpdateSettings(language: newValue));
                                    }
                                  },
                                  items: _languages.map<DropdownMenuItem<String>>((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                            _buildDivider(borderColor),

                            // Currency Dropdown
                            _buildSettingsRow(
                              icon: Icons.payments_outlined,
                              title: 'Currency',
                              textCol: textCol,
                              trailing: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: settingsState.currency,
                                  dropdownColor: cardBg,
                                  icon: Icon(Icons.arrow_drop_down, color: textMuted),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: textMuted,
                                  ),
                                  onChanged: (String? newValue) {
                                    if (newValue != null) {
                                      context.read<SettingsBloc>().add(UpdateSettings(currency: newValue));
                                    }
                                  },
                                  items: _currencies.map<DropdownMenuItem<String>>((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),
                        
                        // Logout button
                        _buildLogoutButton(logoutBg, logoutFg),
                        const SizedBox(height: 16),
                        
                        // App Version Text
                        Text(
                          'Spendly v1.0.0',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: textMuted,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(String title, Color textColor) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: textColor,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildSettingsCard({
    required Color cardBg,
    required Color borderColor,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(5),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildSettingsRow({
    required IconData icon,
    required String title,
    required Color textCol,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    final rowContent = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: textCol.withAlpha(180), size: 22),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: textCol,
              ),
            ),
          ),
          trailing,
        ],
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: rowContent,
      );
    }
    
    return rowContent;
  }

  Widget _buildDivider(Color borderColor) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      color: borderColor,
    );
  }

  Widget _buildLogoutButton(Color logoutBg, Color logoutFg) {
    return InkWell(
      onTap: () {
        context.read<AuthBloc>().add(LogoutRequested());
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: logoutBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: logoutFg.withAlpha(30)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout, color: logoutFg, size: 20),
            const SizedBox(width: 10),
            Text(
              'Log Out',
              style: TextStyle(
                color: logoutFg,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
