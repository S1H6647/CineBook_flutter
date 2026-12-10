import 'package:cine_book/models/validators.dart';

class SignupModel {
  String name = '';
  String email = '';
  String phone = '';
  String password = '';

  String? nameError;
  String? emailError;
  String? phoneError;
  String? passwordError;

  bool validate() {
    nameError = name.trim().isEmpty ? 'Enter your full name' : null;
    emailError = Validators.email(email)
        ? null
        : 'Enter a valid email address';
    phoneError = phone.trim().isEmpty || Validators.phone(phone)
        ? null
        : 'Enter a valid phone number';
    passwordError = Validators.password(password)
        ? null
        : 'Password must be at least 8 characters';
    return nameError == null &&
        emailError == null &&
        phoneError == null &&
        passwordError == null;
  }
}
