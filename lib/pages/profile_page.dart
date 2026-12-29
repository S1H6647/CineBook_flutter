import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_layout.dart';

import 'signin_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    this.name,
    this.email,
    required this.city,
    required this.chooseCity,
  });
  final String? name, email;
  final String city;
  final VoidCallback chooseCity;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(AppLayout.gutter),
    children: [
      const Text('Profile', style: AppTextStyles.heading),
      AppLayout.sectionGap,
      const Center(
        child: CircleAvatar(
          radius: 40,
          backgroundColor: AppColors.elevated,
          child: Icon(Icons.person_outline, color: AppColors.accent, size: 40),
        ),
      ),
      AppLayout.gap,
      Text(
        name ?? (email == null ? 'Guest' : 'CineBook member'),
        textAlign: TextAlign.center,
        style: AppTextStyles.section,
      ),
      Text(
        email ?? 'Browsing as a guest',
        textAlign: TextAlign.center,
        style: AppTextStyles.body,
      ),
      AppLayout.sectionGap,
      const Text('Preferences', style: AppTextStyles.section),
      AppLayout.gap,
      ListTile(
        tileColor: AppColors.card,
        shape: const RoundedRectangleBorder(borderRadius: AppLayout.corners),
        leading: const Icon(Icons.location_on_outlined),
        title: const Text('Preferred city'),
        subtitle: Text(city),
        trailing: const Icon(Icons.expand_more),
        onTap: chooseCity,
      ),
      AppLayout.sectionGap,
      const Text('Settings', style: AppTextStyles.section),
      ListTile(
        leading: const Icon(Icons.info_outline),
        title: const Text('About CineBook'),
        onTap: () => showAboutDialog(
          context: context,
          applicationName: 'CineBook',
          children: [
            const Text(
              'Demo listings and ratings. Movie artwork courtesy of TMDB. This product uses the TMDB API but is not endorsed or certified by TMDB.',
            ),
          ],
        ),
      ),
      ListTile(
        leading: const Icon(Icons.logout),
        title: Text(email == null ? 'Log in' : 'Sign out'),
        onTap: () => Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const SigninPage()),
          (_) => false,
        ),
      ),
    ],
  );
}
