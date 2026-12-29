import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../data/movies.dart';
import '../../theme/app_colors.dart';
import '../movie_card.dart';

class CinematicPosterBackground extends StatelessWidget {
  const CinematicPosterBackground({super.key});
  static const _angle = math.pi / 12;
  static const _gap = 12.0;
  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ClipRect(
      child: LayoutBuilder(
        builder: (context, box) {
          // Project the viewport onto the wall's axes before rotating it.
          final width =
              box.maxWidth * math.cos(_angle) +
              box.maxHeight * math.sin(_angle) +
              2;
          final height =
              box.maxHeight * math.cos(_angle) +
              box.maxWidth * math.sin(_angle) +
              2;
          final posterWidth = (width - 2 * _gap) / 3;
          return OverflowBox(
            minWidth: width,
            maxWidth: width,
            minHeight: height,
            maxHeight: height,
            child: Transform.rotate(
              angle: -_angle,
              child: Row(
                spacing: _gap,
                children: [
                  for (var i = 0; i < 3; i++)
                    SizedBox(
                      width: posterWidth,
                      child: _PosterColumn(
                        index: i,
                        width: posterWidth,
                        height: height,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}

class _PosterColumn extends StatefulWidget {
  const _PosterColumn({
    required this.index,
    required this.width,
    required this.height,
  });
  final int index;
  final double width, height;
  @override
  State<_PosterColumn> createState() => _PosterColumnState();
}

class _PosterColumnState extends State<_PosterColumn>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final _motion = AnimationController(
    vsync: this,
    duration: Duration(seconds: const [35, 45, 40][widget.index]),
  );
  bool _enabled = false;
  bool _visible =
      WidgetsBinding.instance.lifecycleState == null ||
      WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _enabled =
        TickerMode.valuesOf(context).enabled &&
        !MediaQuery.disableAnimationsOf(context);
    _sync();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _visible = state == AppLifecycleState.resumed;
    _sync();
  }

  void _sync() {
    if (_visible && _enabled) {
      if (!_motion.isAnimating) _motion.repeat();
    } else {
      _motion.stop();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const gap = CinematicPosterBackground._gap;
    final posterHeight = widget.width * 1.5;
    final stride = posterHeight + gap;
    final offset = const [.12, .66, .32][widget.index];
    final count = (widget.height / stride).ceil() + 1;
    // Wrap each poster only when it is completely outside the viewport.
    final period = math.max(3, count);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        for (int i = 0; i < period; i++)
          Positioned(
            top: 0,
            left: 0,
            width: widget.width,
            height: posterHeight,
            child: AnimatedBuilder(
              animation: _motion,
              builder: (_, child) {
                final progress = widget.index == 1
                    ? _motion.value
                    : -_motion.value;
                final row = (i + 1 - offset + progress * period) % period - 1;
                return Transform.translate(
                  offset: Offset(0, row * stride),
                  child: child,
                );
              },
              child: RepaintBoundary(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: MovieImage(
                    movies[(widget.index * 3 + i) % movies.length].poster,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class OnboardingGradientOverlay extends StatelessWidget {
  const OnboardingGradientOverlay({super.key});
  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0, .22, .42, .62, .85, 1],
          colors: [
            for (final alpha in [.32, .25, .62, .88, .97, 1.0])
              AppColors.bg.withValues(alpha: alpha),
          ],
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -.2),
            radius: .38,
            colors: [AppColors.bg.withValues(alpha: .65), Colors.transparent],
          ),
        ),
      ),
    ),
  );
}
