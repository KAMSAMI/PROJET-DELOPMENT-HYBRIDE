// lib/screens/settings_page.dart
import 'package:flutter/material.dart';
import '../theme.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  String _language = 'Français';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Paramètres',
          style: AppStyles.titleMedium,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Text(
            'Préférences',
            style: AppStyles.titleMedium,
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Notifications'),
            value: _notificationsEnabled,
            onChanged: (bool value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
            activeColor: AppColors.primary,
          ),
          ListTile(
            title: const Text('Langue'),
            trailing: DropdownButton<String>(
              value: _language,
              items: ['Français', 'English'].map((String lang) {
                return DropdownMenuItem<String>(
                  value: lang,
                  child: Text(lang),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _language = newValue!;
                });
              },
            ),
          ),
          const SizedBox(height: 32),
          Text(
            'Compte',
            style: AppStyles.titleMedium,
          ),
          const SizedBox(height: 16),
          ListTile(
            title: const Text('Modifier le profil'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to profile edit
            },
          ),
          ListTile(
            title: const Text('Changer le mot de passe'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to password change
            },
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              // Logout logic
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Déconnexion'),
          ),
        ],
      ),
    );
  }
}