import 'package:flutter/material.dart';
import 'package:sa_movilessemana/core/theme/theme.dart';
import 'package:sa_movilessemana/shared/widgets/app_button.dart';
import 'package:sa_movilessemana/shared/widgets/app_input.dart';

class AuthForm extends StatefulWidget {
  const AuthForm({
    super.key,
    required this.isLogin,
    required this.onSubmit,
    required this.onToggleMode,
  });

  final bool isLogin;
  final void Function(String, String) onSubmit;
  final VoidCallback onToggleMode;

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      widget.onSubmit(
        _emailController.text,
        _passwordController.text,
      );
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppInput(
            controller: _emailController,
            labelText: 'Email',
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your email';
              }
              if (!value.contains('@')) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          AppInput(
            controller: _passwordController,
            labelText: 'Password',
            obscureText: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }
              if (value.length < 6) {
                return 'Password must be at least 6 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            onPressed: _submit,
            isLoading: _isLoading,
            child: Text(widget.isLogin ? 'Login' : 'Register'),
          ),
          TextButton(
            onPressed: widget.onToggleMode,
            child: Text(
              widget.isLogin
                  ? 'Don\'t have an account? Register'
                  : 'Already have an account? Login',
            ),
          ),
        ],
      ),
    );
  }
}