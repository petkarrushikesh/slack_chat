import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:slack_chat/providers/auth_provider.dart';
import 'package:slack_chat/widgets/auth_field.dart';
import 'package:slack_chat/screens/main_screen.dart';
import 'package:slack_chat/screens/signup.dart';

import '../utils/app_colors.dart';
import '../widgets/auth_layout.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;

    final error = await context
        .read<AuthProvider>()
        .signUp(_name.text, _email.text, _password.text);
    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error), backgroundColor: Colors.red));
      return;
    }
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
            (route) => false);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Create account',
      subtitle: 'Join your team',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            AuthField(
                controller: _name,
                label: 'Name',
                validator: (v) =>
                v!.trim().isEmpty ? 'Enter your name' : null),
            AuthField(
                controller: _email,
                label: 'Email',
                validator: validateEmail),
            AuthField(
                controller: _password,
                label: 'Password',
                isPassword: true,
                validator: validatePassword),
            AuthField(
                controller: _confirm,
                label: 'Confirm Password',
                isPassword: true,
                validator: (v) => v != _password.text
                    ? 'Passwords do not match'
                    : null),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                  onPressed: _signup, child: const Text('Sign Up')),
            ),
          ],
        ),
      ),
    );
  }
}
