import 'package:cine_book/theme/app_colors.dart';
import 'package:cine_book/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class AppOutlineButton extends StatelessWidget {
  const AppOutlineButton({super.key, required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.text,
        minimumSize: const Size.fromHeight(54),
        side: const BorderSide(color: Color(0x59F5F6FC)),
        textStyle: AppTextStyles.button,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      child: Text(label),
    );
  }
}
