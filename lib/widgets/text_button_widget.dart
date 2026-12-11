import 'package:cine_book/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class AppTextButton extends StatelessWidget {
  const AppTextButton({super.key, required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: const Color(0xFFA6EAFB),
        minimumSize: const Size.fromHeight(36),
        textStyle: AppTextStyles.button,
      ),
      child: Text(label),
    );
  }
}
