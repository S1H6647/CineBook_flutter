import 'package:cine_book/theme/app_colors.dart';
import 'package:cine_book/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class Wordmark extends StatelessWidget {
  const Wordmark({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 2, height: 14, color: AppColors.accent),
        const SizedBox(width: 10),
        Text(
          'CINEBOOK',
          style: AppTextStyles.wordmark,
        ),
      ],
    );
  }
}
