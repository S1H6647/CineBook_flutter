import 'package:cine_book/pages/onboarding_page.dart';
import 'package:cine_book/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: const OnboardingPage(),
    );
  }
}
