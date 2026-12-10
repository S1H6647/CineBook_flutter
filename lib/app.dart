import 'package:cine_book/pages/onboarding_page.dart';
import 'package:cine_book/theme/app_page_transitions.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        pageTransitionsTheme: appPageTransitionsTheme,
      ),
      home: const OnboardingPage(),
    );
  }
}
