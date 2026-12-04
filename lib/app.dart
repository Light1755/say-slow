import 'package:flutter/material.dart';

import 'services/app_controller.dart';
import 'widgets/app_shell.dart';

class SaySlowApp extends StatelessWidget {
  const SaySlowApp({super.key, required this.controller});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        const seed = Color(0xFF425F6F);
        return MaterialApp(
          title: 'SaySlow',
          debugShowCheckedModeBanner: false,
          theme: _theme(Brightness.light, seed),
          darkTheme: _theme(Brightness.dark, seed),
          themeMode: ThemeMode.system,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: MediaQuery.textScalerOf(context)
                  .clamp(maxScaleFactor: 3.0),
            ),
            child: child ?? const SizedBox.shrink(),
          ),
          home: AppShell(controller: controller),
        );
      },
    );
  }

  static ThemeData _theme(Brightness brightness, Color seed) {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
