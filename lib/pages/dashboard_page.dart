import 'package:cine_book/theme/app_colors.dart';
import 'package:cine_book/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatelessWidget {
  const new({super.key});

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
        title: const Column(
          children: [
            Text(
              'Dashboard',
              style: AppTextStyles.appBarTitle,
            ),
            Text(
              'Subtitle',
              style: AppTextStyles.appBarSubtitle,
            ),
          ],
        ),
      ),
    );
  }
}
