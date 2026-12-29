import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_layout.dart';

class TicketsPage extends StatelessWidget {
  const TicketsPage({super.key, required this.explore});
  final VoidCallback explore;
  @override
  Widget build(BuildContext context) => CustomScrollView(
    slivers: [
      const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(AppLayout.gutter),
          child: Text('My tickets', style: AppTextStyles.heading),
        ),
      ),
      SliverFillRemaining(
        hasScrollBody: false,
        child: Padding(
          padding: AppLayout.inset,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 48,
                backgroundColor: AppColors.elevated,
                child: Icon(
                  Icons.confirmation_number_outlined,
                  color: AppColors.accent,
                  size: 44,
                ),
              ),
              AppLayout.sectionGap,
              const Text('No tickets yet', style: AppTextStyles.section),
              const Text(
                'Your cinema tickets will appear here.',
                textAlign: TextAlign.center,
                style: AppTextStyles.body,
              ),
              AppLayout.sectionGap,
              FilledButton(
                onPressed: explore,
                child: const Text('Explore movies'),
              ),
              AppLayout.sectionGap,
            ],
          ),
        ),
      ),
    ],
  );
}
