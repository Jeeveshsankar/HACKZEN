import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme/nebula_background.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() async {
    await Future.delayed(const Duration(milliseconds: 3500));
    if (mounted) {
      context.go('/onboarding');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NebulaBackground(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              child: _PulseRings()
                  .animate(delay: 1000.ms)
                  .fadeIn(duration: 800.ms),
            ),
            Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _LogoMonogram()
                          .animate()
                          .scale(
                            begin: const Offset(0.5, 0.5),
                            duration: 800.ms,
                            curve: Curves.elasticOut,
                          )
                          .fadeIn(duration: 400.ms),
                      const SizedBox(height: 32),
                      Text(
                            "HACKZEN",
                            style: HackZenTypography.brandHero.copyWith(
                              fontSize: 56,
                              letterSpacing: 8,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: HackZenColors.violet.withValues(
                                    alpha: 0.5,
                                  ),
                                  blurRadius: 20,
                                ),
                              ],
                            ),
                          )
                          .animate()
                          .fadeIn(delay: 400.ms, duration: 600.ms)
                          .shimmer(
                            delay: 1200.ms,
                            duration: 2000.ms,
                            color: HackZenColors.cyan,
                          ),
                      const SizedBox(height: 16),
                      Text(
                            "WHERE IDEAS BECOME STARTUPS",
                            style: HackZenTypography.label.copyWith(
                              color: HackZenColors.textSecondary,
                              letterSpacing: 3,
                              fontWeight: FontWeight.w500,
                            ),
                          )
                          .animate()
                          .fadeIn(delay: 900.ms, duration: 600.ms)
                          .blur(
                            begin: const Offset(5, 5),
                            end: Offset.zero,
                            delay: 900.ms,
                          ),
                      const SizedBox(height: 80),
                      SizedBox(
                        width: 40,
                        height: 40,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            HackZenColors.violet.withValues(alpha: 0.5),
                          ),
                        ),
                      ).animate().fadeIn(delay: 1500.ms),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogoMonogram extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      height: 130,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: HackZenColors.primaryGradient,
        boxShadow: [
          BoxShadow(
            color: HackZenColors.violet.withValues(alpha: 0.4),
            blurRadius: 40,
            spreadRadius: 10,
          ),
          BoxShadow(
            color: HackZenColors.cyan.withValues(alpha: 0.2),
            blurRadius: 60,
            spreadRadius: 2,
          ),
        ],
      ),
      child: const Center(
        child: Text(
          "HZ",
          style: TextStyle(
            fontSize: 52,
            fontWeight: FontWeight.w900,
            color: Colors.black,
            letterSpacing: -2,
          ),
        ),
      ),
    );
  }
}

class _PulseRings extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        for (int i = 1; i <= 3; i++)
          Container(
                width: 200.0 * i,
                height: 200.0 * i,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: HackZenColors.violet.withValues(alpha: 0.08 / i),
                    width: 1.5,
                  ),
                ),
              )
              .animate(onPlay: (controller) => controller.repeat())
              .scale(
                begin: const Offset(0.7, 0.7),
                end: const Offset(1.3, 1.3),
                duration: Duration(milliseconds: 3000 + i * 1000),
                curve: Curves.easeInOut,
              )
              .fadeOut(duration: Duration(milliseconds: 3000 + i * 1000)),
      ],
    );
  }
}
