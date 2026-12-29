import 'package:cine_book/pages/main_navigation_page.dart';
import 'package:cine_book/theme/app_colors.dart';
import 'package:cine_book/theme/app_text_styles.dart';
import 'package:cine_book/models/signup_model.dart';
import 'package:cine_book/widgets/button_widget.dart';
import 'package:cine_book/widgets/text_field_widget.dart';
import 'package:material_ui/material_ui.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _model = SignupModel();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    _model
      ..name = _name.text
      ..email = _email.text
      ..phone = _phone.text
      ..password = _password.text;

    final valid = _model.validate();
    setState(() {});
    if (!valid) return;
    // TODO: wire up sign-up API.
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => MainNavigationPage(
          name: _model.name.trim(),
          email: _model.email.trim(),
        ),
      ),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        toolbarHeight: 88,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
            color: AppColors.text,
          ),
        ),
        title: const Column(
          children: [
            Text(
              'Create account',
              style: AppTextStyles.heading,
            ),
            Text(
              'Join CineBook',
              style: AppTextStyles.appBarSubtitle,
            ),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTextField(
                      controller: _name,
                      hint: 'Full name',
                      error: _model.nameError,
                    ),
                    const SizedBox(height: 20),
                    AppTextField(
                      controller: _email,
                      hint: 'Email address',
                      keyboardType: TextInputType.emailAddress,
                      error: _model.emailError,
                    ),
                    const SizedBox(height: 20),
                    AppTextField(
                      controller: _phone,
                      hint: 'Phone (optional)',
                      keyboardType: TextInputType.phone,
                      error: _model.phoneError,
                    ),
                    const SizedBox(height: 20),
                    AppTextField(
                      controller: _password,
                      hint: 'Password (8+ characters)',
                      obscure: true,
                      error: _model.passwordError,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'We only store what we need: name, email and an optional phone number.',
                      style: AppTextStyles.caption,
                    ),
                    const SizedBox(height: 14),
                    AppButton(label: 'Create account', onPressed: _submit),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: Text.rich(
                TextSpan(
                  text: 'Already have an account?  ',
                  children: [
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Text(
                          'Log in',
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
