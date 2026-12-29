import 'package:cine_book/models/onboarding_slide.dart';
import 'package:cine_book/pages/signin_page.dart';
import 'package:cine_book/theme/app_colors.dart';
import 'package:flutter/services.dart';
import 'package:cine_book/widgets/onboarding/cinematic_poster_background.dart';
import 'package:cine_book/widgets/onboarding/onboarding_components.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  static const _slides = [
    OnboardingSlide(
      title: 'Welcome to CineBook',
      body: 'Discover extraordinary movies, find your perfect seat, and experience cinema like never before.',
    ),
    OnboardingSlide(
      title: 'Your seats, your crew',
      body:
          'Save favourite seats and invite friends to book the same row, '
          'all from one screen.',
    ),
    OnboardingSlide(
      title: 'Never lose a ticket',
      body:
          'Every booking and ticket lives in one place, ready to show at '
          'the door.',
    ),
  ];

  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _slides.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _finish() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const SigninPage()),
    );
  }

  void _next() {
    if (_isLast) {
      _finish();
    } else if (MediaQuery.disableAnimationsOf(context)) {
      _controller.jumpToPage(_index + 1);
    } else {
      _controller.animateToPage(
        _index + 1,
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const CinematicPosterBackground(),
            const OnboardingGradientOverlay(),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, box) {
                  final compact =
                      box.maxHeight < 600 ||
                      MediaQuery.textScalerOf(context).scale(15) > 19;
                  final logoSize = (box.maxHeight * .22).clamp(116.0, 200.0);
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: box.maxHeight),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: 16,
                                bottom: compact ? box.maxHeight * .13 : 32,
                              ),
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  foregroundColor: AppColors.text,
                                  backgroundColor: AppColors.bg.withValues(
                                    alpha: .52,
                                  ),
                                  minimumSize: const Size(64, 48),
                                ),
                                onPressed: _finish,
                                child: const Text('Skip'),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: compact ? 106 : logoSize,
                            child: const OnboardingBrandLogo(),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildSlides(),
                                const SizedBox(height: 24),
                                OnboardingPageIndicator(
                                  index: _index,
                                  count: _slides.length,
                                ),
                                const SizedBox(height: 28),
                                OnboardingPrimaryButton(
                                  onPressed: _next,
                                  label: _index == 1 ? 'Next' : 'Get Started',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reserve the tallest slide so swipes never move the logo or button.
  Widget _buildSlides() => Stack(
    children: [
      ExcludeSemantics(
        child: IgnorePointer(
          child: Opacity(
            opacity: 0,
            child: Stack(
              children: [
                for (final slide in _slides) OnboardingContent(slide: slide),
              ],
            ),
          ),
        ),
      ),
      Positioned.fill(
        child: PageView.builder(
          controller: _controller,
          itemCount: _slides.length,
          onPageChanged: (i) => setState(() => _index = i),
          itemBuilder: (_, i) => Align(
            alignment: Alignment.bottomCenter,
            child: OnboardingContent(
              slide: _slides[i],
            ),
          ),
        ),
      ),
    ],
  );
}
