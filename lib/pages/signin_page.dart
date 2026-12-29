import 'package:cine_book/pages/main_navigation_page.dart';
import 'package:cine_book/theme/app_colors.dart';
import 'package:cine_book/theme/app_text_styles.dart';
import 'package:cine_book/models/signin_model.dart';
import 'package:cine_book/pages/signup_page.dart';
import 'package:cine_book/widgets/button_widget.dart';
import 'package:cine_book/widgets/outline_button_widget.dart';
import 'package:cine_book/widgets/text_button_widget.dart';
import 'package:cine_book/widgets/text_field_widget.dart';
import 'package:cine_book/widgets/wordmark.dart';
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
    _openDashboard(email: _model.email.trim());
  }

  void _openDashboard({String? email}) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => MainNavigationPage(email: email)),
      (_) => false,
    );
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
                padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Wordmark(),
                    const SizedBox(height: 24),
                    const Text(
                      'Welcome back',
                      style: AppTextStyles.heading,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Log in to book seats, track movies and plan with friends.',
                      style: AppTextStyles.body,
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
                      icon: Icons.lock_outline,
                      hint: 'Password',
                      obscure: true,
                      error: _model.passwordError,
                    ),
                    const SizedBox(height: 4),
                    AppTextButton(
                      label: 'Forgot password?',
                      onPressed: () =>
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Password recovery is unavailable in this demo.',
                              ),
                            ),
                          ),
                    ),
                    const SizedBox(height: 14),
                    AppButton(label: 'Log in', onPressed: _submit),
                    const SizedBox(height: 14),
                    const _OrDivider(),
                    const SizedBox(height: 14),
                    AppOutlineButton(
                      label: 'Continue as guest',
                      onPressed: _openDashboard,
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
                          style: AppTextStyles.link,
                        ),
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
                style: AppTextStyles.body,
              ),
            ),
          ],
        ),
      ),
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
            style: AppTextStyles.caption,
          ),
        ),
        const Expanded(child: Divider(color: AppColors.line, height: 1)),
      ],
    );
  }
}
