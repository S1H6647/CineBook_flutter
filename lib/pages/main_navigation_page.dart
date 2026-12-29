import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'dashboard_page.dart';
import 'explore_page.dart';
import 'tickets_page.dart';
import 'profile_page.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key, this.name, this.email});
  final String? name, email;
  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  final focus = FocusNode();
  int index = 0;
  String city = 'Kathmandu';
  @override
  void dispose() {
    focus.dispose();
    super.dispose();
  }

  void select(int value) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => index = value);
  }

  Future<void> chooseCity() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final option in [
              'Kathmandu',
              'Pokhara',
              'Lalitpur',
              'Bhaktapur',
            ])
              ListTile(
                selected: city == option,
                title: Text(option),
                trailing: city == option ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(context, option),
              ),
          ],
        ),
      ),
    );
    if (mounted && result != null) setState(() => city = result);
  }

  @override
  Widget build(BuildContext context) {
    final color = WidgetStateProperty.resolveWith<Color>(
      (states) => states.contains(WidgetState.selected)
          ? AppColors.accent
          : AppColors.muted,
    );
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: index,
          children: [
            DashboardPage(
              city: city,
              chooseCity: chooseCity,
              search: () {
                select(1);
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted && index == 1) focus.requestFocus();
                });
              },
            ),
            ExplorePage(focus: focus),
            TicketsPage(explore: () => select(1)),
            ProfilePage(
              name: widget.name,
              email: widget.email,
              city: city,
              chooseCity: chooseCity,
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          iconTheme: WidgetStateProperty.resolveWith(
            (states) => IconThemeData(color: color.resolve(states)),
          ),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) =>
                Theme.of(context).textTheme.labelMedium!
                    .copyWith(color: color.resolve(states)),
          ),
        ),
        child: NavigationBar(
          backgroundColor: AppColors.navigation,
          elevation: 0,
          indicatorColor: AppColors.accent.withValues(alpha: .13),
          animationDuration: const Duration(milliseconds: 220),
          selectedIndex: index,
          onDestinationSelected: select,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.confirmation_number_outlined),
              selectedIcon: Icon(Icons.confirmation_number),
              label: 'Tickets',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
