import 'package:cine_book/pages/dashboard_page.dart';
import 'package:cine_book/theme/app_colors.dart';
import 'package:cine_book/models/signin_model.dart';
import 'package:cine_book/pages/signup_page.dart';
import 'package:cine_book/widgets/button_widget.dart';
import 'package:cine_book/widgets/outline_button_widget.dart';
import 'package:cine_book/widgets/text_button_widget.dart';
import 'package:cine_book/widgets/text_field_widget.dart';
import 'package:material_ui/material_ui.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _model = SigninModel();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    _model
      ..email = _email.text
      ..password = _password.text;

    final valid = _model.validate();
    setState(() {});
    if (!valid) return;
    // TODO: wire up sign-in API.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 56, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _Wordmark(),
                    const SizedBox(height: 24),
                    const Text(
                      'Welcome back',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 26,
                        fontWeight: FontWeight.w300,
                        height: 35 / 26,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Log in to book seats, track movies and plan with friends.',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 14,
                        height: 20 / 14,
                      ),
                    ),
                    const SizedBox(height: 36),
                    AppTextField(
                      controller: _email,
                      icon: Icons.person_outline,
                      hint: 'Email',
                      keyboardType: TextInputType.emailAddress,
                      error: _model.emailError,
                    ),
                    AppTextField(
                      controller: _password,
                      icon: Icons.check,
                      hint: 'Password',
                      obscure: true,
                      error: _model.passwordError,
                    ),
                    const SizedBox(height: 4),
                    AppTextButton(label: 'Forgot password?', onPressed: () {}),
                    const SizedBox(height: 14),
                    AppButton(label: 'Log in', onPressed: _submit),
                    const SizedBox(height: 14),
                    const _OrDivider(),
                    const SizedBox(height: 14),
                    AppOutlineButton(
                      label: 'Continue as guest',
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DashboardPage(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: Text.rich(
                TextSpan(
                  text: 'New to CineBook?  ',
                  children: [
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const SignupPage()),
                        ),
                        child: const Text(
                          'Register',
                          style: TextStyle(color: AppColors.text, fontSize: 14),
                        ),
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.muted, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 2, height: 14, color: AppColors.accent),
        const SizedBox(width: 10),
        const Text(
          'CINEBOOK',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: 2.88,
          ),
        ),
      ],
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.line, height: 1)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'or',
            style: TextStyle(color: AppColors.muted, fontSize: 13),
          ),
        ),
        const Expanded(child: Divider(color: AppColors.line, height: 1)),
      ],
    );
  }
}
