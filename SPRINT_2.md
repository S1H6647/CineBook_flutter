# CineBook Sprint 2

The sprint_2 branch starts at 9c27764 on main. The original onboarding page opens sign-in. Guest access, validated sign-in and registration now open MainNavigationPage. Its IndexedStack keeps DashboardPage, Explore, Tickets and Profile mounted. Search, filters and city selection last for the current session.

The catalogue simulates local re-releases. Dates and ratings are illustrative. Artwork comes from [TMDB](https://www.themoviedb.org/). Verify redistribution rights before production use. Poppins is bundled with its OFL license in assets/fonts. No packages were added.

## Implementation history

- d149cde adds the palette, layout and Poppins assets.
- 91f1fb6 adds typed movie data and artwork.
- 8e8a47b adds the dashboard, reusable cards and detail sheets.
- ec97bab connects the four destinations and existing entry paths.
- 00c6ae0 updates account styling and Material imports.
- a7f811b covers discovery and navigation with widget tests.

## Verification

Flutter 3.50.2 and Dart 3.14.2. Formatted all changed Dart files with dart format. Flutter analyze reported no issues. Flutter test passed all three tests, including guest entry from onboarding, dashboard details and category switching, and retained search and genre state across four tabs at 320 × 640. Git diff --check passed.

No physical device test was performed. Authentication remains local validation with the existing API integration pending. Password recovery displays a demo notice. Tickets has an empty state. Booking, seats, checkout and cinema animations are outside this sprint.
