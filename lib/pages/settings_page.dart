import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notif = true;
  bool dark = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Notifikasi'),
            value: notif,
            onChanged: (val) {
              setState(() {
                notif = val;
              });
            },
          ),
          SwitchListTile(
            title: const Text('Mode Gelap'),
            value: dark,
            onChanged: (val) {
              setState(() {
                dark = val;
              });
            },
          ),
        ],
      ),
    );
  }
}
