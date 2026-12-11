import 'package:cine_book/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class Wordmark extends StatelessWidget {
  const Wordmark({super.key});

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
