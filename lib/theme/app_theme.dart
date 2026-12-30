import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_page_transitions.dart';
import 'app_text_styles.dart';

ThemeData getApplicationTheme() {
  final textTheme = GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme)
      .apply(bodyColor: AppColors.text, displayColor: AppColors.text);
  final buttonLabel = textTheme.labelLarge!.merge(AppTextStyles.button);
  const buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(6)),
  );
  final color = WidgetStateProperty.resolveWith<Color>(
    (states) => states.contains(WidgetState.selected)
        ? AppColors.accent
        : AppColors.muted,
  );
  return ThemeData(
    useMaterial3: true,
    appBarTheme: AppBarThemeData(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      backgroundColor: AppColors.bg,
      foregroundColor: AppColors.text,
      titleTextStyle: textTheme.titleLarge!.merge(AppTextStyles.heading),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.navigation,
      elevation: 0,
      indicatorColor: AppColors.accent.withValues(alpha: .13),

      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(color: color.resolve(states)),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) =>
            textTheme.labelMedium!.copyWith(color: color.resolve(states)),
      ),
    ),

    dividerTheme: const DividerThemeData(color: AppColors.line),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        elevation: 0,
        minimumSize: const Size.fromHeight(54),
        textStyle: buttonLabel,
        shape: buttonShape,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.text,
        side: const BorderSide(color: Color(0x59F5F6FC)),
        textStyle: buttonLabel,
        shape: buttonShape,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.accent,
        textStyle: buttonLabel,
      ),
    ),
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
    textTheme: textTheme,
    pageTransitionsTheme: appPageTransitionsTheme,
  );
}
