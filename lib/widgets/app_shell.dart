import 'package:flutter/material.dart';

import '../screens/add_phrase_screen.dart';
import '../screens/home_screen.dart';
import '../screens/settings_screen.dart';
import '../services/app_controller.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.controller});
  final AppController controller;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.controller.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final pages = [
      HomeScreen(controller: widget.controller),
      AddPhraseScreen(controller: widget.controller),
      SettingsScreen(controller: widget.controller),
    ];
    const destinations = [
      NavigationDestination(
        icon: Icon(Icons.view_list_outlined),
        label: 'Phrases',
      ),
      NavigationDestination(icon: Icon(Icons.add), label: 'Add'),
      NavigationDestination(
        icon: Icon(Icons.settings_outlined),
        label: 'Settings',
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 800;
        final body = Column(
          children: [
            if (widget.controller.error != null)
              MaterialBanner(
                content: Text(widget.controller.error!),
                leading: const Icon(Icons.error_outline),
                actions: [
                  TextButton(
                    onPressed: widget.controller.load,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            Expanded(child: pages[_index]),
          ],
        );
        if (wide) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _index,
                  onDestinationSelected: (value) =>
                      setState(() => _index = value),
                  labelType: NavigationRailLabelType.all,
                  destinations: destinations
                      .map(
                        (d) => NavigationRailDestination(
                          icon: d.icon,
                          label: Text(d.label),
                        ),
                      )
                      .toList(),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            ),
          );
        }
        return Scaffold(
          body: body,
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (value) => setState(() => _index = value),
            destinations: destinations,
          ),
        );
      },
    );
  }
}
