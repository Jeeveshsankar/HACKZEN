import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme/nebula_background.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';
import '../../core/widgets/hackzen_button.dart';
import '../../core/widgets/glass_card.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _pages = [
    OnboardingData(
      title: "Discover Your\nNext Big Idea",
      description:
          "Explore thousands of hackathons and innovation challenges globally.",
      icon: Icons.auto_awesome_rounded,
      accentColor: HackZenColors.violet,
      feature: "AI Discovery",
    ),
    OnboardingData(
      title: "Build With Your\nDream Team",
      description:
          "Connect with hackers, designers, and visionaries matching your skills.",
      icon: Icons.groups_3_rounded,
      accentColor: HackZenColors.cyan,
      feature: "Ecosystem",
    ),
    OnboardingData(
      title: "Win. Grow.\nLaunch Ready.",
      description:
          "Get mentorship, win prizes, and turn your prototype into a startup.",
      icon: Icons.rocket_launch_rounded,
      accentColor: HackZenColors.pink,
      feature: "Launchpad",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: NebulaBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const _SmallLogo(),
                    TextButton(
                      onPressed: () => context.go('/auth'),
                      child: Text(
                        "SKIP",
                        style: HackZenTypography.label.copyWith(
                          color: HackZenColors.textMuted,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged:
                      (index) => setState(() => _currentPage = index),
                  itemCount: _pages.length,
                  itemBuilder: (context, index) {
                    return _OnboardingPage(data: _pages[index]);
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _pages.length,
                        (index) => _buildIndicator(index == _currentPage),
                      ),
                    ),
                    const SizedBox(height: 32),
                    HackZenButton(
                          label:
                              _currentPage == _pages.length - 1
                                  ? "Get Started"
                                  : "Continue Journey",
                          accentColor: _pages[_currentPage].accentColor,
                          width: double.infinity,
                          height: 60,
                          onTap: () {
                            if (_currentPage < _pages.length - 1) {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 600),
                                curve: Curves.easeInOutCubic,
                              );
                            } else {
                              context.go('/auth');
                            }
                          },
                        )
                        .animate(key: ValueKey(_currentPage))
                        .fadeIn()
                        .scale(begin: const Offset(0.95, 0.95)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIndicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 6),
      height: 4,
      width: isActive ? 32 : 8,
      decoration: BoxDecoration(
        color:
            isActive
                ? _pages[_currentPage].accentColor
                : HackZenColors.glassHigh,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          if (isActive)
            BoxShadow(
              color: _pages[_currentPage].accentColor.withValues(alpha: 0.5),
              blurRadius: 10,
            ),
        ],
      ),
    );
  }
}

class _SmallLogo extends StatelessWidget {
  const _SmallLogo();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: HackZenColors.primaryGradient,
      ),
      child: const Center(
        child: Text(
          "H",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final IconData icon;
  final Color accentColor;
  final String feature;

  OnboardingData({
    required this.title,
    required this.description,
    required this.icon,
    required this.accentColor,
    required this.feature,
  });
}

class _OnboardingPage extends StatelessWidget {
  final OnboardingData data;

  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child:
                  GlassCard(
                        width: 240,
                        height: 240,
                        borderRadius: 60,
                        tint: 0.08,
                        floatAnimation: true,
                        shadowColor: data.accentColor,
                        child: Center(
                          child: Icon(
                                data.icon,
                                size: 110,
                                color: data.accentColor,
                              )
                              .animate(
                                onPlay:
                                    (controller) =>
                                        controller.repeat(reverse: true),
                              )
                              .scale(
                                begin: const Offset(1, 1),
                                end: const Offset(1.1, 1.1),
                                duration: 2.seconds,
                                curve: Curves.easeInOut,
                              )
                              .shimmer(
                                delay: 1.seconds,
                                duration: 2.seconds,
                                color: Colors.white.withValues(alpha: 0.3),
                              ),
                        ),
                      )
                      .animate()
                      .scale(curve: Curves.easeOutBack, duration: 800.ms)
                      .fadeIn(),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: data.accentColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: data.accentColor.withValues(alpha: 0.2),
                ),
              ),
              child: Text(
                data.feature.toUpperCase(),
                style: HackZenTypography.label.copyWith(
                  color: data.accentColor,
                  fontSize: 10,
                  letterSpacing: 3,
                ),
              ),
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
            const SizedBox(height: 24),
            Text(
              data.title,
              textAlign: TextAlign.center,
              style: HackZenTypography.heading1.copyWith(
                fontSize: 32,
                height: 1.1,
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
            const SizedBox(height: 16),
            Text(
              data.description,
              textAlign: TextAlign.center,
              style: HackZenTypography.bodyMedium.copyWith(
                color: HackZenColors.textSecondary,
                height: 1.5,
              ),
            ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
