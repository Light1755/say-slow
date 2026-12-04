import 'package:flutter/material.dart';

import '../services/app_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.controller});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Settings', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.refresh),
                  title: const Text('Reload local phrases'),
                  subtitle: const Text('Read saved phrases from this device.'),
                  onTap: controller.load,
                ),
                ListTile(
                  leading: const Icon(Icons.palette_outlined),
                  title: const Text('Appearance'),
                  subtitle: const Text(
                    'System light/dark; high contrast/accessibility uses your device settings.',
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: const Text('Privacy'),
                  subtitle: const Text(
                    'No account, cloud, network, analytics, speech service, or secrets.',
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('About SaySlow'),
                  subtitle: const Text(
                    'Offline phrase cards + manual paced reveal. Not medical advice.',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
