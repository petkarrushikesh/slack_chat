import 'package:flutter/material.dart';

/// Text field with an outline border. Password fields get an eye button.
class AuthField extends StatefulWidget {
  const AuthField({
    super.key,
    required this.controller,
    required this.label,
    required this.validator,
    this.isPassword = false,
  });

  final TextEditingController controller;
  final String label;
  final FormFieldValidator<String> validator;
  final bool isPassword;

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        controller: widget.controller,
        validator: widget.validator,
        obscureText: widget.isPassword && _hidden,
        decoration: InputDecoration(
          labelText: widget.label,
          suffixIcon: widget.isPassword
              ? IconButton(
            icon: Icon(
                _hidden ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _hidden = !_hidden),
          )
              : null,
        ),
      ),
    );
  }
}
