import 'package:cine_book/models/validators.dart';

class SigninModel {
  String email = '';
  String password = '';

  String? emailError;
  String? passwordError;

  bool validate() {
    emailError = Validators.email(email)
        ? null
        : 'Enter a valid email address';
    passwordError = password.isEmpty ? 'Enter your password' : null;
    return emailError == null && passwordError == null;
  }
}
