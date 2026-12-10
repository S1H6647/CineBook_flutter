import 'package:material_ui/material_ui.dart';

/// Fades the incoming page in while lifting it a few pixels, so pushes feel
/// soft instead of the default zoom/snap.
class AppPageTransitionsBuilder extends PageTransitionsBuilder {
  const AppPageTransitionsBuilder();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 400);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 280);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.025),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      ),
    );
  }
}

const appPageTransitionsTheme = PageTransitionsTheme(
  builders: {
    TargetPlatform.android: AppPageTransitionsBuilder(),
    // TargetPlatform.iOS: AppPageTransitionsBuilder(),
    // TargetPlatform.macOS: AppPageTransitionsBuilder(),
    // TargetPlatform.linux: AppPageTransitionsBuilder(),
    // TargetPlatform.windows: AppPageTransitionsBuilder(),
    // TargetPlatform.fuchsia: AppPageTransitionsBuilder(),
  },
);
