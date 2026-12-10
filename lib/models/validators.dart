class Validators {
  const Validators._();

  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final _phone = RegExp(r'^\+?[0-9\s-]{7,15}$');

  static bool email(String value) => _email.hasMatch(value.trim());
  static bool phone(String value) => _phone.hasMatch(value.trim());
  static bool password(String value) => value.length >= 8;
}
