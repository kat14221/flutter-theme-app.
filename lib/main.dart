import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sa_movilessemana/core/theme/app_theme.dart';
import 'package:sa_movilessemana/core/theme/notifier/theme_notifier.dart';
import 'package:sa_movilessemana/features/auth/presentation/pages/login_page.dart';
import 'package:sa_movilessemana/features/auth/presentation/pages/register_page.dart';
import 'package:sa_movilessemana/features/config/presentation/pages/config_page.dart';
import 'package:sa_movilessemana/features/home/presentation/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeNotifier(),
      child: Consumer<ThemeNotifier>(
        builder: (context, themeNotifier, _) {
          return MaterialApp(
            title: 'Flutter Theme Demo',
            theme: AppTheme.getLightTheme(customColor: themeNotifier.customColor),
            darkTheme: AppTheme.getDarkTheme(customColor: themeNotifier.customColor),
            themeMode: themeNotifier.themeMode,
            initialRoute: '/login',
            routes: {
              '/login': (context) => const LoginPage(),
              '/register': (context) => const RegisterPage(),
              '/home': (context) => const HomePage(),
              '/config': (context) => const ConfigPage(),
            },
          );
        },
      ),
    );
  }
}
