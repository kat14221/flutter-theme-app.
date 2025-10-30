import 'package:flutter/material.dart';
import 'package:sa_movilessemana/core/theme/theme.dart';
import 'package:sa_movilessemana/features/auth/presentation/widgets/auth_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: AuthForm(
                isLogin: true,
                onSubmit: (email, password) {
                  // TODO: Implement login logic
                  debugPrint('Login: $email, $password');
                  // Por ahora, simplemente navegamos a home
                  Navigator.pushReplacementNamed(context, '/home');
                },
                onToggleMode: () {
                  Navigator.pushReplacementNamed(context, '/register');
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}