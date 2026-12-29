import 'package:cine_book/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Shared text styles so screens stop redefining the same [TextStyle]s.
/// Use these directly as `style:` values.
class AppTextStyles {
  const AppTextStyles._();
  static const heading = TextStyle(
    fontSize: 24,
    height: 1.25,
    fontWeight: FontWeight.w600,
    color: AppColors.text,
  );
  static const section = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.text,
  );
  static const title = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.text,
  );

  static const appBarTitle = TextStyle(
    color: AppColors.text,
    fontSize: 22,
    fontWeight: FontWeight.w400,
  );

  static const appBarSubtitle = TextStyle(
    color: AppColors.muted,
    fontSize: 13,
  );

  /// Large page / hero heading (e.g. "Welcome back", slide titles).
  static const display = TextStyle(
    color: AppColors.text,
    fontSize: 26,
    fontWeight: FontWeight.w300,
    height: 35 / 26,
  );

  /// Default body copy.
  static const body = TextStyle(
    color: AppColors.muted,
    fontSize: 14,
    height: 22 / 14,
  );

  /// Small secondary copy.
  static const caption = TextStyle(
    color: AppColors.muted,
    fontSize: 13,
    height: 18 / 13,
  );

  /// Inline tappable text (links inside paragraphs).
  static const link = TextStyle(color: AppColors.text, fontSize: 14);

  /// Label text for buttons and tabs.
  static const button = TextStyle(fontSize: 16, fontWeight: FontWeight.w500);

  static const field = TextStyle(color: AppColors.text, fontSize: 15);

  static const fieldHint = TextStyle(color: AppColors.muted, fontSize: 15);

  static const error = TextStyle(color: AppColors.error, fontSize: 12);

  static const wordmark = TextStyle(
    color: AppColors.text,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 2.88,
  );
}
