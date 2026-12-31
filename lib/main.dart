import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/theme/profero_theme.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/features/shell/app_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: ProferoColors.amoled,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: ProferoColors.amoled,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const ProviderScope(child: ProferoApp()));
}

class ProferoApp extends StatelessWidget {
  const ProferoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PROFERO',
      debugShowCheckedModeBanner: false,
      theme: ProferoTheme.dark(),
      home: const AppShell(),
    );
  }
}
