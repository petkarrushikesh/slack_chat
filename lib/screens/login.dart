import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:slack_chat/providers/auth_provider.dart';
import 'package:slack_chat/widgets/auth_field.dart';
import 'package:slack_chat/screens/main_screen.dart';
import 'package:slack_chat/screens/signup.dart';

import '../utils/app_colors.dart';
import '../widgets/auth_layout.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    final error = await context
        .read<AuthProvider>()
        .login(_email.text, _password.text);
    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error), backgroundColor: Colors.red));
      return;
    }
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const MainScreen()));
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Welcome back',
      subtitle: 'Log in to your workspace',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            AuthField(
                controller: _email,
                label: 'Email',
                validator: validateEmail),
            AuthField(
                controller: _password,
                label: 'Password',
                isPassword: true,
                validator: validatePassword),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                  onPressed: _login, child: const Text('Login')),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const SignupScreen())),
              child: const Text("Don't have an account? Sign up"),
            ),
          ],
        ),
      ),
    );
  }
}
