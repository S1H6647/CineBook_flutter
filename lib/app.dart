import 'package:cine_book/theme/app_colors.dart';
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
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          onPrimary: AppColors.bg,
          secondary: AppColors.accent,
          surface: AppColors.card,
          onSurface: AppColors.text,
          onSurfaceVariant: AppColors.muted,
          primaryContainer: AppColors.elevated,
          onPrimaryContainer: AppColors.accent,
          secondaryContainer: AppColors.elevated,
          onSecondaryContainer: AppColors.accent,
          error: AppColors.error,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme)
            .apply(bodyColor: AppColors.text, displayColor: AppColors.text),
        pageTransitionsTheme: appPageTransitionsTheme,
      ),
      home: const OnboardingPage(),
    );
  }
}
