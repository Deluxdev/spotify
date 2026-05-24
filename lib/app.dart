import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'screens/main_shell_screen.dart';

class SpotifyAcademicoApp extends StatelessWidget {
  const SpotifyAcademicoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music App Acadêmico',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainShellScreen(),
    );
  }
}
