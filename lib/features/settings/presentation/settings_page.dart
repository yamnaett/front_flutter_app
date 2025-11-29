import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _consentCamera = true;
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres & Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Sécurité', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Nouveau mot de passe',
            ),
            obscureText: true,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Mettre à jour le mot de passe'),
          ),
          const Divider(height: 32),
          const Text('Consentements'),
          SwitchListTile(
            value: _consentCamera,
            onChanged: (value) => setState(() => _consentCamera = value),
            title: const Text('Caméra / analyse émotionnelle'),
          ),
          SwitchListTile(
            value: _notifications,
            onChanged: (value) => setState(() => _notifications = value),
            title: const Text('Notifications de recommandations'),
          ),
        ],
      ),
    );
  }
}

