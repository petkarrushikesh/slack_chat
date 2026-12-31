String? validateEmail(String? value) {
  final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value!.trim());
  return ok ? null : 'Enter a valid email';
}

String? validatePassword(String? value) =>
    value!.length < 6 ? 'Use at least 6 characters' : null;

