class Validators {
  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Informe o email';
    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v);
    return ok ? null : 'Email inválido';
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Informe a senha';
    if (v.length < 6) return 'Senha muito curta';
    return null;
  }
}
