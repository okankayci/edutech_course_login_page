// E-posta formatını kontrol eder.
String? validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'E-posta adresi boş olamaz';
  }
  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  if (!emailRegex.hasMatch(value)) {
    return 'Geçerli bir e-posta adresi girin';
  }
  return null;
}

// Şifre uzunluğunu (6-16 karakter) kontrol eder.
String? validatePassword(String? value) {
  if (value == null || value.length < 6 || value.length > 16) {
    return 'Şifre 6-16 karakter olmalıdır';
  }
  return null;
}
