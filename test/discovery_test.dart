import 'package:cine_book/pages/dashboard_page.dart';
import 'package:cine_book/pages/main_navigation_page.dart';
import 'package:cine_book/widgets/movie_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: MainNavigationPage()));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String label) async {
    if (find.text(label).hitTestable().evaluate().isEmpty) {
      await tester.ensureVisible(find.text(label).first);
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text(label).first);
    await tester.pumpAndSettle();
  }

  testWidgets(
    'Home renders dashboard with featured details and category shelves',
    (tester) async {
      await open(tester);
      expect(find.byType(DashboardPage), findsOneWidget);
      await tap(tester, 'View Movie Details');
      expect(find.textContaining('Fremen'), findsOneWidget);
      Navigator.pop(tester.element(find.textContaining('Fremen')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Coming Soon'));
      await tester.pumpAndSettle();
      String firstTitle() =>
          tester.widget<MovieCard>(find.byType(MovieCard).first).movie.title;
      expect(firstTitle(), 'Dune: Part Two');
      await tap(tester, 'Coming Soon');
      expect(firstTitle(), 'Inception');
      await tap(tester, 'Now Showing');
      expect(firstTitle(), 'Dune: Part Two');
    },
  );
  testWidgets('Search and genre survive visits to Tickets and Profile', (
    tester,
  ) async {
    await open(tester);
    await tap(tester, 'Search movies');
    await tester.enterText(find.byType(TextField), 'dune');
    await tester.pumpAndSettle();
    await tap(tester, 'Animation');
    expect(find.textContaining('No movies'), findsOneWidget);
    await tap(tester, 'Tickets');
    expect(find.text('No tickets yet'), findsOneWidget);
    await tap(tester, 'Profile');
    expect(find.text('Guest'), findsOneWidget);
    await tap(tester, 'Explore');
    expect(find.textContaining('No movies'), findsOneWidget);
    await tap(tester, 'All');
    expect(find.byType(MovieCard), findsOneWidget);
    await tap(tester, 'Home');
    expect(find.byType(DashboardPage), findsOneWidget);
  });
}
